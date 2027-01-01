# Rutan VariViggen Model 27

From the collection root run `fgfs --fg-aircraft="$PWD" --aircraft=Rutan-VariViggen`.
Start on a runway. Press **s** once, use full throttle (about 2,500 rpm)
and release the brake with **B**. Begin rotating at 64 KIAS, easing
toward 8°. Retract all three wheels with **g** and climb at 83 KIAS.
Extend with **G** and start final at 74 KIAS, +2° and 10% throttle.
Use **S** to stop the engine.

This is the short-wing, 150 hp [VariViggen](https://en.wikipedia.org/wiki/Rutan_VariViggen).
The canard and fixed-pitch pusher use simplified aerodynamics. The
1,310 lb test aircraft lifted off around 73 KIAS. See the
[comparisons](../dev/README-additional.md) for loads and test conditions.

California Aviation, 2026, with AI assistance. Rebuild the model with
`python3 -B dev/build_additional.py Rutan-VariViggen`. Original model,
artwork and code: [GNU GPL version 3 only](COPYING), without warranty.
FlightGear assets, scenery and fonts retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
