var pre = 0;
var prerotate = func { pre = !pre; };
var last = nil;
var trim = [0,0];
var heading = nil;
var bound = func(x) math.clamp(x,-1,1);
var systems = func {
   var rpm = getprop("rotors/main/rpm") or 0;
   var ground = getprop("gear/gear[1]/wow") and getprop("gear/gear[2]/wow");
   if (!ground or !getprop("controls/gear/brake-parking") or !getprop("engines/engine/running")) pre=0;
   setprop("controls/rotor/clutch",pre);
   setprop("controls/rotor/target",.84);
   setprop("controls/rotor/brake",ground and !getprop("engines/engine/running") and rpm<140 ? 1 : 0);
   # Approximate the stabilising head with attitude and rate feedback.
   # Only head tilt is commanded. Rotor speed and thrust remain free.
   var now = getprop("sim/time/elapsed-sec");
   var p = getprop("orientation/pitch-deg");
   var b = getprop("orientation/roll-deg");
   var dt = last==nil ? 0 : now-last[0];
   var q = 0;
   var roll = 0;
   if (dt>0 and dt<.25) {
      q = (p-last[1])/dt;
      roll = math.periodic(-180,180,b-last[2])/dt;
   } else dt=0;
   last = [now,p,b];
   var stick = func(axis) bound(getprop("controls/flight/"~axis)+getprop("controls/flight/"~axis~"-trim"));
   var ep = 6-18*stick("elevator")-p;
   var eb = b-30*stick("aileron");
   # Use a small bank correction for lateral rotor thrust with centred controls.
   var hdg = getprop("orientation/heading-deg");
   if (ground or abs(stick("aileron"))>.025 or abs(stick("rudder"))>.025) heading=nil;
   else {
      if (heading==nil) heading=hdg;
      eb-=math.clamp(.75*math.periodic(-180,180,heading-hdg),-5,5);
   }
   var power = getprop("controls/engines/engine/throttle");
   if (ground or rpm<250) trim=[0,0];
   else {
      trim[0]=math.clamp(trim[0]+ep*.037*dt,-.6,.6);
      trim[1]=math.clamp(trim[1]+eb*.03*dt,-.5,.5);
   }
   setprop("controls/rotor/fore",bound(trim[0]-.26+.070*ep-.024*q));
   setprop("controls/rotor/side",bound(trim[1]+.36*power+.056*eb+.019*roll));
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
