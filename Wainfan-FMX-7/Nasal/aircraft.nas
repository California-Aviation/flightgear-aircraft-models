# Shared startup and instrument wiring. All positions and engine states come
# from the FDM; the electric gyro drive supplies the stock instrument models.
var base = "/sim/tailless/";
var n = getprop(base ~ "engine-count");
var jet = getprop(base ~ "jet");
var drag_rudder = getprop(base ~ "drag-rudder");
var turn_gyro = getprop(base ~ "turn-gyro");
var start_time = nil;
var battery = props.globals.getNode("/controls/engines/engine[0]/master-bat", 1);

var read_engine = func(i, name) getprop("/engines/engine[" ~ i ~ "]/" ~ name);
var read_control = func(i, name) getprop("/controls/engines/engine[" ~ i ~ "]/" ~ name);
var write_control = func(i, name, state) setprop("/controls/engines/engine[" ~ i ~ "]/" ~ name, state);

var advance = func {
   var powered = !n or battery.getBoolValue();
   setprop("/systems/gyro-drive/pressure-equivalent-inhg", powered ? 5 : 0);
   if (turn_gyro) setprop("/systems/electrical/outputs/turn-coordinator", powered ? 12 : 0);
   if (drag_rudder) {
      var yaw = getprop("/surface-positions/rudder-pos-norm") or 0;
      setprop(base ~ "drag-left", math.max(0, -yaw));
      setprop(base ~ "drag-right", math.max(0, yaw));
   }
   if (start_time == nil) return;
   var expired = getprop("/sim/time/elapsed-sec") - start_time > 18;
   var fuel = (getprop("/consumables/fuel/tank[0]/level-lbs") or 0) > 0;
   var pending = 0;
   var failed = 0;
   for (var i = 0; i < n; i += 1) {
      if (read_engine(i, "running") and (jet or (read_engine(i, "rpm") or 0) > 700)) {
         write_control(i, "starter", 0);
      } elsif (expired or !fuel or !battery.getBoolValue()) {
         write_control(i, "starter", 0);
         if (jet) write_control(i, "cutoff", 1);
         failed = 1;
      } else {
         write_control(i, "starter", 1);
         if (jet and (read_engine(i, "n2") or 0) > 16) write_control(i, "cutoff", 0);
         pending = 1;
      }
   }
   if (pending) return;
   start_time = nil;
   gui.popupTip(failed ? "Start incomplete: check fuel and battery" : "Engines running");
};

var start = func {
   if (!n or start_time != nil) return;
   if (!battery.getBoolValue() or (getprop("/consumables/fuel/tank[0]/level-lbs") or 0) <= 0) {
      gui.popupTip("Start requires battery and fuel");
      return;
   }
   var stopped = 0;
   for (var i = 0; i < n; i += 1) {
      if (read_engine(i, "running")) continue;
      if ((read_control(i, "throttle") or 0) > .12) {
         gui.popupTip("Close throttles to start");
         return;
      }
      stopped = 1;
   }
   if (!stopped) return;
   if (jet) {
      for (var i = 0; i < n; i += 1) {
         if (!read_engine(i, "running")) write_control(i, "cutoff", 1);
      }
   }
   if (!jet and (read_control(0, "throttle") or 0) < .09) write_control(0, "throttle", .09);
   start_time = getprop("/sim/time/elapsed-sec");
   gui.popupTip("Starting engines");
   advance();
};

var update = maketimer(.10, advance);
setlistener("/sim/signals/fdm-initialized", func {
   start_time = nil;
   var onground = getprop("/sim/presets/onground");
   if (n and !onground) {
      # JSBSim initializes the propeller RPM or turbine spool along with the
      # running state. Keep FlightGear's mirrored controls in sync.
      setprop("/fdm/jsbsim/propulsion/set-running", -1);
      for (var i = 0; i < n; i += 1) {
         if (jet) write_control(i, "cutoff", 0);
         if ((read_control(i, "throttle") or 0) < .12) write_control(i, "throttle", .62);
         if (jet) setprop("/engines/engine[" ~ i ~ "]/running", 1);
      }
      # FlightGear 2020.3 can leave a piston propeller stationary after trim.
      if (!jet) start_time = getprop("/sim/time/elapsed-sec");
   }
   if (n and onground) setprop("/controls/gear/brake-parking", 1);
   advance();
   if (!update.isRunning) update.start();
}, 1);
