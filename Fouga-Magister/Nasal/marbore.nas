# Marbore II. The YASim jet supplies thrust; the cockpit has a single
# shaft percentage tachometer and jet pipe temperature for each engine.
var elapsed = -1;
var last = 0;
var speed = [0,0];
var start = func {
   if (elapsed >= 0) return;
   setprop("controls/electric/battery-switch",1);
   setprop("controls/electric/avionics-switch",1);
   for (var i=0; i<3; i+=1)
      setprop("consumables/fuel/tank["~i~"]/selected",1);
   for (var i=0; i<2; i+=1) {
      setprop("controls/electric/engine["~i~"]/generator",1);
      setprop("controls/engines/engine["~i~"]/throttle",0);
   }
   elapsed = 0;
   setprop("sim/model/autostart",1);
   setprop("sim/autostart/started",1);
};
var autostart = func {
   if (elapsed < 0) return start();
   elapsed = -1;
   setprop("sim/model/autostart",0);
   setprop("sim/autostart/started",0);
};
var update = func {
   var now = getprop("sim/time/elapsed-sec");
   var dt = math.clamp(now-last,0,0.5);
   last = now;
   if (elapsed >= 0) elapsed += dt;
   var powered = getprop("controls/electric/battery-switch");
   for (var i=0; i<2; i+=1) {
      var ctl = "controls/engines/engine["~i~"]/";
      var eng = "engines/engine["~i~"]/";
      var age = elapsed-8*i;
      var ready = age >= 0 and getprop(eng~"serviceable") and !getprop(eng~"out-of-fuel");
      var lit = ready and age >= 2;
      var running = lit and age >= 7;
      var lever = running ? math.clamp(getprop(ctl~"throttle"),0,1) : 0;
      setprop(ctl~"starter",ready and !running);
      setprop(ctl~"cutoff",!lit);
      setprop(ctl~"condition",lit);
      setprop(eng~"running",running);
      # At sea level idle thrust is about 17 daN out of 392 daN.
      setprop(ctl~"throttle-lever",lit ? .043+.957*lever : 0);
      var demand = ready ? math.clamp(age/7,0,1)*6750+15850*math.sqrt(lever) : 0;
      speed[i] += (demand-speed[i])*dt/(dt+1.1);
      var temp = getprop("environment/temperature-degc");
      if (lit) temp = 360+290*math.clamp((speed[i]-6750)/15850,0,1);
      setprop(eng~"rpm",speed[i]);
      setprop(eng~"shaft-pct",speed[i]/226);
      setprop(eng~"egt-degc",temp);
      setprop(eng~"jet-pipe-degf",temp*1.8+32);
      if (running and getprop("controls/electric/engine["~i~"]/generator")) powered = 1;
   }
   setprop("systems/vacuum/suction-inhg",powered ? 5 : 0);
};
var clock = maketimer(.05,update);
setlistener("sim/signals/fdm-initialized",func {
   if (!getprop("sim/signals/fdm-initialized")) return;
   for (var i=0; i<2; i+=1)
      props.globals.initNode("engines/engine["~i~"]/serviceable",1,"BOOL");
   clock.start();
},1);
