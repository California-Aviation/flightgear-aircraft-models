
var def_look_angle= 0;


var init = func {
	
	def_look_angle=getprop("sim/current-view/pitch-offset-deg");
}

# Setup listener call to start update loop once the fdm is initialized
setlistener("sim/signals/fdm-initialized", init);

var reinit = func {

	print("ReInit Nasal Heli Ground ...done");
	
}
setlistener("/sim/signals/reinit", reinit);


#view 
var	look_up = func{
	
	if (getprop("sim/current-view/internal"))
	{
		var angle= getprop("sim/current-view/goal-pitch-offset-deg");
		if (angle==def_look_angle+24) {
			angle=angle-24;
			setprop("sim/current-view/goal-pitch-offset-deg", angle);
		} 
		else {
			angle=def_look_angle+24;
			setprop("sim/current-view/goal-pitch-offset-deg", angle);
		}
	}	
}


var	look_down = func{
	
	if (getprop("sim/current-view/internal"))
	{
		var angle= getprop("sim/current-view/goal-pitch-offset-deg");
		if (angle==def_look_angle-24) {
			angle=angle+24;
			setprop("sim/current-view/goal-pitch-offset-deg", angle);
			
		} 
		else {
			angle=def_look_angle-24;
			setprop("sim/current-view/goal-pitch-offset-deg", angle);
		}
	}	
	
}

# vne 120 mph
# 120 mph = 104.277 kts
# max rotor = 600 rpm
# engine max 104 kw 141hp 5800 1/min
# engine displacement 1352 cm2 (82.6 cu in)
# fuel tank 25.9 gal#
# cruse 65-95 kts
# Max Rate Of Climb: 3 m/s (590 fpm)
# Service Ceiling (estimated): 4000 m (13000 ft)
# Minimum Speed: (25 mph) 21.7 kts

