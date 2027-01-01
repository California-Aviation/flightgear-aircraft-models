# Aviation Artur Trendak Tercel for FlightGear

![The Tercel on runway 30 at Half Moon Bay](thumbnail.jpg)

This YASim package represents the original composite Tercel with metal tail
booms, not the later Tercel Carbon or the 135/140 hp models. No Tercel package
was found in FGAddon or in the public FlightGear add-on searches.

The launcher offers the landplane and an experimental [Tercel Amphib](#tercel-amphib)
under the same aircraft name. Click the arrows beside the name to switch.

## Start and fly the landplane

From the parent directory of `Trendak-Tercel`:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Trendak-Tercel
```

Press `?` for scrollable aircraft help or open **Help → Checklists**.

1. Tap **`e`** at rest or add `--prop:bool:/sim/hot-start=true` to the
   launch command. This sets the parking brake, starts the engine and
   turns on the avionics master. Set local pressure in inches of mercury
   with the knob on FlightGear's three-pointer altimeter. The long hand
   turns once per 1,000 ft.
2. Press `h` for the HUD. Rotor and engine RPM appear below the airspeed scale
   on the left. Let the engine settle near 3,200 RPM. With the stick near neutral,
   hold lowercase **`r`** or the red console lever to **180–200 rotor RPM**.
3. Release `r`, ease the stick aft, press `B` to release the wheel brake
   and advance to full power. Balance the nosewheel just clear. Expect
   lift-off near **50 KIAS**. Accelerate before climbing at **57 KIAS**.
4. Approach at **49 KIAS**, controlling descent with power. Round out low,
   reduce to idle and touch down on the main wheels.

For a manual start, leave the brake set, turn on the red ignition switch
or select both magnetos with `}`, crack the throttle and hold `s` to crank.
Increase power gradually for pre-rotation.

`Shift+R` brakes the rotor on the ground below 150 RPM. `d` and `D`
operate the left and right doors. The default cockpit view is from the
right seat. Cycle views with `v` for the left seat. The default load is
an 80 kg pilot on the right and 11 kg of ballast on the left (AFM p. 6-2).
For dual operation, replace the ballast with the passenger's weight and
check fuel in the FlightGear payload dialog.

With the right-seat solo load, the model tends to roll right as the wheels
unload. Use `Ctrl+4` for left trim and `Ctrl+6` for right trim. `Ctrl+5`
clears all trims. Recheck trim after changing the load or power.

## Tercel Amphib

![Tercel Amphib afloat off Honolulu in FlightGear](amphib.jpg)

This experimental FlightGear conversion uses the Tercel's twin booms,
8.6 m rotor, 122 hp engine and fixed-pitch pusher. It adapts the simulated
Cavalon Amphib's 15 ft stepped floats to the Tercel's belly, gear mounts
and tail booms. The installation, mass and water forces are estimates.
The landplane AFM provides no performance targets for this conversion.

Install the complete `Trendak-Tercel` folder. It contains all the float
assets. From its parent directory, start on calm water off Honolulu with
local scenery installed:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Trendak-Tercel-Amphib \
   --lat=21.272 --lon=-157.928 --heading=240 --on-ground --wind=0@0
```

For pavement, replace the second line with `--airport=PHNL --runway=08R --wind=0@0`.
Use `?` for help and **Help → Checklists** for the amphibian checklists.

1. Check payload and fuel. The estimated 63 kg net float installation
   brings empty mass to **389 kg**. Retaining the landplane's **560 kg**
   limit leaves **171 kg** for crew, ballast and fuel. Default solo mass
   is about 522 kg. With an 80 kg pilot and 70 kg passenger, replace the
   left ballast with the passenger and allow at most 21 kg of fuel.
   FlightGear permits overloads.
2. The default 80 kg right-seat pilot and 11 kg left ballast start with
   28% left trim. This is a fixed manual setting. **With a passenger,
   press `Ctrl+5` to clear the solo setting.** The 80/70 kg tests used
   14% left trim after clearing (14 taps of `Ctrl+4` on Linux). Adjust
   with `Ctrl+4` / `Ctrl+6` as load and power change. Keep correcting bank
   as the floats unload.
3. Tap `e`, leave the parking brake or mooring set and press `h` for RPM.
   Check **SEA** (blue, `g`, wheels up) on water or **LAND** (green, `G`,
   wheels down) on pavement. Wheels retract automatically on a stationary
   water start. Loaded wheels inhibit retraction. Both lights are dark
   during the three seconds of travel. Stow the water rudder (**RUD** off).
4. Near 3,200 engine RPM, stick near neutral, hold lowercase `r` to
   **180–200 rotor RPM**. Release `r`, ease the stick well aft, press
   `B` to release and apply full power smoothly. Ease forward as the nose
   rises. Expect to clear the surface near **48–53 KIAS**. Accelerate low
   before climbing at **57 KIAS**. Retract the wheels after a runway departure.
5. Check **SEA** or **LAND** and **RUD** off before landing. Start with
   the landplane's **49 KIAS** approach target. Use power to control sink.
   Round out low, keep the floats level and close the throttle. Use `w`
   to lower the water rudder for slow taxi (amber **RUD**), then steer
   with the pedals. Press `B` below 3 kt to moor. At rest, hold `Shift+R`
   below 150 rotor RPM to brake the rotor.

Each float has four water contacts. Their stiffness increases toward planing
speed. `Nasal/amphib.nas` adds resistance to forward motion, drift and yaw,
water rudder steering and a temporary mooring. Some drift and list are
possible even in calm water. Rough water, beaching, gear damage and capsizing
are outside the model's scope. With the local development tools and both
aircraft sources, `python3 -B dev/tercel_floats.py` rebuilds the supplied
float mesh and amphibian YASim file. Flying requires no rebuild.

### Amphibian checks in FlightGear 2020.3.18

Calm water off Honolulu and PHNL runway 08R, using scripted stick, pedal
and throttle inputs. Pre-rotation to 197 RPM took about 19 seconds.
Rotor speed dipped to 178–180 RPM before recovering. Distances start
at brake or mooring release. Clearance requires all wheels or floats off
the surface and a height gain of at least 0.73 m. The model can settle
back toward the surface as it accelerates.

| Surface | Gross mass | To clearance | Speed there | To 15 m | Touchdown |
| --- | ---: | ---: | ---: | ---: | ---: |
| Water | 522 kg | 260 m | 50 KIAS | 609 m | 27 KIAS |
| Runway | 522 kg | 236 m | 53 KIAS | 553 m | 34 KIAS |
| Water | 560 kg | 316 m | 48 KIAS | 793 m | 29 KIAS |
| Runway | 560 kg | 273 m | 52 KIAS | 707 m | 38 KIAS |

These four runs returned upright. Both runway flights cycled the gear
and slowed below 1 kt. Water landings slowed to below 3 kt. The first
solo water approach was fast (55 KIAS at 5 m). In a separate dual runway
departure with zero trim, right bank reached 12° despite stick corrections.
Another solo runway test was stopped after delayed, near-full stick inputs
caused large pitch and roll oscillations. Repeating with more frequent
control updates gave the solo runway result above. Use small, timely
inputs. Crosswinds and go-arounds remain untested.

## Landplane reference and model comparison

The main reference is [TERCEL-AFM-001-EN, edition 1 (21 August 2014)](https://trendak.eu/wp-content/uploads/2024/08/TERCEL-AFM-001-EN.pdf),
especially §§1.3, 2.4–2.5, 4.9, 5.1–5.7, 6.2–6.3 and 7.3–7.5. The visual
model was made from its three-view and panel photographs, cross-checked
against [Trendak’s dimensioned drawing](https://trendak.eu/wp-content/uploads/2024/04/tercel-dimensions-jpg-1024x725.jpeg)
and the [manufacturer’s photo gallery](https://trendak.eu/en/tercel).

| Item | Reference | FlightGear model |
| --- | --- | --- |
| Airframe length, width and height | 5.04 × 2.35 × 2.87 m | 5.04 × 2.35 × about 2.88 m; roughly 2.20 m wheel track |
| Wheel diameter | 0.35 m in the [Tercel POH](https://trendak.eu/wp-content/uploads/2024/08/Pilot-Operating-Handbook-POH2.pdf) and consistent with the three-view; 0.45 m in the AFM text | 0.35 m, with the same ground contact and track |
| Rotor | Two blades, 8.60 m diameter, 0.22 m chord, 40 kg assembled | Same dimensions and assembly mass; blade inertia and aerodynamic polar estimated |
| Engine and propeller | CA 912 ULT, 122 hp at 5,800 RPM; 2.43:1 reduction; three-blade 1.727 m DUC pusher | Generic turbo-piston model and fixed in-flight pitch; same nominal power, reduction and diameter |
| Empty and takeoff mass | 326 kg nominal; 560 kg maximum | Same, with two adjustable seat loads; internal mass stations estimated |
| Fuel | 120 L total, 118 L usable in two tanks | 118 L usable in one combined simulator tank; unusable fuel included in empty mass |

The exterior reproduces the deep windshield, side-by-side doors, narrow
mast, exposed tricycle wheels and two rudders below the high horizontal
tail. The working cockpit provides airspeed, altitude, vertical speed,
engine RPM, rotor RPM and fuel. The separate rotor drive approximates the
mechanical clutch; the full Bendix sequence, engine monitor, radio and
electrical system are not simulated. Engine audio uses FlightGear’s
bundled C172P samples as a substitute. The visual assets rebuild with
`python3 dev/tercel_mesh.py` from the parent directory.

## Landplane checks in FlightGear 2020.3.18

The engine starter, pre-rotator, rotor brake and left door were exercised
with the actual keyboard bindings. The tuned model was flown with scripted
controls on the paved runway at Half Moon Bay, at about 560 kg with calm
wind. The observed takeoff and climb are repeatable checks, not a full
performance map.

| Check | 2014 AFM | FlightGear |
| --- | --- | --- |
| Pre-rotation | Release at 180–200 RPM | 195–199 RPM before rolling |
| Ground roll and lift-off | About 200 m in §5.3; 46–49 KIAS in the takeoff procedure (§4.9) | About 263 m at 50 KIAS |
| Takeoff-power climb | About 600 ft/min at 57 KIAS | About 520 ft/min at 58–59 KIAS |
| Rotor speed at maximum weight | 360–390 RPM in normal flight | About 360–363 RPM near the end of the climb |

The AFM's performance section separately gives 36 KIAS for lift-off. The
table uses the normal-procedure figure as the target. The simulated ground
roll is still about 60 m long and the climb is about 80 ft/min low. Landing
distance, cruise performance and handling across the envelope are unverified.
