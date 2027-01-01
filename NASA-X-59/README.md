# NASA / Lockheed Martin X-59 Quesst

Select `NASA-X-59` on a long runway. Use **s** at idle, half flap and
**B** to release the brake. Begin rotation at 150 KCAS. Clean up and
accelerate to Mach 1.28 at 40,000 ft before climbing at about 3,600 ft/min
to 55,000 ft. Reheat begins above 85% throttle. For final use 163 KCAS and
about 42% throttle with gear down and full flap.

The long forebody, dorsal intake, canards and high tail follow the
[X-59 configuration](https://en.wikipedia.org/wiki/Lockheed_Martin_X-59_Quesst).
The forward view stands in for the external vision system. The flight
model uses estimated wave drag and thrust lapse around NASA's
[Mach 1.4, 55,000 ft mission target](https://www.nasa.gov/aeronautics/x-59-first-supersonic-flight/).
It does not predict ground noise or shock propagation.

California Aviation generated the mesh, artwork, animations, test panel
and JSBSim model with AI assistance in 2026. Rebuild with
`python3 -B dev/build_xplanes.py NASA-X-59` from the collection root.
The panel uses DejaVu Sans Bold and FlightGear instruments and text.
FlightGear provides the electrical system, jet and wind sounds at runtime.

Original work, including the model shown in the launcher screenshot:
[GNU GPL version 3 only](COPYING), without warranty. FlightGear assets,
scenery, fonts and references retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
