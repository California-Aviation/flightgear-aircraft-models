var js = "fdm/jsbsim/";
var starting = 0;
var switches = func(crank,fuel) {
   for (var i=0; i<2; i+=1) {
      var ctl = "controls/engines/engine["~i~"]/";
      setprop(ctl~"starter",crank);
      setprop(ctl~"cutoff",!fuel);
      setprop(js~"fcs/cutoff-switch"~i,fuel);
   }
};
var start = func {
   if (starting or (getprop(js~"propulsion/engine/set-running") and
                    getprop(js~"propulsion/engine[1]/set-running"))) return;
   setprop("controls/electric/master-switch",1);
   setprop("controls/electric/battery-switch",1);
   setprop("controls/flight/canopy",0);
   starting = 1;
   for (var i=0; i<2; i+=1)
      if (!getprop(js~"propulsion/engine["~i~"]/set-running"))
         setprop("controls/engines/engine["~i~"]/starter",1);
};
var cutoff = func {
   starting = 0;
   switches(0,!getprop(js~"fcs/cutoff-switch0"));
};
var update = func {
   var on = getprop("controls/electric/master-switch");
   setprop("systems/vacuum/suction-inhg",on ? 5 : 0);
   setprop("systems/electrical/outputs/turn-coordinator",on ? 28 : 0);
   if (starting and getprop(js~"propulsion/engine/set-running") and
       getprop(js~"propulsion/engine[1]/set-running")) {
      switches(0,1);
      starting = 0;
   }
   var mach = getprop(js~"velocities/mach");
   var t = getprop(js~"atmosphere/T-R")/1.8;
   var cit = t*(1+.2*mach*mach)-273.15;
   setprop("sim/blackbird/cit-c",cit);
   var flow = 0;
   for (var i=0; i<2; i+=1) {
      var eng = js~"propulsion/engine["~i~"]/";
      flow += getprop(eng~"fuel-flow-rate-pps");
      # The generic turbine adds the full ram temperature rise to EGT.
      # Use a separate indicated temperature at governed rotor speed.
      var n = math.clamp((getprop(eng~"n1")-30)/72,0,1);
      var raw = (getprop("engines/engine["~i~"]/egt-degf")-32)/1.8;
      var egt = raw + n*(790-raw);
      setprop("sim/blackbird/egt-f["~i~"]",32+1.8*egt);
   }
   setprop("sim/blackbird/flow-pph",flow*3600);
};
var timer = maketimer(.1,update);
setlistener("autopilot/switch-altitude",func(node) {
   var hold = node.getBoolValue();
   if (hold) setprop("autopilot/settings/target-altitude-ft",getprop("position/altitude-ft"));
   setprop("autopilot/locks/altitude",hold ? "altitude-hold" : "");
});
setlistener("sim/signals/fdm-initialized",func {
   if (getprop("sim/signals/fdm-initialized")) timer.start();
},1);
