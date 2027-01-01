# SpaceShipTwo — VSS Unity

Run `fgfs --fg-aircraft="$PWD" --aircraft=SpaceShipTwo` from the collection
root. The model starts at 45,000 ft with gear up. Press **s** once and
pull smoothly toward 70° in 30 s. The burn lasts about 60 s. **S** cuts
it short; no restart is available.

Above 100,000 ft after burnout, press **j** for feather. Check TAIL 100%.
Descending below 60,000 ft and Mach 0.7, press **j** again. Allow 10 s,
then ease out of the dive. Aim for 170 KIAS in the glide. Lower the gear
with **G** below that speed. With an empty tank use 140 KIAS and about
level pitch on final. Allow for about 2,700 ft/min sink.

The [Unity](https://en.wikipedia.org/wiki/SpaceShipTwo) model uses estimated
thrust, reentry aerodynamics and reaction control. A scripted JSBSim
trajectory reached Mach 2.97 and 80.4 km. See the
[comparison and limitations](../dev/README-additional.md).

California Aviation, 2026, with AI assistance. Rebuild the model with
`python3 -B dev/build_spaceships.py SpaceShipTwo`. Original model,
artwork and code: [GNU GPL version 3 only](COPYING), without warranty.
FlightGear assets, scenery and fonts retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
