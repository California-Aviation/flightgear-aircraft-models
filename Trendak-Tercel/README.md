# Aviation Artur Trendak Tercel for FlightGear

![The Tercel on runway 30 at Half Moon Bay](thumbnail.jpg)

This YASim package represents the original composite Tercel with metal tail
booms, not the later Tercel Carbon or the 135/140 hp models. No Tercel package
was found in FGAddon or in the public FlightGear add-on searches.

## Start and fly

From the parent directory of `Trendak-Tercel`:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Trendak-Tercel
```

Start on a runway. Set the parking brake (`B`), turn on the red ignition
switch or select both magnetos with `}`, open the throttle slightly, and
hold lowercase **`s`** to crank. With the stick near neutral, hold
**Shift+R** or the red console lever and open the throttle gradually until
the rotor reaches **180–200 RPM**. Release pre-rotation, ease the stick aft,
release the wheel brake and advance the throttle. Monitor rotor speed, hold
the nosewheel just clear and gain speed before climbing. The handbook
targets 57 KIAS for best climb and 49 KIAS on approach.

Lowercase `r` brakes the rotor on the ground below 150 RPM. `d` and `D`
operate the left and right doors. The default loading includes 8 kg of
right-seat ballast for a roughly 80 kg solo pilot. Set crew and fuel for
dual operation in the FlightGear payload dialog.

## Reference and model comparison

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

## FlightGear 2020.3.18 checks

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
