# YASim water contacts give little yaw damping at low speed. Model the
# lateral resistance of the immersed chines at two stations, 1.4 m either
# side of the mast. Velocity is positive right, YASim force positive left.
var mooring_hdg = nil;
var chine_forces = func(afloat, speed) {
   var sway = 0;
   var turn = 0;
   var surge = 0;
   if (afloat) {
      var u = getprop("/velocities/uBody-fps") * .3048;
      sway = getprop("/velocities/vBody-fps") * .3048;
      turn = getprop("/orientation/yaw-rate-degps") * math.pi/180 * 1.4;
      # Estimate displacement drag in addition to YASim's planing drag.
      # Peak resistance ~450 N at 4 m/s; reduce as the hulls rise.
      var q = u/4;
      surge = .60*q*abs(q)/(1+q*q*q*q);
      # Side force of the immersed steering blade, limited at planing speed.
      if (getprop("/gear/gear[11]/wow")) {
         var rud = getprop("/controls/flight/rudder");
         var blade = .028*u*abs(u)*rud/(1+.045*u*u);
         sway += blade/2;
         turn -= blade*2.38/(2*1.4);
      }
   }
   # The simulator parking brake doubles as a temporary mooring at rest.
   # A damped bridle resists drift and rotor drive torque until release.
   if (afloat and speed < 3 and getprop("/controls/gear/brake-parking")) {
      var hdg = getprop("/orientation/heading-deg");
      if (mooring_hdg == nil) mooring_hdg = hdg;
      var error = math.mod(hdg-mooring_hdg+540,360)-180;
      turn += .066*error;
      surge += u;
   } else mooring_hdg = nil;
   setprop("/fdm/yasim/chine-fore", sway+turn);
   setprop("/fdm/yasim/chine-aft", sway-turn);
   setprop("/fdm/yasim/water-drag", surge);
}

# Loaded after gyro.nas in the gyro namespace. Wait for scenery before
# deciding whether to retract the wheels for a water start.
var initial_surface = 1;
setlistener("/sim/signals/reinit", func { initial_surface = 1; mooring_hdg = nil; });
update_prerotator = func {
   var afloat = 0;
   for (var i=3; i<=10; i+=1) {
      if (getprop("/gear/gear[" ~ i ~ "]/wow")) { afloat = 1; break; }
   }
   var speed = getprop("/velocities/groundspeed-kt") or 0;
   if (initial_surface and getprop("/sim/sceneryloaded") and
         (afloat or speed > 5 or getprop("/engines/engine[0]/running"))) {
      if (afloat and speed < 5) {
         setprop("/controls/gear/gear-down", 0);
         setprop("/controls/gear/brake-parking", 1);
      }
      initial_surface = 0;
   }
   # Keep the actuators extended while any runway wheel carries weight.
   if (!getprop("/controls/gear/gear-down") and (getprop("/gear/gear[0]/wow") or
         getprop("/gear/gear[1]/wow") or getprop("/gear/gear[2]/wow")))
      setprop("/controls/gear/gear-down", 1);
   setprop("/gear/amphib-down", getprop("/controls/gear/gear-down"));
   chine_forces(afloat, speed);
   var supported = afloat ? speed < 15 : getprop("/gear/gear[0]/wow") and speed < 5;
   var engaged = getprop("/controls/rotor/prerotator") and supported
      and getprop("/engines/engine[0]/running")
      and getprop("/rotors/main/tilt/pitch-deg") <= 5
      and !getprop("/controls/rotor/brake");
   setprop("/controls/rotor/prerotator-engaged", engaged ? 1 : 0);
}
