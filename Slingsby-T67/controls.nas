var military = getprop("sim/t67/m260");
var hood = 0;
var last = 0;
var canopy = func {
   if (getprop("velocities/groundspeed-kt")<5 and getprop("gear/gear[1]/wow")) hood=1-hood;
};
var systems = func {
   var v = getprop("velocities/airspeed-kt") or 0;
   if (v>15) hood=0;
   var h = getprop("sim/t67/open") or 0;
   var now = getprop("sim/time/elapsed-sec");
   var step = math.clamp((now-last)/1.5,0,1);
   last=now;
   setprop("sim/t67/open",h+math.clamp(hood-h,-step,step));
   var fuel = getprop("consumables/fuel/tank/level-lbs") or 0;
   if (military) fuel+=getprop("consumables/fuel/tank[1]/level-lbs") or 0;
   setprop("sim/t67/litres",fuel*.45359237/.72);
   setprop("controls/flight/steering",getprop("controls/flight/rudder")*math.clamp(1-v/45,.16,1));
};
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   hood=0;
   if (!getprop("sim/presets/onground")) {
      var v=math.clamp(getprop("sim/presets/airspeed-kt") or 100,60,military ? 152 : 112);
      setprop("engines/engine/rpm",military ? 2700 : 24.6*v);
      setprop("controls/flight/elevator-trim",.096-(military ? 2300 : 1370)/(v*v));
      setprop("controls/flight/aileron-trim",-.01);
      var power = military ? .16*math.pow(v/100,4.3) : .8*math.pow(v/100,2.25);
      setprop("controls/engines/engine/throttle",math.min(1,power));
   }
},1);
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
