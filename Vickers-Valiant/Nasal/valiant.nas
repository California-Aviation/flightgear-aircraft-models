# YASim's turbojets always idle internally. Gate their commanded thrust
# and supply separate panel indications for the optional ground start.
var panel = "/sim/valiant/";
var ready = [0, 0, 0, 0];
var start_time = nil;
var start_interval = 9;

var fuel = func {
   var total = 0;
   for (var i = 0; i < 9; i += 1) total += getprop(sprintf("/consumables/fuel/tank[%d]/level-lbs", i)) or 0;
   return total;
};

var throttles_closed = func {
   for (var i = 0; i < 4; i += 1) {
      if ((getprop(sprintf("/controls/engines/engine[%d]/throttle", i)) or 0) > .05) return 0;
   }
   return 1;
};

var start = func {
   if (start_time != nil) return;
   if (ready[0] and ready[1] and ready[2] and ready[3]) return gui.popupTip("Avons already running");
   if (!throttles_closed()) return gui.popupTip("Close all four throttles to start");
   if (fuel() <= 0) return gui.popupTip("No fuel");
   start_time = getprop("/sim/time/elapsed-sec");
   gui.popupTip("Starting Avons in sequence");
};

var update = func {
   var total = fuel();
   var elapsed = 0;
   if (start_time != nil) {
      if (!throttles_closed() or total <= 0) {
         start_time = nil;
         gui.popupTip("Start cancelled: check fuel and throttles");
      } else {
         elapsed = getprop("/sim/time/elapsed-sec") - start_time;
      }
   }
   var gyro = 0;
   var all_ready = 1;
   for (var i = 0; i < 4; i += 1) {
      var spool = math.clamp(elapsed/start_interval - i, 0, 1);
      if (spool >= 1) ready[i] = 1;
      if (total <= 0) ready[i] = 0;
      all_ready = all_ready and ready[i];
      gyro = gyro or ready[i];
      var controls = sprintf("/controls/engines/engine[%d]/", i);
      var engine = sprintf("/engines/engine[%d]/", i);
      var dial = panel ~ sprintf("engine[%d]/", i);
      var n1 = getprop(engine ~ "n1") or 0;
      var jpt = ((getprop(engine ~ "egt-degf") or 32) - 32)*5/9;
      # Oil pressure is inferred from shaft speed: YASim has no Avon oil system.
      setprop(dial ~ "rpm", ready[i] ? n1*8200/102 : 4400*spool);
      # The generic jet reports ambient EGT at idle; retain a warm idle indication.
      setprop(dial ~ "jpt-c", ready[i] ? 315+.52*math.max(0,jpt) : 315*spool);
      setprop(dial ~ "oil-psi", ready[i] ? math.clamp(n1*.55,0,60) : spool*25);
      setprop(dial ~ "running", ready[i]);
      setprop(controls ~ "avon-throttle", ready[i] ? (getprop(controls ~ "throttle") or 0) : 0);
   }
   if (all_ready and start_time != nil) {
      start_time = nil;
      gui.popupTip("All four Avons running");
   }
   setprop(panel ~ "fuel-lbs", total);
   # Generic FlightGear AH and DI take a suction input. Feed it from the
   # simulated generator state; no piston-engine vacuum pump is installed.
   setprop("/systems/vacuum/suction-inhg", gyro ? 5 : 0);
   var alt = getprop("/position/altitude-ft") or 0;
   # Pilot's Notes, para. 78: cruise setting, 8,000 ft and 9 psi maximum differential.
   var ambient = 14.696*math.pow(math.max(.50,1-alt/145442),5.256);
   var cabin = math.min(alt, math.max(8000,145442*(1-math.pow((ambient+9)/14.696,1/5.256))));
   setprop(panel ~ "cabin-altitude-ft", gyro ? cabin : alt);
};

var timer = maketimer(.05, update);
setlistener("/sim/signals/fdm-initialized", func {
   start_time = nil;
   var cold = getprop(panel ~ "cold-start") and getprop("/sim/presets/onground");
   ready = cold ? [0,0,0,0] : [1,1,1,1];
   if (cold) setprop("/controls/gear/brake-parking",1);
   update();
   if (!timer.isRunning) timer.start();
}, 1);
