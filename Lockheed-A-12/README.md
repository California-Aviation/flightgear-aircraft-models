# Lockheed A-12 Oxcart

From the collection root:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lockheed-A-12 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Lockheed-A-12 --state=cruise
```

The second command starts at 84,000 ft with both J58s running, gear up
and altitude hold engaged. **Ctrl+A** releases the hold or captures the
current altitude. Control speed manually. Avoid overriding the cruise
airspeed with `--mach` on FlightGear 2020.3.

## Flying the model

* Idle, **s** once. Allow 35 seconds for both engines to reach 30% N1
  and about 380°C indicated EGT. The canopy closes and the gyros spin up.
  **{** toggles cutoff, **d** operates the canopy.
* Full lever, 102% N1 and about 790°C EGT. **B** releases the brake.
  At the default 100,366 lb rotate at 145 KCAS toward +10°. Expect
  liftoff near 185–190 kt. **g** raises gear. Ease to military power
  (80% lever) above 250 kt. The final 20% of travel controls reheat.
* Climb at Mach 0.90 to 33,000 ft. Full reheat, descend at 3,000 ft/min
  toward 30,000 ft. At Mach 1.25 pitch up to follow 450 KEAS. A light
  aircraft can need +6° initially. Ease toward +1° and reduce EAS toward
  360 kt above Mach 2.6. The analogue needle reads **KCAS**. Use the EAS
  drum or lower right **KEAS** display for dynamic pressure. At Mach 2.60
  near 60,000 ft the test gave 463 KEAS and 558 KCAS.
* The [flight manual](https://www.cia.gov/readingroom/docs/a-12%20flight%20manual%20with%20t%5B15271441%5D.pdf)
  gives Mach 3.1 as normal cruise. Its speed limit rises from 450 KEAS
  at sea level to 500 at 9,400 ft, then falls from 500 at Mach 2.6 to
  450 at Mach 3.2. Observe Mach 3.2 and 427°C compressor inlet temperature
  (CIT) as simulation limits. There is no automatic protection. At
  84,000 ft try 95–96% lever and +0.9°, reducing reheat as fuel burns.
* Leave reheat at 80%, descend around 365 KEAS, slow to 250 kt subsonic.
  Below 210 kt select **G** and arm the chute with **Ctrl+B**. At 77,440 lb
  the gear-down test gave 185 KCAS at 46% lever, 71% N1, +3.7° and
  963 ft/min down. Aim for 165 kt on the mains, idle. **j** resets the chute.

## Geometry and flight model

The [CIA comparison](https://www.cia.gov/stories/story/oxcart-vs-blackbird-do-you-know-the-difference)
identifies the shorter airframe, smaller chines and single cockpit.
The mesh measures 30.97 × 16.94 m including the forward probe, close to
the manual's 101.6 × 55.62 ft. The nose and tail are shortened and the
outer panels extended without moving the inlet, cockpit or gear stations.
The rear station has fixed opaque skin and a belly camera port. The
fairing retains the donor canopy contours. Exact sections, camera details,
markings and the period cockpit layout remain approximate.

The [JSBSim definition](Lockheed-A-12.xml) uses 1,795 ft² area, 16.67 ft
main wheel track and 55,000 lb including pilot and equipment (manual
zero-fuel range 54,600–56,300 lb). Nominal capacity is 10,590 US gal at
6.45 lb/gal, about 123,306 lb full. Two groups at ±74 in approximate the
six tanks. FlightGear 2020.3 gave 45,366 lb for the initial 7,200 gal;
standalone JSBSim defaults to 46,440 lb. Use pounds for comparisons.
CG stations are estimates; pitch and yaw inertias scale with mass and
length squared. There is no active fuel transfer for trim.

[NASA's account](https://ntrs.nasa.gov/api/citations/20090007797/downloads/20090007797.pdf)
attributes nearly one fifth of lift to the chines. The smaller forebody
is represented by reducing the donor lift table by 1–4%, making the
pitching moment slope more negative with Mach and reducing the base and
Mach drag terms by 5% and 3–14% respectively. These are estimates.
For normalized elevon deflection δ, the inherited `0.055 |δ|` drag
coefficient blends between Mach 0.8 and 1.6 toward
`0.055 (0.15 |δ| + 0.85 δ²)`. The quadratic term approximates wave
drag due to flow turning. The linear residual dominates near neutral;
its size and the full-deflection value are empirical. This change
also affects the [M-21](../Lockheed-M-21/README.md).

The [J58 maps](Engines/J58_engine.xml) already include inlet and ejector
forces. Their high-altitude extrapolation, scalar augmented TSFC of 2.2
lb/(lbf·h), ideal stagnation temperature for CIT and estimated EGT limit
the accuracy of thrust, fuel burn and temperatures. Inlet unstarts and
heat soak are omitted. The digital readouts supplement the inherited
analogue panel. Several instrument positions remain blank.

## Checks and historical comparison

FlightGear 2020.3.18, PHNL 08R, calm wind: both engines started from
cold, all three gyros spun up, mains unloaded near 186 KCAS and the
gear retracted. Checked four checklist pages at 800×600. The cruise
preset held 83,926–84,030 ft over 82 s, finishing at Mach 3.178, 319 KEAS,
405 KCAS, +0.85°, 398°C CIT and about 28,180 lb/h total. **Ctrl+A**
released and recaptured altitude in a separate run. Initial trim and
FDM state-save warnings can occur. Sound, refuelling, camera operation,
flare, chute deployment and stopping distances were outside these tests.

* [The Oxcart Story](https://www.cia.gov/resources/csi/static/The-Oxcart-Story.pdf)
  reports ten minutes at Mach 3.2 and 83,000 ft in February 1964. In a
  separate JSBSim 1.3.3 test starting at 100,000 lb, scripted pitch and
  power corrections kept the model within 0.005 Mach and 50 ft for ten
  continuous minutes after about three minutes settling. It finished at
  Mach 3.201 and 83,006 ft, about 94,050 lb and 93.5% lever. The speed
  controller belongs to the test script only.
* At 81,000 lb initially, Mach 3.19, full reheat and scripted altitude
  control, four minutes at 88,000 ft ended at Mach 3.181 with about
  496 lbf excess thrust. The local SR-71A at equal starting weight and
  altitude fell to Mach 3.090 with a 308 lbf deficit. At 90,000 ft the
  A-12 slowed to Mach 3.092 with a 426 lbf deficit. The direction of the
  altitude advantage agrees with the [Lockheed tables](https://roadrunnersinternationale.com/cia-sr71-a12.pdf).
  These runs do not establish a ceiling or reproduce the reported
  Mach 3.29 and 90,000 ft maximum.

See the [comparison and rebuild instructions](../dev/README-additional.md#oxcart-and-tagboard).
Adapted 2027-01-01 by California Aviation with AI assistance from Gérard
Robin and the grtux team's FGAddon `SR71-BlackBird` via the local
`Lockheed-SR-71`. Retains the upstream [GNU GPL](COPYING) and original
[credits](README-FIRST). The latter describes the donor aircraft.
