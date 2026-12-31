# AutoGyro Cavalon 915iS Amphib for FlightGear

![Cavalon Amphib afloat in FlightGear](amphib.jpg)

This YASim variant adds twin PuddleJumper 15 ft XD floats, retractable
tricycle gear, a folding water rudder and the 8.8 m rotor option. It keeps
the Rotax 915iS and governed three-blade Woodcomp KW-30 pusher. The model
is experimental. Use these notes for FlightGear only.

## Installation and launch

Install the complete [Cavalon-915IS](../readme.md) directory. Both amphibians
appear as variants of the Cavalon. The original `Cavalon-915IS-Amphib`
launch ID still works. Use `Cavalon-915IS-Amphib-Tuned` in either command
below for the [tuned version](#tuned-amphibian). Remove any older standalone
Amphib from the aircraft search path to avoid a duplicate ID.

From the directory containing `Cavalon-915IS`, try a calm-water start
off Honolulu with the local scenery installed:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Cavalon-915IS-Amphib \
   --lat=21.272 --lon=-157.928 --heading=240 --on-ground --wind=0@0
```

For a runway start:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Cavalon-915IS-Amphib \
   --airport=PHNL --runway=08R --wind=0@0
```

## Simulator controls

Press `?` for scrollable aircraft help or open **Help → Checklists**.
Add `--prop:bool:/sim/hot-start=true` to either command to start automatically.

| Key | Action |
| --- | --- |
| `e` | Tap at rest for a hot start with avionics and fine pitch. |
| `g` / `G` | Retract / extend wheels. Allow three seconds. |
| `w` | Toggle water rudder. Steer with the rudder pedals. |
| `B` | Toggle parking brake. Below 3 kt afloat this simulates a mooring. |
| `s` | Hold to crank with ignition on. |
| `n` | Select fine propeller pitch. |
| `r` | Hold to pre-rotate; either cockpit stick button also works. |
| `Shift+R` | Hold to brake the rotor when stopped. |

The three lights above the right display show actual gear travel:
**LAND** (green) means fully down, **SEA** (blue) fully up and **RUD**
(amber) water rudder deployed. LAND and SEA are both dark in transit.
Check the lights before landing. A stationary water start automatically
selects wheels up and sets the mooring once FlightGear detects water.
Runway starts use wheels down. Wheel loading inhibits retraction.

1. Tap **`e`** and leave the brake or mooring set. For manual starting,
   select both magnetos (`}`), crack the throttle, hold `s` until the
   engine runs, then turn on the avionics and select fine pitch.
2. With the rotor brake released, hold the stick forward and set about
   2,000 engine RPM. Hold lowercase **`r`** until about 300 rotor RPM. Check the
   CLUTCH light. The drive requires rotor head tilt at or below 5° and
   either nosewheel contact below 5 kt or float contact below 15 kt.
3. Check **RUD** is off. Release `r`, bring the stick
   about halfway aft of centre, release the brake or mooring with `B`
   and advance power smoothly. Correct roll early as the floats unload.
   Ease the stick forward as the nose rises. Expect to be clear at about
   **52–54 KIAS** (original) or **36–39 KIAS** (tuned). Accelerate low
   to **60 KIAS** before climbing. Retract the
   wheels after a runway departure.
4. Approach at about 50 KIAS with the water rudder stowed. Select **SEA**
   for water or **LAND** for pavement. Control descent with power and
   round out close to the surface. The model can pitch up sharply if it
   gets slow in the flare. Close the throttle on touchdown, keep the
   floats level and ease the stick forward. Use `w` for slow water taxi.

## Reference and assumptions

- [AutoGyro Cavalon Amphib](https://auto-gyro.com/cavalon-amphib/) and
  [Air Pro Gyro](https://airprogyro.com/en/autogyros/cavalon-xc-amphibie/):
  configuration, performance figures and installation photographs. The
  model uses 365 kg empty, 600 kg maximum and a 100 L tank. This leaves
  about 163 kg for both occupants with full fuel. Check the combined load;
  the payload sliders operate independently.
- [Cavalon 915/916 handbook, version 2.6](https://www.auto-gyro.com/wp-content/uploads/2023/downloads/POH/Cavalon/POH%20Cavalon%20915%20916%20Version%202.6%20English.pdf),
  §1.12, [PuddleJumper](https://www.puddlejumper.com/floats-kits) and the
  [AutoGyro brochure](https://www.auto-gyro.com/wp-content/uploads/2024/03/Web-Cavalon_2024-AutoGyro.pdf):
  float type, rotor and propeller options. The separate amphibious
  supplement (§9-12) was unavailable. Beam, step and strut locations,
  wheel mechanism, water rudder and indicator layout are approximations.
- `amphib-yasim.xml` uses four water contacts per float. The steps stiffen
  with speed. `Nasal/amphib.nas` uses YASim force inputs for displacement
  drag, lateral resistance, steering and the simulated mooring. These
  forces act only with float contact. The mooring resists drift and
  pre-rotator torque; it allows some movement.
- The rotor polar, mass distribution and water forces are estimates.
  FlightGear's water surface can cause a list or brief skips while planing.
  Wheels left down add drag in water. Capsizing, gear damage, beaching
  and rough-water operation are outside the model's scope.

## FlightGear 2020.3.18 checks: original amphibian

Scripted, calm, near sea level at the two locations above. Pre-rotation
from rest to 300 RPM took about 20 seconds at 2,000 engine RPM. Distances
start at brake release. The first measurement requires all wheels or
floats clear and a 2.4 ft (0.73 m) height gain, to exclude brief skips.
The second measures a 15 m gain over the starting altitude.

| Surface | Gross mass | Clear at 0.73 m | Speed there | To 15 m |
| --- | ---: | ---: | ---: | ---: |
| Water | 495 kg | 152 m | 52 KIAS | 342 m |
| Runway | 495 kg | 140 m | 52 KIAS | 328 m |
| Water | 596 kg | 240 m | 53 KIAS | 497 m |
| Runway | 596 kg | 212 m | 54 KIAS | 462 m |

The 495 kg flights also returned to the surface. Touchdown was about
28 KIAS on water and 31 KIAS on the runway. The runway test included
retraction, extension and braking to a stop. Afloat, the aircraft slowed
to taxi speed and drifted with the mooring released.

AutoGyro quotes 110 m for takeoff depending on water conditions and
260 m over a 15 m obstacle. The simulator takes longer to clear 15 m.
Loading, surface and technique affect the comparison. These runs do
not establish performance across the flight envelope.

## Tuned amphibian

`amphib-tuned-yasim.xml` applies the [tuned landplane](../Tuned.md) rotor
polar, lift corrections, head stops, fuselage drag and steering changes to
the 600 kg float model. The 8.8 m rotor uses 30.4 lb per blade for inertia,
scaling the 8.4 m estimate by span. Float contacts, hull drag inputs, gear
travel, engine, fuel and payload stations are unchanged.

The lower CG increases the rotor moment arm. The lateral preset is
`0.032 + 0.00123 × (right − left seat load in lb)` in normalised units,
with 90% of the tuned landplane's torque correction at the same gross
weight. These are provisional estimates of pilot trim. Use `Ctrl+4` and
`Ctrl+6` for additional left and right trim, `Ctrl+5` to clear manual
trims. Keep correcting bank as power changes. The tuned variants silence
the repeating warning beep and retain the visual indications.

Scripted tests used the same locations and clearance criteria as above.
Both loads started at about 300 rotor RPM and dipped to 250–255 RPM before
recovering. The script aimed for 60 KIAS after clearing the surface.

| Surface | Gross mass | Clear at 0.73 m | Speed there | To 15 m |
| --- | ---: | ---: | ---: | ---: |
| Water | 495 kg | 81 m | 36 KIAS | 322 m |
| Runway | 495 kg | 85 m | 38 KIAS | 316 m |
| Water | 596 kg | 132 m | 37 KIAS | 515 m |
| Runway | 596 kg | 128 m | 39 KIAS | 491 m |

All four runs returned upright with scripted pitch, power, roll and pedal
inputs. Both runway tests cycled the gear and slowed below 1 kt. The water
landings reached about 16° nose up at 17–18 KIAS before settling to taxi
speed. Avoid holding the nose high in the flare. The earlier departure
from the surface does not guarantee a shorter distance to 15 m, particularly
at high weight. Rough water, crosswinds and go-arounds remain unverified.

## Credits and files

Based on Sergei “Skydive” Solyshko's Cavalon, derived from Edin Hozic's
JT-5B. See the [GNU GPL v3](LICENSE). The float geometry was built locally
from station data. `Models/amphib.xml` combines `Models/floats.ac` with
the landplane model and drives the animations. To rebuild the supplied
mesh, run `python3 -B dev/cavalon_floats.py` from the parent directory
with the local `dev` mesh tools present. Flying requires no Python build.
