# Lockheed SR-71A and SR-71B

From the collection root, use either the runway or the airborne start:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Blackbird-A --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Blackbird-A --state=cruise
```

Substitute `Blackbird-B` for the trainer. Use the A for Mach 3 performance
work. The cruise state starts both engines at 98.2% lever with gear up and
altitude hold engaged at 80,000 ft. **Ctrl+A** releases the hold or captures
the current altitude. The pilot controls heading and speed. Check hardware
throttle position if power changes as soon as you move a lever.

## Flying the model

* **Start:** throttles idle, **s** once. Both starters engage, the canopy
  closes and the instruments power up. Allow 35 s for 30% N1 and about
  380°C indicated EGT. **{** toggles fuel cutoff. The 80% lever position
  gives military power; the last 20% modulates afterburner.
* **Takeoff:** select full power. Expect 102% N1, estimated 790°C EGT and
  about 67,000 lbf total static thrust. Release the brake with **B**.
  At the default 125,000 lb begin pulling at 160 kt, aiming for +10°.
  Both models lifted off near 200 kt. Retract gear with **g**. Ease back
  to military power passing 250 kt.
* **Transonic acceleration:** follow the [NASA climb profile](https://ntrs.nasa.gov/api/citations/19970019923/downloads/19970019923.pdf).
  Climb at Mach 0.90 to 33,000 ft, use full reheat for acceleration,
  descend at 3,000 ft/min and level at 30,000 ft. At Mach 1.25 start the
  450 KEAS climb. Ease pitch from about +3° toward +1° as excess thrust
  falls. Above Mach 2.6 let EAS decrease toward 390 kt, then about 350 kt
  at 80,000 ft. Allow the aircraft to accelerate before asking for more
  altitude. Watch the lower right readout for Mach, KEAS, inlet temperature
  and total fuel flow. Observe 500 KEAS, Mach 3.2 and 427°C CIT as limits
  in this simulation.
* **Descent:** bring the levers back to 80% to leave reheat. Manage pitch
  for roughly 365 KEAS as you descend. Decelerate below 210 kt for **G**
  and arm the chute with **Ctrl+B**. At 86,000 lb try 185 kt, 49% lever,
  74% N1 and +4° pitch. Aim for 165 kt on the mains, throttles idle.
  The chute releases below 60 kt; **j** reloads it. These speeds depend
  on weight. Touchdown, stopping distance and chute deployment remain
  unverified.

## Why this version

This is a local adaptation of Gérard Robin's FGAddon `SR71-BlackBird`
(20151006), with the original IDs, credits and [licence](COPYING).
Its JSBSim model exposes the aerodynamic coefficients, propulsion maps
and control laws separately. The other catalogue aircraft, `Lockheed-SR71`
(20260328), uses YASim with a 1,958 KTAS design point at 85,000 ft.
Its own comments describe estimated fuel scaling: dry/augmented TSFC
0.14/0.30 and exhaust speed 4,500 kt. Its radar script also raised an
error in `radardist.nas:180` during the comparison. That package was
left unchanged.

The retained exterior has the chines, twin nacelles, canted fins and
distinct trainer cockpit. The common mesh measures 32.62 × 15.96 m;
the [NASA dimensions](https://www.nasa.gov/wp-content/uploads/2021/09/495839main_fs-030_sr-71.pdf)
are about 32.74 × 16.94 m. The visual span is about 6% short. Scaling
the whole assembly would also displace the nacelles and gear. The FDM
uses 55.7 ft span and 1,795 ft² area. The original analogue panels remain,
with electric gyro drive and four supplementary readouts. Several gauges
and the rear mission station are incomplete.

## What happens above Mach 1

**Use equivalent speed for the climb.** Dynamic pressure is
`q = ½ ρ₀ VEAS²`. Calibrated airspeed comes from pitot impact pressure;
compressibility and the shock ahead of the pitot matter here. At Mach
2.6 and 60,000 ft the model reads 459 KEAS but roughly 554 KCAS.
The original speed protection reduced throttle and control effectiveness,
removed lift and imposed a nose-down moment above thresholds in **KCAS**.
It intervened during a normal climb. Those artificial effects have been
removed from [the airframe](sr71-jsbsim.xml) and [engine controls](Systems/propulsion.xml).
There is no structural overspeed protection.

**Thrust is the installed net force.** [NASA's propulsion account](https://ntrs.nasa.gov/api/citations/20090007797/downloads/20090007797.pdf)
attributes about 54% at Mach 3 to the inlet, 17% to the turbojet and
29% to the ejector. Adding separate inlet thrust to the current maps
would count it twice. The [J58 model](Engines/J58_engine.xml) uses a
24,000/34,000 lbf dry/augmented rating per engine and empirical maps
in Mach and density altitude. The inherited high-speed map extrapolates
Olympus data. The controls now blend maps continuously from Mach 1.00
to 1.35. Each engine admits reheat progressively between 90 and 100% N1.
The dry map has an estimated extension beyond Mach 1.4 or 50,000 ft.
Above Mach 2.8 the augmented map holds its 50,000 ft values at lower
altitudes to avoid a spurious collapse outside the operating envelope.

**Temperature and fuel:** the [instrument script](Systems/blackbird.nas)
uses ideal stagnation temperature `T₀ = T(1 + 0.2 M²)` in kelvin for
CIT. Indicated EGT blends the generic turbine output toward 790°C at
governed speed. These estimates do not limit thrust. Fuel flow sums the
two actual model flows. FlightGear 2020.3 uses a scalar augmented TSFC,
here 2.2 lb/(lbf·h). It fits one cruise region and misses the observed
trend with Mach. Spike travel, inlet unstarts, bleed scheduling, thermal
soak, fuel transfer for CG control and detailed JP-7 ignition are outside
this model. For further refinement the most useful data would be matched
thrust, drag and fuel flow versus Mach, altitude and weight, especially
at partial reheat.

## Test results

FlightGear 2020.3.18, calm air, scripted controls on PHNL 08R. Both
variants started cold, spun up all three gyros and flew. The A reached
270 KCAS at 466 ft with gear up. The B reached 218 KCAS at 65 ft with
gear retracting. Checked all four checklist pages on both at 800×600.
Sound, refuelling and most avionics were excluded.

With the **cruise** state and no pilot input the A stayed between
79,955 and 80,034 ft over 82 s. It finished at Mach 3.192, 351 KEAS,
442 KCAS, +0.8° pitch and 398°C CIT. Thrust was 16,614 lbf against
16,673 lbf drag, total flow 36,554 lb/h, weight 124,329 lb. With altitude
hold off in an earlier trial it lost about 2,600 ft in 81 s. The B's
extra drag coefficient of 0.0043 costs about 3,200 lbf here. It slowed
to Mach 3.129 in 82 s; **Ctrl+A** disconnected and recaptured altitude.
The initial JSBSim trim and state save can report failures. Avoid
overriding the cruise speed with `--mach` on this FlightGear version.

Separate JSBSim 1.3.3 tests, standard atmosphere:

* At Mach 2.6, 60,000 ft, 100,000 lb, zero initial angle of attack and
  neutral controls, the original pitched to −18.3° in two seconds.
  The revision reached +1.2° and, after spool-up, 45,495 lbf against
  28,403 lbf drag at five seconds. This was a transient test.
* Starting at Mach 1.25 and 30,000 ft, 135,000 lb, full reheat, a scripted
  climb chasing 450 KEAS, then bleeding speed above Mach 2.6, reached
  Mach 2.61 at 59,481 ft in 9 min and Mach 2.99 at 70,275 ft in 13 min.
  At 25 min it reached Mach 3.20 at 76,275 ft, 384 KEAS and 102,140 lb.
  Speed ran 13–28 kt high in much of the constant-EAS segment. A separate
  full-power test at 85,000 ft reached Mach 3.18 with only 143 lbf excess
  thrust. This does not establish a sustained climb to the design ceiling.
* At 80,000 ft, initially 100,000 lb, with scripted altitude control,
  95% lever gave Mach 3.00 and 32,850 lb/h; 98.2% gave Mach 3.15 and
  36,340 lb/h after three minutes. NASA's standard-day figures at
  100,000 lb are about 38,000 and 36,000 lb/h respectively. Weight had
  fallen to about 98,500 lb in the tests. Treat endurance cautiously,
  especially away from Mach 3.15.
* Gear down, 85,467 lb, 49% lever: 184 KCAS, +4.4° pitch and 978 ft/min
  down at 910 ft. This is an approach sample, with no flare.
