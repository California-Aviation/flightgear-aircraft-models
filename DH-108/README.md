# de Havilland D.H.108 Swallow — VW120

FlightGear 2020.3 or later. Add the directory containing `DH-108` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=DH-108 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=DH-108 --airport=PHNL --altitude=4500 --vc=200
```

## Controls

Open **Help → Aircraft Help** or press **?**. Ground launches are cold with the parking brake set. Close the throttle, press **s** once to start the Goblin, then release the parking brake with **Shift+B** when ready. Hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **g / Shift+G** raises / lowers gear.

Use **]** to extend the inboard split flaps one step and **[** to retract them. The simulated settings are **0°, 22.5°, and 45°**. The **FLAP** dial shows percent extension. In an external view from behind at wing height, look for the lower panels dropping between the fuselage and the elevons. The upper wing skin stays fixed.

Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for rudder, and **Home / End** for nose-down / nose-up trim. **v / Shift+V** cycles views, including Instrument Panel View; **Ctrl+V** returns to the main cockpit view for approach.

The panel is 12 cm lower than the first version. Its six primary instruments follow the period [TG283 and Vampire F.I blind-flying layout](https://vhjet.com/blog/category/diversions-dh108/); the exact VW120 layout remains unverified. The airspeed dial reads knots. The attitude, heading and turn instruments run from the simulator's battery supply.

## Speed evidence

I found no verified VW120 schedule for stall, rotation, approach or gear-limit speeds. Available low-speed figures refer to **TG283**, the first prototype:

- Brian Rivas's [*A Very British Sound Barrier*, pp. 18–24](https://uploads-ssl.webflow.com/5a3134b40672a700015a5d31/5e6b96040834ef3bcef580dc_SoundBarrierlowressample2.pdf), records short runway hops at **120 mph indicated (104 kt)**, slight elevon buffet at **112 mph (97 kt)**, and an early test guide margin of **15–20 mph (13–17 kt) above stall** near the ground. Buffet was not a measured stall speed.
- [All Aero](https://all-aero.com/2024/01/26/de-havilland-dh-108-swallow) reports TG283 landings as slow as **95 kt** after fitting longer Sea Vampire gear. That is a reported landing-trial value, not a VW120 approach target.

Rivas lists John Derry's VW120 flight summary in appendix VIII and Chris Capper's TG283 approach and landing report in appendix IX. The public sample does not include either appendix.

For this **simulator model only**, 135 KIAS was the flaps-up, gear-down approach target in an earlier calm-air visibility and touchdown trial at Honolulu, at about 10,100 lb. No flap-extension limit or flap-down approach speed has been validated.

## Fidelity and limits

The model represents VW120, the third prototype, with the pointed nose, low metal hood and oval side windows, wing-root Goblin intakes, and swept wing. The [December 1949 U.S. Navy three-view](https://commons.wikimedia.org/wiki/File:De_Havilland_DH.108_Swallow_(VW120)_drawings_1949.jpg) and [Ministry of Supply photograph of VW120](https://1000aircraftphotos.com/APS/3129.htm) guide the shape and markings. The approximately 11.9 m span and 3,738 lbf Goblin 4 follow the [Air Museums VW120 profile](https://airmuseums.co.uk/hangar/de-havilland-dh-108-swallow); published lengths differ.

The [DH.108 used split trailing-edge flaps inboard of its elevons](https://www.key.aero/article/de-havilland-100-fatal-success). Their span follows the three-view; the travel, timings, and effects on lift, drag, and pitch are simulator estimates. The outer slat joints are depicted in the skin. Gear-well interiors and the canopy framing are approximate.

VW120's [takeoff photo](https://airwar.ru/image/idop/xplane/dh108/dh108-30.jpg) and [parked opposite-side view](https://airwar.ru/image/idop/xplane/dh108/dh108-39.jpg) guide the curved nose-wheel link, separate aft nose door, and rounded shields over the main tires. The [head-on photo](https://airwar.ru/image/idop/xplane/dh108/dh108-33.jpg) shows the stance. The photographs do not establish the full retraction sequence, so the hinge motion and timing are estimates.

VW120's 605 mph closed-circuit record is a benchmark; the model has generic transonic drag and has not been validated against the record or historical handling.

Verified in FlightGear 2020.3.18: one-key cold start, takeoff and initial climb, powered airborne start, gear cycle, both flap detents and full retraction on the ground and in flight, and the modeled lift and drag changes in flight. The pilot view was checked on the runway. The revised model has not been validated in landing trials.

Regenerate with `python3 -B utils/build_tailless.py DH-108`.
