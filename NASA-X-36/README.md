# NASA / Boeing X-36

Select `NASA-X-36` on a runway. The pilot operates the 28% demonstrator
from a simulated remote station. Start at idle with **s**, release the
brake with **B** and begin rotation at 96 KCAS. Pedals operate split drag
rudders and the vectoring nozzle. There are no flaps. Use 110 KCAS and
about 24% throttle with gear down on final.

The flight controls approximate yaw damping and control authority.
NASA's [American X-Vehicles, p. 46](https://www.nasa.gov/wp-content/uploads/2023/04/sp-4531.pdf)
lists a fastest flight of 204 mph. The model can reach about 240 KCAS,
close to the [later test limit](https://en.wikipedia.org/wiki/McDonnell_Douglas_X-36).
The camera view and instruments are simplified.

California Aviation generated the mesh, artwork, animations, test panel
and JSBSim model with AI assistance in 2026. Rebuild with
`python3 -B dev/build_xplanes.py NASA-X-36` from the collection root.
The panel uses DejaVu Sans Bold and FlightGear instruments and text.
FlightGear provides the electrical system, jet and wind sounds at runtime.

Original work, including the model shown in the launcher screenshot:
[GNU GPL version 3 only](COPYING), without warranty. FlightGear assets,
scenery, fonts and references retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
