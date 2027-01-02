# Single-shaft cockpit instruments. YASim handles thrust and fuel flow.
var count = getprop("sim/jet/count");
var idle = getprop("sim/jet/idle-rpm");
var rated = getprop("sim/jet/max-rpm");
var hot = getprop("sim/jet/max-jpt-c");
var speed = [0,0];
var oil = nil;
var elapsed = -1;
var last = 0;

var switchPower = func(on) {
   setprop("sim/autostart/started",on);
   setprop("sim/model/autostart",on);
   setprop("controls/electric/battery-switch",on);
   setprop("controls/electric/avionics-switch",on);
   setprop("controls/lighting/instruments-norm",on ? .55 : 0);
   foreach (var lamp; ["instrument-lights","nav-lights","beacon","strobe"])
      setprop("controls/lighting/"~lamp,on);
   for (var i=0; i<count; i+=1) {
      setprop("controls/electric/engine["~i~"]/generator",on);
      setprop("controls/engines/engine["~i~"]/fuel-pump",on);
      setprop("consumables/fuel/tank["~i~"]/selected",on);
      setprop("controls/engines/engine["~i~"]/throttle",0);
   }
};
var start = func {
   if (elapsed >= 0) return;
   elapsed = 0;
   switchPower(1);
};
var autostop = func {
   elapsed = -1;
   switchPower(0);
};
var autostart = func {
   if (elapsed < 0) start();
   else autostop();
};

var update = func {
   var now = getprop("sim/time/elapsed-sec");
   var dt = math.clamp(now-last,0,.5);
   last = now;
   if (elapsed >= 0) elapsed += dt;
   var powered = 0;
   for (var i=0; i<count; i+=1) {
      var ctl = "controls/engines/engine["~i~"]/";
      var eng = "engines/engine["~i~"]/";
      var age = elapsed-9*i;
      var turning = age >= 0 and getprop(eng~"serviceable") and !getprop(eng~"out-of-fuel");
      var lit = turning and age >= 2;
      var running = lit and age >= 7;
      var lever = running ? math.clamp(getprop(ctl~"throttle"),0,1) : 0;
      setprop(ctl~"starter",turning and !running);
      setprop(ctl~"cutoff",!lit);
      setprop(ctl~"condition",lit);
      setprop(ctl~"flag",lit);
      # YASim writes running=true for jets even with the fuel shut off.
      setprop(eng~"jet-running",running);
      setprop(ctl~"throttle-lever",lit ? .025+.975*lever : 0);
      # Approximate shaft speed from commanded thrust, with spool lag.
      var demand = turning ? idle*math.min(1,age/7)+(rated-idle)*math.sqrt(lever) : 0;
      speed[i] += (demand-speed[i])*dt/(dt+1.1);
      var fraction = math.clamp((speed[i]-idle)/(rated-idle),0,1);
      var temp = lit ? 340+(hot-340)*fraction*fraction : getprop("environment/temperature-degc");
      setprop(eng~"rpm",speed[i]);
      setprop(eng~"jet-pipe-degf",32+1.8*temp);
      # First-order oil temperature estimate for the cockpit gauge.
      var ambient = getprop("environment/temperature-degc");
      if (oil == nil) oil = ambient;
      oil += ((lit ? 60+30*fraction : ambient)-oil)*dt/(dt+100);
      setprop(eng~"oil-temperature-degf",32+1.8*oil);
      if (running and getprop("controls/electric/engine["~i~"]/generator")) powered = 1;
   }
   setprop("systems/vacuum/suction-inhg",powered ? 5 : 0);
   setprop("systems/electrical/outputs/turn-coordinator",powered ? 28 : 0);
};
var clock = maketimer(.05,update);
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   for (var i=0; i<count; i+=1)
      props.globals.initNode("engines/engine["~i~"]/serviceable",1,"BOOL");
   if (!getprop("sim/presets/onground")) {
      start();
      elapsed = 20;
      setprop("controls/gear/brake-parking",0);
      for (var i=0; i<count; i+=1) setprop("controls/engines/engine["~i~"]/throttle",.5);
   }
   clock.start();
},1);
