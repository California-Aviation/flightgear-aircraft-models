# YASim's jet runs at idle internally; gate thrust during the optional
# ground start and drive the cockpit indications from the exposed spool.
var panel = "/sim/vampire/";
var engine = "/engines/engine[0]/";
var controls_root = "/controls/engines/engine[0]/";
var fuel = "/consumables/fuel/tank[0]/";
var start_time = nil;

var advance = func {
   var throttle = getprop(controls_root ~ "throttle") or 0;
   var ready = getprop(panel ~ "ready");
   var spool = 0;
   if (start_time != nil) {
      var elapsed = getprop("/sim/time/elapsed-sec") - start_time;
      if (throttle > 0.05 or (getprop(fuel ~ "level-lbs") or 0) <= 0) {
         start_time = nil;
         gui.popupTip("Start cancelled: close throttle and check fuel");
      } elsif (elapsed >= 4) {
         start_time = nil;
         ready = 1;
         setprop(panel ~ "ready", 1);
         gui.popupTip("Goblin running");
      } else {
         spool = elapsed / 4;
      }
   }
   setprop(controls_root ~ "vampire-throttle", ready ? throttle : 0);
   setprop("/systems/vacuum/suction-inhg", ready ? 5 : 0);
   var n1 = getprop(engine ~ "n1") or 0;
   setprop(panel ~ "rpm", 100 * n1 * (ready ? 1 : spool));
   var egt = getprop(engine ~ "egt-degf") or 59;
   # Approximate idle heat and scale YASim's generic exhaust temperature.
   setprop(panel ~ "jpt-c", (395 + 0.45 * (egt - 32) / 1.8) * (ready ? 1 : spool));
   setprop(panel ~ "fuel-imp-gal", (getprop(fuel ~ "level-gal_us") or 0) * 0.832674);
};

var instruments = maketimer(0.05, advance);
var init = func {
   start_time = nil;
   var cold = getprop(panel ~ "cold-start") and getprop("/sim/presets/onground");
   if (cold) setprop("/controls/gear/brake-parking", 1);
   setprop(panel ~ "ready", !cold);
   advance();
   if (!instruments.isRunning) instruments.start();
};

var start = func {
   if (getprop(panel ~ "ready")) {
      gui.popupTip("Goblin already running");
   } elsif (start_time == nil) {
      if ((getprop(controls_root ~ "throttle") or 0) > 0.05) {
         gui.popupTip("Close throttle to start the Goblin");
      } elsif ((getprop(fuel ~ "level-lbs") or 0) <= 0) {
         gui.popupTip("No fuel");
      } else {
         start_time = getprop("/sim/time/elapsed-sec");
         gui.popupTip("Goblin starting");
      }
   }
};

setlistener("/sim/signals/fdm-initialized", init, 1);
