# The Skyhawk's second engine slot is the 180 hp installation.
var engine = "/fdm/jsbsim/propulsion/engine[1]/";
var cht = nil;
var instruments = maketimer(0.2, func {
   var bus = (getprop("/systems/electrical/volts") or 0) > 20;
   var gear = getprop("/gear/gear[0]/position-norm");
   var map = getprop(engine ~ "map-inhg") or 0;
   # Throttle linkage switch, with a small allowance for joystick travel.
   var idle = getprop("/controls/engines/current-engine/throttle") <= 0.05;
   var flaps = getprop("/fdm/jsbsim/fcs/flap-pos-deg") or 0;
   setprop("/instrumentation/cutlass/up", bus and gear < 0.001);
   setprop("/instrumentation/cutlass/down", bus and gear > 0.999);
   setprop("/instrumentation/cutlass/warning", bus and gear < 0.999 and (idle or flaps > 20));

   # Lumped head temperature (C): approximate heat input and airflow conductance.
   var oat = getprop("/environment/temperature-degc") or 0;
   if (cht == nil) cht = oat;
   var power = math.max(0, getprop(engine ~ "power-hp") or 0) / 180;
   var rpm = getprop("/engines/active-engine/rpm") or 0;
   var ias = math.max(0, getprop("/velocities/airspeed-kt") or 0);
   var cowl = getprop("/controls/engines/engine/cowl-flaps-norm");
   var heat = getprop("/engines/active-engine/running") ? 50 + 210 * power : 0;
   var cooling = 0.66 + 0.0035 * ias + 0.00004 * rpm + cowl * (0.18 + 0.0015 * ias);
   cht += (oat + heat / cooling - cht) * (1 - math.exp(-0.2 * cooling / 125));
   setprop("/instrumentation/cutlass/cht-degf", 32 + 1.8 * cht);
   setprop("/instrumentation/cutlass/display", bus ?
      sprintf("MP %4.1f   CHT %3.0f F", map, 32 + 1.8 * cht) : "");
});
setlistener("/sim/signals/fdm-initialized", func instruments.start());
