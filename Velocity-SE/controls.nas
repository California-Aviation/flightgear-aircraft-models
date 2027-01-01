var systems = func {};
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
