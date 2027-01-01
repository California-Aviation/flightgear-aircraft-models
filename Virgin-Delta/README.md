# Virgin Galactic Delta Class — concept

Run `fgfs --fg-aircraft="$PWD" --aircraft=Virgin-Delta` from the collection
root. Start at the preset 45,000 ft. Press **s** to ignite and pull
smoothly toward 70° in 30 s. The motor burns for about 61 s. **S** cuts
it off permanently for this flight.

After burnout above 100,000 ft use **j** to feather. Check TAIL 100%.
On descent below Mach 0.7 and 60,000 ft, press **j** to unfold. Ease
out of the dive as TAIL returns to 0%. Glide at 170 KIAS, lower gear
with **G** below that speed and aim for 140 KIAS at about level pitch
on final with an empty tank.

This interpretation of [Virgin Galactic's design](https://www.virgingalactic.com/spaceship)
extrapolates geometry, mass and motor performance from SpaceShipTwo.
The simulated Mach 3.05 and 84.3 km apogee depend on these assumptions
and the piloted trajectory. See the [test results](../dev/README-additional.md).

California Aviation, 2026, with AI assistance. Rebuild the model with
`python3 -B dev/build_spaceships.py Virgin-Delta`. Original model,
artwork and code: [GNU GPL version 3 only](COPYING), without warranty.
FlightGear assets, scenery and fonts retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
