 
Cavalon 915iS (autogyro)
For FlightGear   
Release 0.80 (Alpha) 
Upstream tested on FlightGear 2020.3.13; local revision checked on 2020.3.18.
See readme.md for variant selection, fidelity changes and measured simulator performance.

Author: Sergei "Skydive" Solyshko

Based on JT-5B by Edin Hozic AKA mr_no

INTRODUCTION
The Autogyro Cavalon is a German autogyro, designed and produced by AutoGyro GmbH of Hildesheim.
It was introduced at the 2011 Aero show in Friedrichshafen.
The aircraft is supplied as a complete ready-to-fly-aircraft

_____________________________________________________________________________________________________
GENERAL SPECIFICATIONS

Specifications and performance figures below describe the reference landplane.

Seats: ....................................... Two/Side by Side
Empty Weight: ................................ 661 lb (300 kg nominal)
Max Takeoff Weight: .......................... 1235 lbs (560 kg)
Maximum Pilot Weight: ........................ 242 lbs
Useful Load: ................................. 573 lb at nominal empty weight
_____________________________________________________________________________________________________
PERFORMANCE

Never-exceed speed (sea level): ............... 120 mph
Cruise Speed: ................................ 75-110 mph	
Minimum Speed: ............................... 25 mph	
Range (100 mph): ............................. 380 sm +30 minute reserve
Range (87 mph): .............................. 430 sm +30 minute reserve
Range (78 mph): .............................. 470 sm @  (+30 minute reserve)
Maximum Climb Rate (MGTW): ................... 1000 ft/min 
Service Ceiling: ............................. 12,000 feet
Take off Roll (MGTW no wind): ................ 300 feet
Landing Roll (no wind): ...................... 60 feet
Maximum Endurance: ........................... 6 hours + 30 minute reserve
_____________________________________________________________________________________________________
AIRSPEEDS FOR SAFE OPERATION
Climb ........................................ 116 km/h (70mph, 60KIAS) IAS
Best rate of climb ............................ 112 km/h (60 KIAS)
Best range ................................... 110 km/h (70mph, 60KIAS ) IAS
Approach ..................................... 100 km/h (60mph, 50KIAS) IAS
_____________________________________________________________________________________________________
DIMENSIONS

Length ....................................... 4.73 m
Height ....................................... 2.77 m
Width ........................................ 1.77 m
Rotor Diameter (modeled) ..................... 8.4 m (27 feet 7 inches)
Airframe Construction Material ............... Composite / 4130 Chromoly Steel
Hull ......................................... Composite Monocoque
Tail ......................................... Carbon Fiber
Propeller Material ........................... Composite
Power Outlet Voltage ......................... 12 volt
Nav/Strobe/Recognition Lights ................ Yes
High Intensity Landing Light ................. Optional
_____________________________________________________________________________________________________
WEIGHT

Empty weight ................................. 661 lb (nominal)
Max take off weight .......................... 1235 lb
Max pilot weight ............................. 242 lb
Useful load .................................. 573 lb at nominal empty weight
Engine weight ................................ 183.6 lb
Propeller weight ............................. 27.6 lb
Propeller+engine ............................. 211.2 lb
_____________________________________________________________________________________________________
ENGINE

Engine Model: ................................ Rotax 915iS
Weight: ...................................... 82.2 kg (lb 181.2)
Propeller speed reduction gearbox: ........... i = 2,54 (0.39)
Overload clutch: ............................. Yes
Turbocharger: ................................ Yes
Intercooler: ................................. Yes
Exhaust system: .............................. Yes		
Engine suspension frame: ..................... Yes
External alternator: ......................... Yes
Air guide hood: .............................. Yes
Fuel pumps assy: ............................. Yes
Fire Warning System: ......................... Yes
_____________________________________________________________________________________________________
FUEL

Fuel Tank Capacity ........................... 100 L / 26.4 US gal
Fuel Consumption ............................. 3.5-7 gallons/ hour
Fuel Type .................................... Premium Automotive (min. MON 85 RON 95 min. AKI 91, leaded, unleaded, AVGAS 100LL, Ethanol 10)
_____________________________________________________________________________________________________
ENGINE PERFORMANCE		
Horsepower (max 5 min): ...................... 141 hp (104kW)
Horsepower (max continuous): ................. 135 hp (99.0kW)
Torque (5800 1/min): ......................... 121 Nm / 89 ft. lb.
Torque (5500 1/min): ......................... 125 Nm / 92 ft. lb.
Max RPM: ..................................... 5800 1/min.
Engine speed at idle: ........................ 1800 rpm
Displacement: ................................ 1352 cm³ (82.6 cu in)
_____________________________________________________________________________________________________
PRE-ROTATION & ROTORBLADE

Pre-rotation Range ........................... 200-320 RPM
Pre-rotation Engagement ...................... Electronically Initiated, Pneumatically Actuated
Pre-rotation Protection ...................... Yes
Pre-rotation Interruptible ................... Yes
Pre-rotation From Either Seat ................ Yes
Rotor Type ................................... NACA 8H12 extruded aluminum RSII TOPP 8.4 m
_____________________________________________________________________________________________________
PROPELLER

Propeller model .............................. KW-30
Number of blades installed: .................. 3
Blade type: .................................. 038 (“WA”)
Diameter (as installed): ...................... 1720 mm
Min. angle setting: .......................... 5°
Max. angle setting: .......................... 50°
Max. engine power output, Nmax (HP / kW): .... 141 / 104
Max. propeller RPM – nmax: ................... 2300
Temperature Service Rate: .................... -25°C / +45°C
Moment of mass inertia (kg m2): .............. 0.74
Mass of complete propeller (kg): ............. ~ 12 kg (27.6 lb)
Mass of Jihostroj governor (kg): ............. 0,90
Maximum pitch change range: .................. +8° to +40° - measured at 75% radius station
_____________________________________________________________________________________________________
AVIONICS

Standard: .................................... Analog Flight Instruments, Funkwerk ATR833 VHF Comm Radio, TRIG TT22 Transponder w/ ADS-B Out, Card Compass 
Optional: .................................... Garmin Flight Deck Suites (Single G3X 10.6” Touch Display, Dual G3X 7” Touch Displays, G3X 10.6” & G3X 7” Touch Displays) ELT Kannad AF 406 Emergency Location Transmitter


INSTALLATION
From the directory containing Cavalon-915IS, run:
  fgfs --fg-aircraft="$PWD" --aircraft=Cavalon-915IS

SIMULATOR CONTROLS (DEFAULT LANDPLANE)
Tap e for a hot start with avionics, or add --prop:bool:/sim/hot-start=true.
For manual starting, hold s to crank with ignition ON.
Brake set, 2,000 engine RPM, stick forward: hold r to 300 rotor RPM.
Release r, bring the stick aft, press B to release the brake and add full
power smoothly. Ease forward to balance the nosewheel just clear.
Sim lift-off at 560 kg: 67-68 KIAS. Climb: 60-63 KIAS. Approach: 50 KIAS.
Hold Shift+R to brake the rotor when stopped. Press ? for aircraft help.

LINKS
http://en.wikipedia.org/wiki/Autogyro
https://autogyronewyork.com/cavalon
https://github.com/Sky4Viper/Cavalon-915IS
https://auto-gyro.com/wp-content/uploads/2023/03/POH_CV915_1.1_EN.pdf
https://www.rotax-owner.com/pdf/OM_915iA_Series_Ed0_R2.pdf
https://www.rotax-owner.com/pdf/OM_915iAC24Series.pdf
https://www.easa.europa.eu/downloads/7633/en
http://www.woodcomp.cz/wp-content/uploads/2021/03/EASA-TCDS-P.177-issue-02.pdf


VERSION
0.80 Alpha release

