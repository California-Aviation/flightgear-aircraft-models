# NASA M2-F1

**Version 0.2.0.** White plywood-body glider with twin outboard fins, fixed tricycle gear and an X-24-style mini-panel. Use an airborne start to represent tow release. The model has no tow or landing-assist rocket simulation.

The subsonic lift and drag fit uses [NASA TN D-3021, figures 11, 13, and 15](https://ntrs.nasa.gov/citations/19650023756) for the fixed-gear aircraft. In stabilized FlightGear glides, the model gave L/D of 2.75–2.85 at 5°, 7.5°, and 10° angle of attack, compared with 3.4–3.6 before the update and a measured peak of 2.8. Outside the measured range the force coefficients are estimates.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 90 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-M2-F1 \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=90 --glideslope=-19.7 --pitch=-14.1
```

Press **v** for exterior views. Click **BAT** to switch the attitude and heading gyros on or off; it starts on. **GEAR FIXED** identifies the tricycle gear. After landing, use the rudder pedals for nosewheel steering and **b** for wheel braking. In the calm-air release check, the model held about 90 knots indicated for 46 seconds with neutral elevator.

## Approach speeds

Open **Help → Aircraft Checklists → M2-F1 Glide & Landing**. The **0–160 KIAS** dial marks **A** at **110 KIAS** for the preflare and **T** at **75 KIAS** for touchdown. **AOA** reads angle of attack in degrees; **CAS** and **Q** report calibrated airspeed in knots and dynamic pressure in lb/ft². **CAS HIGH** appears above the historical **120 KCAS** operational limit. The alert does not enforce a limit in the flight model.

[NASA TN D-3021](https://ntrs.nasa.gov/citations/19650023756) reports car-tow liftoff around **75 KCAS**, car tows up to **105 KCAS**, and a free-flight measurement range of **61–113 KCAS**. [*Testing Lifting Bodies at Edwards*](https://aletro.org/learning_project_files/LBBOOK_updated_contacts.pdf), Fig. 3-8 and the pilot account, describes a preflare near **110 knots** and **300 ft AGL**, and touchdown around **75 knots**. Those approach figures do not specify an airspeed basis. The panel marks are practice cues; the lowest speed in the NASA data is not a measured stall speed.

### Simulator speed tests

In standalone JSBSim 1.3.3, the 1,250 lb model started at **1,000 ft AGL** and **110 KCAS** in calm air over a flat sea-level surface. The scripted pilot began the preflare at **107 KCAS / 107 KTAS** near **290 ft AGL**. First main-wheel contact was at **76 KCAS / 76 KTAS** with **4.3 ft/s** of sink.

In FlightGear 2020.3.18 at Honolulu 08R, a calm-air repeat entered preflare at **113 KIAS** (**105 KCAS**) at **290 ft AGL** and touched down at **81 KIAS** (**80 KTAS**) with **7.0 ft/s** of sink. Scripted braking brought it below 3 kt groundspeed about **911 ft** after main-wheel contact. A separate panel check confirmed **CAS HIGH** above **120 KCAS**.

## Rebuild

From this directory: `python3 -B ../dev/build_lifting_bodies.py NASA-M2-F1`.

## Earlier landing trials (0.1.0)

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. Before the polar update, the M2-F1 completed an unpowered approach from about 1,500 ft above the runway, touched down on the main wheels at 53 knots indicated with about 9 ft/s of sink, and stayed on the runway to below 3 knots groundspeed.

With the revised polar, shallow or extended approaches lost speed and landed short or hard. A steeper entry retained 96 knots indicated into the final flare at about 110 ft above the runway. The model touched down on the mains at 65 knots indicated with 6.9 ft/s of sink and rolled below 3 knots groundspeed on the runway.

## Next steps

- [ ] Refine the strut and outrigger detail against NASA photographs.
- [ ] Compare steering, pitch response, and the flare with the low-speed flight-test record.
- [ ] Add a tow and release demonstration once the landing handling is tuned.
