var starting = 0;
var start = func {
   if (getprop("engines/engine/running")) return;
   starting = 1;
   setprop("controls/engines/engine/starter",1);
};
var stop = func {
   starting = 0;
   setprop("controls/engines/engine/starter",0);
   setprop("controls/engines/engine/cutoff",1);
};
var update = maketimer(.05,func {
   setprop("systems/vacuum/suction-inhg",getprop("controls/engines/engine/master-bat") ? 5 : 0);
   if (!starting) return;
   setprop("controls/engines/engine/starter",1);
   if (getprop("engines/engine/n2") >= 16) setprop("controls/engines/engine/cutoff",0);
   if (getprop("engines/engine/running")) {
      setprop("controls/engines/engine/starter",0);
      starting = 0;
   }
});
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   if (getprop("sim/presets/onground")) stop();
   else {
      setprop("controls/gear/brake-parking",0);
      setprop("controls/gear/gear-down",0);
      setprop("controls/engines/engine/cutoff",0);
      setprop("engines/engine/running",1);
   }
   update.start();
},1);
