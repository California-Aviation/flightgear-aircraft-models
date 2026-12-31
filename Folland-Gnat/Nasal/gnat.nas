# The YASim jet idles internally. Isolate its throttle and indications
# until the simulated low-pressure air start reaches ground idle.
var panel = "/sim/gnat/";
var engine = "/controls/engines/engine[0]/";
var fuel = "/consumables/fuel/tank[0]/level-lbs";
var starting = nil;

var start = func {
   if (getprop(panel ~ "ready")) gui.popupTip("Orpheus already running");
   elsif (starting == nil) {
      if ((getprop(engine ~ "throttle") or 0) > .05) gui.popupTip("Close throttle to start");
      elsif ((getprop(fuel) or 0) <= 0) gui.popupTip("No fuel");
      else {
         starting = getprop("/sim/time/elapsed-sec");
         gui.popupTip("Orpheus starting");
      }
   }
};

# AP 101B-1801-15 Appendix A. The diesel supplies are separate from Avtur.
var colours = ["white","red","blue"];
var colour = 0;
var remaining = [];
var last = nil;
var smoke = func(change) {
   var on = getprop(panel ~ "smoke");
   if (change) colour = colour == 2 ? 0 : colour+1;
   else on = !on;
   if (on and !getprop(panel ~ "ready")) return gui.popupTip("Start Orpheus before selecting smoke");
   if (remaining[colour] <= 0) on = 0;
   setprop(panel ~ "smoke", on ? colour+1 : 0);
   last = on ? getprop("/sim/time/elapsed-sec") : nil;
   gui.popupTip(sprintf("%s smoke %s (%d s left)",colours[colour],on ? "on" : "off",remaining[colour]));
};

var selector = func(main, speed) {
   var down = getprop("/controls/gear/gear-down");
   if (!down and main > .99 and speed < 140) {
      down = 1;
      setprop("/controls/gear/gear-down", 1);
      gui.popupTip("Gear retraction inhibited below 140 kt");
   }
   var brake = getprop("/controls/flight/speedbrake");
   if (brake and (down or main > .278)) {
      setprop("/controls/flight/speedbrake", 0);
      brake = 0;
   }
   setprop("/controls/gear/gnat-down", down);
   setprop("/controls/gear/airbrake", brake);
   return down;
};

# Set the clean configuration before the first FDM step. Starting fast
# with the undercarriage down would apply the full nose-up datum shift.
var vc = getprop("/sim/presets/airspeed-kt") or 0;
if (!getprop("/sim/presets/onground") and vc >= 200) {
   setprop("/controls/gear/gear-down", 0);
   # Initial trim estimate from level-flight trials, linear in 1/q.
   var trim = "/controls/flight/elevator-trim";
   if (math.abs(getprop(trim)+.166667) < .00001) setprop(trim, math.min(-.006,.048-14500/(vc*vc)));
}
setprop("/controls/gear/gnat-down", getprop("/controls/gear/gear-down"));

var update = func {
   var throttle = getprop(engine ~ "throttle") or 0;
   var ready = getprop(panel ~ "ready");
   var spool = 0;
   if (starting != nil) {
      spool = (getprop("/sim/time/elapsed-sec") - starting) / 17;
      if (throttle > .05 or (getprop(fuel) or 0) <= 0) {
         starting = nil;
         spool = 0;
         gui.popupTip("Start cancelled: check throttle and fuel");
      } elsif (spool >= 1) {
         starting = nil;
         ready = 1;
         gui.popupTip("Orpheus running");
      }
   }
   if ((getprop(fuel) or 0) <= 0) ready = 0;
   setprop(panel ~ "ready", ready);
   setprop(engine ~ "gnat-throttle", ready ? throttle : 0);
   var rpm = ready ? (getprop("/engines/engine[0]/n1") or 0) : 36 * spool;
   setprop(panel ~ "rpm", rpm);
   # AP 101B-1801-15, 1-1: alternator on line at 30%. The stock
   # attitude and heading indicators use suction as their power input.
   setprop("/systems/vacuum/suction-inhg", rpm >= 30 ? 5 : 0);
   if (last != nil) {
      var now = getprop("/sim/time/elapsed-sec");
      remaining[colour] = math.max(0, remaining[colour] - (now-last));
      last = now;
      if (!ready or remaining[colour] <= 0) smoke(0);
   }

   var speed = getprop("/velocities/airspeed-kt") or 0;
   var main = getprop("/gear/gear[1]/position-norm") or 0;
   var down = selector(main, speed);
   var pos = math.min(1, main*108/30);
   var travel = math.max(0, (108*main-30)/78);
   setprop("/surface-positions/speedbrake-pos-norm", down ? 0 : pos);
   setprop("/controls/gear/fairing-drag", pos-travel);

   # Powered slab tail, AP 101B-1801-15, 1-5. Approximate the q-gearing
   # schedule and the 3.5 degree datum change beyond the airbrake stop.
   var mach = getprop("/velocities/mach") or 0;
   var gearing = math.clamp(1 - .002*(speed-200) + 2*math.max(0,mach-.82),.32,1);
   # Approximate the progressive cam with 40% gain at neutral and full travel at the stops.
   var pitch = getprop("/controls/flight/elevator") or 0;
   setprop("/controls/flight/gnat-elevator", gearing * pitch * (.4 + .6*math.abs(pitch)));
   setprop("/controls/flight/gnat-datum", -travel*3.5/15);

   # Display modification: full throw below 190 kt with three greens,
   # 140 kt otherwise. The high-speed stop limits travel to 16 degrees.
   var low = speed < (main >= .99 ? 190 : 140);
   var stick = (getprop("/controls/flight/aileron") or 0) + (getprop("/controls/flight/aileron-trim") or 0);
   setprop("/controls/flight/gnat-aileron", math.clamp(stick,-1,1) * (low ? 1 : 16/28));
};

var timer = maketimer(.025, update);
setlistener("/sim/signals/fdm-initialized", func {
   if (!getprop("/sim/signals/fdm-initialized")) return;
   starting = nil;
   remaining = [210,40,40];
   colour = 0;
   last = nil;
   setprop(panel ~ "smoke", 0);
   var cold = getprop(panel ~ "cold-start") and getprop("/sim/presets/onground");
   if (cold) setprop("/controls/gear/brake-parking", 1);
   setprop(panel ~ "ready", !cold);
   update();
   if (!timer.isRunning) timer.start();
}, 1);
