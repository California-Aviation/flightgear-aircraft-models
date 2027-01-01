# Velocity SE-FG

From the collection root run `fgfs --fg-aircraft="$PWD" --aircraft=Velocity-SE`.
Use a runway start. Press **s** once for rich mixture and fine pitch.
At full power expect 30 inHg and 2,700 rpm at sea level. Release the
brake with **B**, begin rotating at 70 KIAS and ease toward 8°. Climb
at 95 KIAS. The wheels are fixed. Plan the descent early: at 1,840 lb,
4% throttle and +2° gave about 83 KIAS. Round out near 70 KIAS.
Use **S** to cut ignition.

The [SE](https://www.velocityaircraft.com/se) has a 200 hp IO-360 and a
constant-speed propeller in this configuration. The 176 KTAS cruise
target and aerodynamic coefficients are estimates. The larger retractable
XL uses the separate `velocity` ID. See the [comparisons](../dev/README-additional.md).

California Aviation, 2026, with AI assistance. Rebuild the model with
`python3 -B dev/build_additional.py Velocity-SE`. Original model,
artwork and code: [GNU GPL version 3 only](COPYING), without warranty.
FlightGear assets, scenery and fonts retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
