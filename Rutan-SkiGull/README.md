# Rutan SkiGull

From the collection root run `fgfs --fg-aircraft="$PWD" --aircraft=Rutan-SkiGull`.
On a runway leave the skis up and wheels down. Press **s** once, use
full power, release the brake with **B** and press **e** for assist.
Ease back from 55 KIAS. Expect liftoff near 65 KIAS and 5,580 rpm.
Use **g/G** for the wheels, **j** for the skis and **S** to cut ignition.

For the calm-water test south of Honolulu with local scenery installed:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Rutan-SkiGull \
   --lat=21.287 --lon=-157.98 --heading=90 --on-ground \
   --prop:bool:/controls/gear/gear-down=false \
   --prop:bool:/fdm/yasim/respect-external-gear-state=true
```

Check GEAR 0%. Start, lower the skis to 100% and select half flap with
**]**. Use full power and assist. Ease back above 30 KIAS to about 6°.
The test aircraft left the water near 57 KIAS. Retract the skis once
climbing, accelerate and retract flap with **[**. Assist fades between
45 and 65 KIAS; **e** also cancels it. For runway final with flaps up
start at 64 KIAS and about 2,150 rpm.

This interpretation of the [SkiGull](https://www.aopa.org/News-and-Video/All-News/2015/July/22/SkiGull-Details-Revealed)
uses independent wheels and skis, spring contacts on water and forward
electric thrust. Hull behaviour, weights and performance are estimates.
Reverse and battery endurance are omitted. See the
[test results](../dev/README-additional.md).

California Aviation, 2026, with AI assistance. Rebuild the model with
`python3 -B dev/build_additional.py Rutan-SkiGull`. Original model,
artwork and code: [GNU GPL version 3 only](COPYING), without warranty.
FlightGear assets, scenery and fonts retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
