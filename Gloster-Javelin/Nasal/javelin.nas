# The YASim jet runs continuously at idle. Isolate the throttle, reheat,
# engine sound and panel during a simulated pair of cartridge starts.
var panel = "/sim/javelin/";
var fuel = "/consumables/fuel/tank[0]/level-lbs";
var controls = ["/controls/engines/engine[0]/", "/controls/engines/engine[1]/"];
var started = nil;
var vc = getprop("/sim/presets/airspeed-kt") or 0;
if (!getprop("/sim/presets/onground") and vc >= 200) {
   setprop("/controls/gear/gear-down",0);
   var trim = "/controls/flight/elevator-trim";
   if (math.abs(getprop(trim)+.24) < .00001) setprop(trim,.018-7600/(vc*vc));
}
var closed = func {
   foreach (var path; controls)
      if ((getprop(path ~ "throttle") or 0) > .05) return 0;
   return 1;
};

var start = func {
   if (getprop(panel ~ "ready")) gui.popupTip("Both Sapphires running");
   elsif (started == nil) {
      if (!closed()) gui.popupTip("Close both throttles");
      elsif ((getprop(fuel) or 0) <= 0) gui.popupTip("Check fuel");
      else {
         started = getprop("/sim/time/elapsed-sec");
         gui.popupTip("Starting Sapphires - keep throttles closed");
      }
   }
};

var update = func {
   var ready = getprop(panel ~ "ready");
   var elapsed = 0;
   if ((getprop(fuel) or 0) <= 0) ready = 0;
   if (started != nil) {
      if (!closed() or (getprop(fuel) or 0) <= 0) {
         started = nil;
         gui.popupTip("Start cancelled - check throttles and fuel");
      } else {
         elapsed = getprop("/sim/time/elapsed-sec") - started;
         if (elapsed >= 18) {
            started = nil;
            ready = 1;
            gui.popupTip("Both Sapphires running");
         }
      }
   }
   setprop(panel ~ "ready", ready);
   var power = 0;
   var high = getprop("/position/altitude-ft") >= 20000;
   for (var i=0; i<2; i+=1) {
      var prop = panel ~ "engine[" ~ i ~ "]/";
      var jet = "/engines/engine[" ~ i ~ "]/";
      var run = ready or elapsed >= 10+8*i;
      var rpm = run ? (getprop(jet ~ "n1") or 0) : 3.5*math.max(0,elapsed-8*i);
      var throttle = ready ? (getprop(controls[i] ~ "throttle") or 0) : 0;
      # Reserve the last 7% for reheat at altitude; inhibit it on takeoff.
      var reheat = high ? math.clamp((throttle-.93)/.07,0,1) : 0;
      setprop(controls[i] ~ "javelin-throttle", math.min(1,throttle/.93));
      setprop(controls[i] ~ "javelin-reheat", reheat);
      setprop(prop ~ "running", run);
      setprop(prop ~ "rpm", rpm);
      setprop(prop ~ "egt-degc", run ? ((getprop(jet ~ "egt-degf") or 32)-32)/1.8 : 0);
      if (run and rpm > 25) power = 1;
   }
   # Stock AI and DI use suction as the gyro power input.
   setprop("/systems/vacuum/suction-inhg",power ? 5 : 0);
};

var timer = maketimer(.04,update);
setlistener("/sim/signals/fdm-initialized", func {
   if (!getprop("/sim/signals/fdm-initialized")) return;
   started = nil;
   var cold = getprop(panel ~ "cold-start") and getprop("/sim/presets/onground");
   if (cold) setprop("/controls/gear/brake-parking",1);
   setprop(panel ~ "ready",!cold);
   update();
   if (!timer.isRunning) timer.start();
},1);
