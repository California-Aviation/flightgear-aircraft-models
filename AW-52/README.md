# Armstrong Whitworth A.W.52 — TS363

FlightGear 2020.3 or later. Add the directory containing `AW-52` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=AW-52 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=AW-52 --airport=PHNL --altitude=4500 --vc=190
```

## Controls

Open **Help → Aircraft Help** or press **?**. At a cold ground start, close the throttle and press **s** once. The sequencer starts both Nenes. Release the parking brake with **Shift+B** when ready to taxi; hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **g / Shift+G** raises / lowers gear.

Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for rudder, and **Home / End** for nose-down / nose-up trim. **v / Shift+V** cycles views, including Instrument Panel View; **Ctrl+V** returns to the cockpit. The attitude and heading instruments run from the battery supply.

## Fidelity and limits

The model depicts TS363, the first prototype with two 5,000 lbf Rolls-Royce Nenes. Its 27.4 m wing follows the [1947 *Les Ailes* three-view](https://commons.wikimedia.org/wiki/File:Armstrong_Whitworth_AW-52_3-view_Les_Ailes_January_18,_1947.png): a straight centre-section trailing edge, swept outer panels, and rounded tip fins. The wing stations integrate to about 122 m², close to the published 122.1 m². [Period photos](https://airscapemag.com/2014/12/18/the-aw52/) show the white finish, unmarked wings, fin serials, circled prototype **P**, low framed canopy, oval intakes and twin main wheels.

The mesh models the offset cockpit, recessed intakes and tailpipes, and retracting gear with opening bay doors. Surface lines depict the stowed Fowler flap, the boundary-layer suction slot and the elevon correctors; these details have no separate controls or aerodynamic effects. The cockpit layout and gear retraction geometry are approximate. The [Armstrong Whitworth archive](http://www.awa-archive.org/aw52.html) quotes 500 mph and 4,800 ft/min; those figures, pitch damping and landing performance are not validated.

FlightGear 2020.3.18 checks at Honolulu covered the cockpit and exterior views and a complete gear-up / gear-down cycle. Earlier checks covered cold start with **s**, takeoff, initial climb and live gyros. This visual revision did not change the JSBSim flight model.

Regenerate the model from the aircraft collection directory with `python3 -B dev/build_tailless.py AW-52`.
