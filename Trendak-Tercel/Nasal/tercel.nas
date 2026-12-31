var left = aircraft.door.new("/sim/model/doors/left", 1.5);
var right = aircraft.door.new("/sim/model/doors/right", 1.5);

var prerotator = func(on) { setprop("/controls/rotor/prerotator", on) }
var brake = func(on) { setprop("/controls/rotor/brake-command", on) }
var ignition = func {
   var mags = "/controls/engines/engine[0]/magnetos";
   setprop(mags, getprop(mags) ? 0 : 3);
}

var start_pending = getprop("/sim/hot-start");
var starter_until = nil;
var hot_start = func {
   start_pending = 0;
   if (starter_until != nil or getprop("/velocities/groundspeed-kt") >= 3) return;
   var engine = "/controls/engines/engine[0]/";
   setprop(engine ~ "master-bat", 1);
   setprop(engine ~ "master-alt", 1);
   setprop("/controls/switches/master-avionics", 1);
   if (getprop("/engines/engine[0]/running")) return;
   setprop("/controls/gear/brake-parking", 1);
   setprop(engine ~ "magnetos", 3);
   setprop(engine ~ "mixture", .77);
   setprop(engine ~ "throttle", .24);
   setprop(engine ~ "starter", 1);
   starter_until = getprop("/sim/time/elapsed-sec") + 8;
}

var supported = func { return getprop("/gear/gear[1]/wow") and getprop("/gear/gear[2]/wow"); }

var update = func {
   if (start_pending and getprop("/sim/sceneryloaded")) hot_start();
   if (starter_until != nil and (getprop("/engines/engine[0]/running")
         or getprop("/sim/time/elapsed-sec") >= starter_until)) {
      setprop("/controls/engines/engine[0]/starter", 0);
      starter_until = nil;
   }
   var grounded = supported();
   var rotor_rpm = getprop("/rotors/main/rpm") or 0;
   var brake_on = grounded and getprop("/controls/rotor/brake-command") and rotor_rpm <= 150;
   var engaged = grounded and (getprop("/velocities/groundspeed-kt") or 0) < 4
      and getprop("/controls/rotor/prerotator") and !brake_on
      and getprop("/engines/engine[0]/running") and (getprop("/rotors/main/tilt/pitch-deg") or 0) <= 15;
   setprop("/controls/rotor/brake", brake_on ? 1 : 0);
   setprop("/controls/rotor/prerotator-engaged", engaged ? 1 : 0);
   # A single governor approximates the AFM's staged mechanical clutch:
   # low-power engagement and up to 200 RPM with the throttle opened.
   var erpm = getprop("/engines/engine[0]/rpm") or 0;
   setprop("/controls/rotor/drive-speed", math.clamp(erpm / 4400, .26, .515));
}

var timer = maketimer(.05, update);
setlistener("/sim/signals/fdm-initialized", func { timer.start() });
setlistener("/sim/signals/reinit", func {
   if (starter_until != nil) setprop("/controls/engines/engine[0]/starter", 0);
   starter_until = nil;
   start_pending = getprop("/sim/hot-start");
   prerotator(0);
   brake(0);
   setprop("/controls/rotor/prerotator-engaged", 0);
   setprop("/controls/rotor/brake", 0);
});
