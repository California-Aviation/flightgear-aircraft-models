# All rotor thrust, inertia, blade stall, ground effect and freewheeling
# are calculated by YASim. The standard throttle axis commands collective.
var base = "/controls/rotor/";
var tank = "/consumables/fuel/tank/level-lbs";
var data = func(name) getprop("/sim/tipjet/" ~ name);
var read = func(name) getprop(base ~ name) or 0;
var write = func(name,v) setprop(base ~ name,v);
var clamp = func(x) math.clamp(x,-1,1);
var last = nil;
var prev = [0,0,0];
var bias = [0,0,0];
var conversion = 0;

var start = func {
   if ((getprop(tank) or 0)>0) write("run",1);
}

var stop = func {
   write("run",0);
   write("prop-command",0);
   write("free",0);
}

var convert = func {
   if (read("free")) write("free",0);
   elsif (read("run") and getprop("/velocities/airspeed-kt")>=data("transition-kt")) write("free",1);
   else gui.popupTip("Accelerate to " ~ data("transition-kt") ~ " kt before cutting tip jets");
}

var update = func {
   var now = getprop("/sim/time/elapsed-sec");
   var dt = last==nil ? 0 : now-last;
   last = now;
   var angles = [getprop("/orientation/pitch-deg"),getprop("/orientation/roll-deg"),
                 getprop("/orientation/heading-deg")];
   if (dt<=0 or dt>.5) {
      prev = angles;
      return;
   }
   var fuel = getprop(tank) or 0;
   if (fuel<=0) stop();
   var run = read("run");
   var power = run and !read("free");
   var speed = getprop("/velocities/airspeed-kt") or 0;
   var rpm = getprop("/rotors/main/rpm") or 0;
   var nr = rpm/data("rpm");
   var collective = getprop("/controls/engines/engine/throttle") or 0;
   var prop = read("prop-command")*run;
   # Reduce blade pitch and trim for upward flow through the unpowered
   # disc. Keep the pilot's lever position through conversion and relight.
   var trim = 0;
   var cyclicGain = data("gain");
   if (data("prop-rpm")) {
      var kt = data("transition-kt");
      # On relight restore helicopter pitch progressively with deceleration.
      # Raising it all at once at cruise speed produces a large pitch-up.
      if (read("free")) conversion = math.min(1,conversion+dt*.5);
      elsif (conversion>0) {
         var low = data("helicopter-kt");
         var residual = math.clamp((speed-low)/(data("free-kt")-low),0,conversion);
         conversion = math.max(residual,conversion-dt*.5);
      }
      var f = math.clamp((speed-kt)/(data("cruise-kt")-kt),0,1);
      trim = conversion*((1-f)*data("entry-deg")+f*data("cruise-deg"));
      if (data("linked-controls")) {
         # Aileron and elevator authority grows with dynamic pressure.
         var ratio = speed/data("cruise-kt");
         cyclicGain /= 1+ratio*ratio;
         # Lowering blade pitch alone barely changes the flight path
         # with the wing carrying lift. Ease the nose down by up to 2 deg.
         trim -= 2*conversion*math.max(0,1-collective/.56);
      }
      collective *= 1-conversion*(1-data("free-pitch-ratio"));
   }
   write("collective",collective);
   write("power",power);
   write("nr",nr);
   write("lit",power and rpm>=data("light-rpm"));
   setprop("/systems/vacuum/suction-inhg",run ? 5 : 0);
   # YASim's total-torque property is torque times rated angular speed (W).
   var torque = (getprop("/rotors/gear/total-torque") or 0)/data("drive-w");
   write("reaction",clamp(torque));
   # Convert propulsive power to thrust with a finite static limit.
   write("prop",prop*42.5/math.max(42.5,abs(speed)*.51444/.8));
   write("prop-rpm",data("prop-rpm")*run*math.min(1,nr*1.6));
   var flow = data("flow")*(power ? .58+.42*math.max(0,torque) : .07+.22*prop);
   if (run and !getprop("/sim/freeze/fuel")) setprop(tank,math.max(0,fuel-flow*dt/1632.93));
   write("fuel-percent",fuel*45.359237/data("fuel-kg"));

   # Attitude and yaw-rate augmentation for short-travel simulator controls.
   var command = func(axis) clamp(getprop("/controls/flight/" ~ axis) +
                                 getprop("/controls/flight/" ~ axis ~ "-trim"));
   var err = [angles[0]-trim+16*command("elevator"),25*command("aileron")-angles[1],0];
   for (var i=0; i<3; i+=1) {
      var gain = i==2 ? data("gain") : cyclicGain;
      var rate = math.mod(angles[i]-prev[i]+540,360)-180;
      rate /= dt;
      if (i==2) err[i] = 32*command("rudder")-rate;
      if (nr<.6 or (collective<.12 and !conversion)) bias[i]=0;
      else bias[i]=math.clamp(bias[i]+dt*err[i]*gain*.28,-.65,.65);
      var response = i==2 ? err[i]*data("yaw-gain") : gain*(err[i]+(i==0?.48:-.48)*rate);
      write(["long","lat","yaw"][i],clamp(response+bias[i])*(i==2?math.min(1,nr*nr):1));
   }
   prev = angles;
}

var timer = maketimer(.016,update);
setlistener("/sim/signals/fdm-initialized",func {
   if (getprop("/sim/signals/fdm-initialized")) {
      last = nil;
      conversion = 0;
      stop();
      timer.start();
   }
},1);
