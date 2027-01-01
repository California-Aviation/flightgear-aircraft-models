# YASim's jet runs at idle with zero demand. Gate the throttle during start.
var ctl = "controls/engines/engine/";
var spool = 0;
var starting = 0;
var start = func {
   if (starting or spool >= 1) return;
   starting = getprop("sim/time/elapsed-sec");
   setprop(ctl ~ "throttle", 0);
   setprop(ctl ~ "cutoff", 0);
}
var update = maketimer(0.05, func {
   if (starting) spool = math.min(1, (getprop("sim/time/elapsed-sec") - starting) / 10);
   if (spool >= 1) starting = 0;
   var ready = spool >= 1 and !getprop("engines/engine/out-of-fuel");
   setprop(ctl ~ "avon-throttle", ready ? getprop(ctl ~ "throttle") : 0);
   setprop("engines/engine/avon-n1", spool * (getprop("engines/engine/n1") or 0));
   setprop("engines/engine/running", ready);
   setprop("systems/vacuum/suction-inhg", ready ? 5 : 0);
});
setlistener("sim/signals/fdm-initialized", func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   starting = 0;
   spool = getprop("sim/presets/onground") ? 0 : 1;
   setprop(ctl ~ "cutoff", !spool);
   update.start();
}, 1);
