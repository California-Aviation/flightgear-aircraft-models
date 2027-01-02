# Simplified two-engine start. The fuel system retains authority over feed
# and starvation. YASim reports idle shaft speeds even with no fuel.
var elapsed = -1;
var last = 0;
var spool = [0,0];
var feed = ["controls/fuel/LP-port","controls/fuel/LP-stbd"];

var start = func {
   if (elapsed < 0) elapsed = 0;
};

var stop = func {
   elapsed = -1;
   forindex (var i; feed) {
      setprop(feed[i],0);
      setprop("controls/engines/engine["~i~"]/throttle",0);
   }
};

var update = func {
   var now = getprop("sim/time/elapsed-sec");
   var dt = math.clamp(now-last,0,.5);
   last = now;
   if (elapsed >= 0) elapsed += dt;
   forindex (var i; feed) {
      var eng = "engines/engine["~i~"]/";
      var ctl = "controls/"~eng;
      var age = elapsed-3*i;
      if (age >= 2 and age-dt < 2) setprop(feed[i],1);
      var starter = age >= 0 and age < 6;
      var lit = age >= 2 and getprop(feed[i]) == 1 and !getprop(eng~"out-of-fuel")
                and getprop(eng~"serviceable") != 0;
      var ready = lit and age >= 6;
      var target = lit ? 1 : (starter ? .32 : 0);
      spool[i] += math.clamp(target-spool[i],-dt/6,dt/6);
      setprop(ctl~"starter",starter);
      setprop(ctl~"cutoff",!lit);
      # Keep some idle thrust and fuel flow with the levers closed.
      var throttle = math.max(.045,getprop(ctl~"throttle") or 0);
      setprop(ctl~"spey-throttle",ready ? throttle : 0);
      setprop(eng~"spey-running",ready);
      foreach (var shaft; ["n1","n2"])
         setprop(eng~"spey-"~shaft,spool[i]*(getprop(eng~shaft) or 0));
      # Approximate the oil flag and idle temperature. YASim's EGT
      # approaches ambient at idle and is already in Fahrenheit.
      setprop(eng~"oilp-norm",spool[i]);
      var egt = getprop(eng~"egt-degf") or 60;
      setprop(eng~"spey-egt-degf",lit ? math.max(egt,60+512*spool[i]) : egt);
   }
   var volts = getprop("systems/electrical/outputs/flight-instruments") or 0;
   setprop("systems/vacuum/suction-inhg",volts > 90 ? 5 : 0);
};

var clock = maketimer(.05,update);
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   last = getprop("sim/time/elapsed-sec");
   forindex (var i; feed) {
      var eng = "engines/engine["~i~"]/";
      if (getprop(eng~"serviceable") == nil) setprop(eng~"serviceable",1);
      setprop("instrumentation/master-reference-gyro["~i~"]/fast-erect",1);
   }
   if (getprop("sim/presets/onground")) {
      spool = [0,0];
      stop();
   }
   else {
      setprop("controls/gear/brake-parking",0);
      elapsed = 15;
      spool = [1,1];
   }
   clock.start();
},1);
