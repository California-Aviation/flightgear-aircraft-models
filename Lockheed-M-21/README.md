# Lockheed M-21 Tagboard

From the collection root:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lockheed-M-21 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Lockheed-M-21 --state=cruise
```

The D-21 starts on the pylon. **Shift+D** removes or refits it while
parked with the brake set, weight on the main gear and ground speed at
most 1 kt. The pylon stays in place. Cycle views with **v** to **Launch
control** for drone weight, Mach, altitude, equivalent speed, compressor
inlet temperature and carrier fuel. The illuminated display is a simulation
aid. Use **Ctrl+V** for the pilot view.

The drone stays captive in flight. The [NASA history](https://ntrs.nasa.gov/api/citations/20000004765/downloads/20000004765.pdf)
describes a collision on the fourth launch. The available accounts do
not supply the changing interference forces and moments needed to
simulate separation reliably. The [standalone D-21](../Lockheed-D-21/README.md)
starts in free flight with its own FPV display. There is no handover.

## Flying the model

* **s** once at idle starts both J58s and powers the gyros. Allow 35 s
  for 30% N1 and 380°C EGT. **{** toggles cutoff. Military power is 80%
  lever; 80–100% modulates reheat. Expect 102% N1 and about 790°C EGT
  at full power. **B** releases the brake.
* With the drone, rotate at 155 KCAS toward +10°. Expect liftoff near
  185–190 kt at the default 112,166 lb. Retract gear with **g** and
  ease to 80% passing 250 kt. Climb at Mach 0.90 to 33,000 ft.
* Full reheat, descend toward 30,000 ft at 3,000 ft/min and allow time
  to accelerate. The loaded aircraft can spend over a minute near
  Mach 1.15. From Mach 1.25 aim for 450 KEAS, easing pitch from about
  +4° to +1°. Above Mach 2.6 reduce EAS toward 360 kt. The analogue
  needle reads KCAS. Follow the EAS drum or lower right KEAS readout
  for dynamic pressure.
* The cruise state starts at 80,000 ft with both engines running.
  **Ctrl+A** releases or recaptures altitude. Try 98–99% lever at
  Mach 3.1 and +0.6°. Watch speed, especially without the drone. Treat
  Mach 3.2 and 427°C CIT as simulation limits. The model has no limiter.
* Reduce to 80%, descend around 365 KEAS and slow to 250 kt subsonic.
  Below 210 kt select **G** and arm the chute with **Ctrl+B**. Gear down
  with drone, 89,140 lb: 187 KCAS, 49.5% lever, 75% N1, +4.3° and
  918 ft/min down. Aim for 165 kt on the mains, idle. **j** resets the chute.

## Carrier and load

The [Museum of Flight](https://www.museumofflight.org/exhibits-and-events/aircraft/lockheed-m-21-blackbird)
describes the two-seat A-12, launch control officer's station and dorsal
pylon. Its 102 ft length and 1,795 ft² wing area agree with the model's
101.6 ft and 1,795 ft². The [A-12 notes](../Lockheed-A-12/README.md)
describe the shortened forebody and tail, reduced chines, corrected span,
two fuel groups and estimated aerodynamic changes. Both aircraft retain
the Blackbird pilot panel with some blank positions. Cockpit details,
markings, pylon sections and mounting angle are approximate.

The museum gives 52,000 lb empty and 117,000 lb gross. The [flight model](Lockheed-M-21.xml)
uses an estimated 55,800 lb equipped, including crew and pylon. Adding
50,000 lb of carrier fuel and the 11,000 lb drone gives 116,800 lb.
FlightGear starts with about 45,366 lb of fuel. The simulator permits
filling both tanks to the A-12's nominal capacity even when loaded;
that would exceed the museum figure. Drone fuel is included in the fixed
load and cannot feed the J58s. No in-flight replenishment of the drone
or captive ramjet thrust is simulated.

* The same JSBSim point mass controls visibility, weight and aerodynamic
  increments. Its station is 146 in aft and 108 in above the reference
  point. JSBSim adjusts CG and inertia. The drone's own distributed
  inertia is omitted.
* The pylon adds a drag coefficient of 0.00025–0.00065 on carrier
  area. The drone uses 180 ft², incidence +1°, half the free model's
  lift slope and `CD = CD0(Mach) + 0.43 CL²`. The estimated `CD0` peaks
  at 0.055 near Mach 1.1 and falls to 0.022 at Mach 3.2. Drag acts
  9 ft above the datum and lift 12.2 ft aft. These moments affect
  elevon trim as well as drag.
* The first loaded test stalled in acceleration near Mach 2. The aft
  CG required substantial nose-down trim, and the donor's linear drag
  law charged nearly 0.009 in drag coefficient for 16% deflection.
  Both new aircraft now blend toward quadratic trim drag at speed.
  At that deflection the estimated supersonic increment is 0.0025.
  Captive lift also offsets part of the pitching moment. This is an
  empirical fit; the two installed J58 maps remain unchanged.

## Flight checks

FlightGear 2020.3.18, PHNL 08R, calm wind: tested cold start, three
gyros, removal and refitting, both crew views, takeoff and gear retraction
with and without the drone. Checked all four checklist pages at 800×600.
The drone stayed attached when **Shift+D** was pressed in cruise. Over
81 s the preset held 79,956–80,050 ft, finishing at Mach 3.107, 342 KEAS,
431 KCAS, +0.63°, 375°C CIT and about 37,170 lb/h total. A second run
confirmed altitude hold release and recapture. FlightGear reported an
initial FDM state-save warning. Sound, refuelling, touchdown, chute
deployment and stopping distance remain untested.

In standalone JSBSim 1.3.3 the [matched climb tests](../dev/README-additional.md#oxcart-and-tagboard)
took 11:00 to Mach 3.2 with the bare pylon and 22:02 with the drone.
The [first launch account](https://theaviationist.com/2025/07/23/the-secretive-d-21-drone-and-operation-senior-bowl/)
places the combination at Mach 3.2 and 72,000 ft. In a separate level
test from Mach 3.19, 99,800 lb and 99% lever the loaded model initially
slowed during spool-up, then reached Mach 3.198, 425 KEAS and 72,010 ft
at five minutes. This checks one flight condition. The missing ramjet
contribution and uncertain drag make the time to reach it less reliable.

Adapted 2027-01-01 by California Aviation with AI assistance from
Gérard Robin and the grtux team's FGAddon `SR71-BlackBird` via the local
`Lockheed-SR-71`. The carrier retains the upstream [GNU GPL](COPYING)
and [credits](README-FIRST). The separate [drone mesh](Models/drone.ac)
is California Aviation's [GPL-3.0-only](COPYING-D-21) model. Rebuild
with `python3 -B dev/build_oxcart.py Lockheed-M-21` from the collection root.
