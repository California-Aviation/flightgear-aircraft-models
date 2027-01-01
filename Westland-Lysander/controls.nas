var flap = 0;
var locked = 0;
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   locked=0;
   flap=1;
   if (!getprop("sim/presets/onground")) {
      # Start near the trimmed YASim solution with the propeller turning.
      var v=math.clamp(getprop("sim/presets/airspeed-kt") or 120,70,180);
      flap=math.clamp((74-v)/9,0,1);
      setprop("engines/engine/rpm",2500);
      setprop("controls/flight/elevator-trim",math.max(-.42,.094-2780/(v*v)));
      setprop("controls/flight/aileron-trim",-.01);
      setprop("controls/engines/engine/throttle",.13*math.pow(v/120,4.55));
   }
   setprop("controls/flight/flaps",flap);
},1);
var lock = func {
   if (locked) locked=0;
   elsif (flap>.96) locked=1;
};
var systems = func {
   var v = getprop("velocities/airspeed-kt") or 0;
   var alpha = getprop("orientation/alpha-deg") or 0;
   setprop("sim/lysander/locked",locked);
   var demand = math.clamp(math.max((74-v)/9,(alpha-8)/5),0,1);
   flap += math.clamp((locked ? 1 : demand)-flap,-.022,.022);
   setprop("controls/flight/flaps",flap);
   setprop("sim/lysander/outer",math.clamp(math.max((70-v)/9,(alpha-9)/5),0,1));
   var rudder = getprop("controls/flight/rudder");
   var blend = math.clamp((v-10)/19,0,1);
   var ground = getprop("gear/gear[1]/wow") or getprop("gear/gear[2]/wow");
   var rate = getprop("fdm/yasim/velocities/vrot-z") or 0;
   setprop("controls/flight/tailwheel",rudder*(1-.85*blend));
   setprop("controls/flight/damping",ground ? math.clamp(24*blend*rate,-.82,.82) : 0);
   # Limit wheel torque on the tall undercarriage to keep the tail down.
   var speed = abs(getprop("velocities/groundspeed-kt") or 0);
   var limit = .32+.68*math.clamp(1-speed/3,0,1);
   foreach (var side; ["left","right"]) {
      var brake = math.max(getprop("controls/gear/brake-parking"),getprop("controls/gear/brake-"~side));
      setprop("controls/gear/lysander-"~side,limit*brake);
   }
};
var ctl = "controls/engines/engine/";
var until = 0;
var start = func {
   if (getprop("engines/engine/running")) return;
   setprop(ctl~"magnetos",3);
   setprop(ctl~"mixture",1);
   setprop(ctl~"propeller-pitch",1);
   setprop(ctl~"throttle",.14);
   until = getprop("sim/time/elapsed-sec")+8;
};
var stop = func {
   until = 0;
   setprop(ctl~"magnetos",0);
   setprop(ctl~"starter",0);
};
var update = maketimer(.033,func {
   if (until) {
      if (getprop("engines/engine/running") or getprop("sim/time/elapsed-sec")>until) until=0;
      setprop(ctl~"starter",until ? 1 : 0);
   }
   setprop("systems/vacuum/suction-inhg",getprop(ctl~"master-bat") ? 5 : 0);
   systems();
});
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   if (!getprop("sim/presets/onground")) {
      setprop("controls/gear/brake-parking",0);
      setprop(ctl~"magnetos",3);
      setprop(ctl~"mixture",1);
      setprop(ctl~"propeller-pitch",1);
   }
   update.start();
},1);
