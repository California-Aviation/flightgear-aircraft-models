# Cavalon 915iS Tuned

Select **Cavalon 915iS Tuned** under the Cavalon variants, or run this
from the directory containing `Cavalon-915IS`:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Cavalon-915IS-Tuned --prop:bool:/sim/hot-start=true
```

This experimental FlightGear landplane shares the cockpit, HUD, systems
and artwork of `Cavalon-915IS`. Select the original by omitting `-Tuned`.
The figures below describe this simulation only.

## Flying the model

Press `?` for aircraft help, `h` for the HUD with rotor and engine RPM. The two
checklists are under **Help → Checklists**. If starting cold, tap `e` to
start the engine and avionics. Wait for about 2,000 engine RPM.

With the parking brake set, push the stick fully forward and hold `r`.
The pre-rotator requires the nosewheel on the ground, speed below 5 kt,
head pitch at most 5° and the rotor brake released. At 300 rotor RPM,
release `r` and bring the stick aft over about one second. Press `B` to
release the brake and advance smoothly to full power. As you roll, ease
to halfway between centre and full aft. Keep the rotor level laterally
and use small pedal inputs. Ease forward as the nose rises, holding the
nosewheel just clear. Accelerate low after liftoff, then climb at 60 KIAS.
Expect lift-off around 33 KIAS solo and 45 KIAS fully loaded. Holding
full aft for the entire roll can raise the nose sharply. If rotor RPM
keeps falling instead of recovering as speed builds, abort the run.

The right seat starts at 175 lb and the left seat is empty. Set both
weights in the payload dialog. The model presets roll trim from the seat
loads and adds right trim as engine torque falls. The correction comes
off again as power returns. Check bank and correct drift throughout the
flare. If you used extra right trim in the previous version, start with
it cleared. `Ctrl+4` and `Ctrl+6` add left and right trim; `Ctrl+5` clears
manual trim on all three axes. The automatic correction remains active.

Approach at 50 KIAS, using power to control sink. Round out near 15 ft
and flare close to the runway. Touch down on the mains with the throttle
closed. Keep the nosewheel just clear as speed falls and centre the pedals
before lowering it. Use the brakes gently. When stopped, press `B` to
park and hold `Shift+R` to brake the rotor.

## Model and references

The [915iS handbook, revision 1.1](https://auto-gyro.com/wp-content/uploads/2023/03/POH_CV915_1.1_EN.pdf),
sections 2, 4, 5 and 6, gives limits, procedures and performance for the
560 kg aircraft. This model retains the governed Woodcomp KW-30 and the
original mass distribution. The [German type certificate 910-119](https://dulv.de/kennblatt/Tragschrauber/910-119.pdf)
gives the 8.4 m rotor, 198.5 mm chord and head travel (4° forward, 20° aft,
9° left, 7° right). The fixed 2.5° incidence comes from the earlier
[DLR Cavalon measurements](https://elib.dlr.de/98019/1/ERF_2015_Duda_final.pdf).

The 29 lb per blade is an inertia estimate (about 154 kg·m² for the pair
in YASim). Blade droop, airfoil drag, rotor correction, translational lift
and axial drag are simulation parameters fitted to departure and climb.
The translational lift setting reduces static rotor force to about 59%
of the value with that correction disabled, rising to about 98% at
22 m/s in the rotor plane. This reduces premature nose lift as the stick
comes aft. Static tire friction resists yaw with the brake set.
Pedals give about ±7° nosewheel steering; the rudder retains full travel.

The takeoff preset adds 0.052 plus 0.00163 per pound of right minus left
seat load to YASim's normalised lateral input. With the asymmetric stops this
puts the head 1.42° left with equal crew weights and 3.70° left at the
default solo load. The last part of stick travel gives extra deflection
so both head stops remain accessible. The model uses the handbook's
610 RPM rotor limit, below the 620 RPM on the type certificate.

The tuned variant approximates the pilot's change of roll trim with
power. This is a simulator aid. It uses no bank or heading feedback.
Below 125 lb·ft of engine torque, the model subtracts a correction of
`1.72 × (125 − torque) / gross weight` from the preset, with weight in lb
and a maximum correction of 0.23. This gives about 19% of right stick
travel solo and 15% loaded at 20 lb·ft in the flare. The correction is
zero at takeoff torque. The real aircraft has pilot-operated pneumatic
trim. Automatic application here is provisional. YASim applies engine
reaction torque; a first-order estimate of the opposing change in rotor
tilt is `Δθ ≈ ΔQ / (W h)` in radians, where `W` is weight and `h` is the
vertical distance from CG to hub. For a 105 lb·ft change and a roughly
1.5 m arm, this gives about 1.3° solo and 1.0° loaded. The simulation
applies 1.52° and 1.17° respectively. This estimate ignores rotor dynamics
and slipstream effects. The [tuned amphibian](Amphib/readme.md#tuned-amphibian)
uses smaller corrections because the floats lower the CG.

## Flight checks

FlightGear 2020.3.18, PHNL runway 08R, calm, paved, 300 RPM pre-rotation.
The loaded test used 220 lb in each seat and 133 lb of fuel (560 kg gross
to the nearest kilogram). The solo test used the startup load, about 430 kg.
An external script moved the controls, including pitch, bank and directional
corrections. It is not part of the aircraft. Distances start at brake
release; lift-off means the wheels remained clear. The 15 m measurement
uses gear height above the runway. The handbook figures are for short grass
at sea level under standard conditions.

| 560 kg, Woodcomp | Handbook | Tuned, scripted |
|---|---:|---:|
| Lift-off | about 45 KIAS | 44–45 KIAS |
| Ground roll | 90–100 m | 109–115 m |
| From brake release to 15 m | 260 m | 298–341 m |
| Climb at 60 KIAS | 5.0 m/s | 5.1 m/s at 59.4 KIAS |

The shorter obstacle distance used an initial 50 KIAS climb target,
then 60 KIAS above 15 m. Accelerating straight to 60 KIAS took more
distance. The climb figure averages six seconds after acceleration.
The original model needed about 68 KIAS and 253 m for sustained
lift-off in an earlier controlled 560 kg run. The scripts differed
in how they eased the stick forward. A full-power acceleration test
reached 75 KIAS while still climbing at 0.5 m/s. Maximum level speed
and cruise power settings remain unverified.

With either load the heading changed by less than 0.1° during
pre-rotation in calm air. Rotor speed still fell to about 255–260 RPM
before recovering near 25 KIAS. At 560 kg it reached about 285 RPM at
lift-off and 400 RPM in the climb. The dip is a modelling limitation.

The default solo aircraft lifted off at about 33 KIAS after 39–41 m.
It climbed at 9.4 m/s at 60 KIAS. There is no matching solo handbook
figure here. Peak bank in the runway-tracking climb tests was 5.5° solo
and 3.7° loaded. With the lateral stick and pedals neutral, the solo
aircraft reached 7.5° bank in the first five seconds after lift-off
and 31° left bank after 22 seconds. Keep flying the lateral controls
through the climb. Small trim changes affect the direction of drift.

### Roll during the flare

With the earlier fixed preset, centring the lateral stick at 36 KIAS
in a solo flare led to 55° of left bank at first wheel contact and a
rollover. In the repeat with torque compensation, the script centred
the lateral stick below 36 KIAS until touchdown. It still controlled
pitch, power and pedals. With power reduced progressively, bank stayed
within 2° solo and 1° loaded from 36 KIAS to touchdown.

Both loads crossed 5 m at about 48 KIAS, touched down on the mains
and stopped upright. Roll from first contact to below 1 kt was 22 m
solo and 31 m loaded. The loaded approach from 15 m to a stop took
about 353 m against 150 m in the handbook, which gives 0–20 m landing
roll. The script flew a shallow approach and floated.

Both loads also stopped upright when the script closed the throttle
abruptly at 36 KIAS. Centring the lateral stick earlier, at 5 m above
the runway, allowed up to 4.5° of bank and 13° of heading drift before
touchdown. In separate go-arounds from 40 KIAS the correction returned
to zero as torque recovered. The script kept flying the controls.

Pitch response in the flare remains sensitive. Earlier runs with large,
delayed pitch corrections exceeded 30° nose-up and were stopped.
Crosswind, grass, high-altitude and minimum-distance operations remain
unverified.
