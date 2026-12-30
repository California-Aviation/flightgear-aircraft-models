# Northrop / NASA HL-10

**Version 0.2.0.** Represents the developed HL-10 rather than the original 1966 one-flight configuration. It has a delta body, three fins, animated elevons, simplified XLR11 boost and an X-24-style mini-panel.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 196 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-HL-10 \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=196 --glideslope=-14.4 --pitch=-3.9 \
     --prop:bool:/controls/gear/gear-down=false
```

Press **v** for exterior views. Click **BAT** to switch the attitude and heading gyros on or off; it starts on. **FUEL** and **OX** show percentages remaining in the two tanks. The throttle controls the XLR11; keep it closed for glide practice. **g** stows the gear for practice and **G** extends it. Allow about 2.4 seconds for travel and confirm **GEAR DOWN**. Use the rudder pedals for nosewheel steering and **b** for wheel braking.

## Approach speeds

Open **Help → Aircraft Checklists → HL-10 Glide & Landing**. The **0–450 KIAS** dial marks **A** at **300 KIAS**, **G** at **230 KIAS**, and **T** at **185 KIAS**. **Q** is dynamic pressure in lb/ft². **Q HIGH** appears above the historical **400 lb/ft²** structural boundary in [NASA TN D-7537](https://ntrs.nasa.gov/citations/19740006422); it does not model structural failure. Read Mach separately from indicated airspeed.

[NASA RP-1332](https://ntrs.nasa.gov/citations/19940030197) describes a typical **300-knot** approach on a **16–18°** descent, a **1.5 g** flare near **1,000 ft AGL**, and gear extension at **220–240 knots** near **100 ft AGL**. [NASA TN D-6708, Table 3](https://ntrs.nasa.gov/citations/19720011245) records **185–229 KTAS** in the reported touchdown entries. The fastest flight reached **Mach 1.86** near **67,310 ft** (RP-1332). The ASI marks are practice cues, not a published stall speed, gear limit, or IAS redline.

### Simulator speed tests

In standalone JSBSim 1.3.3, both glides started at **4,500 ft AGL** and **295 KCAS** in calm air over a flat sea-level surface, with the throttle closed. The scripted pilot began preflare near **1,780 ft AGL**, selected gear near **220 ft AGL**, and made the final flare below **48 ft AGL**.

| Event | Empty tanks (6,473 lb) | 25% propellant (7,388 lb) |
| --- | ---: | ---: |
| Preflare entry | 287 KCAS | 290 KCAS |
| Gear selected | 249 KCAS | 259 KCAS |
| Gear fully down | 232 KCAS | 242 KCAS |
| First main-wheel contact | 179 KTAS, 8.5 ft/s sink | 191 KTAS, 7.9 ft/s sink |

In FlightGear 2020.3.18 at Honolulu 08R, a calm-air repeat with 25% propellant entered preflare at **294 KIAS** (**289 KCAS**), selected gear at **257 KIAS** near **215 ft AGL**, and had it fully down at **240 KIAS**. First main-wheel contact was at **189 KIAS** (**193 KTAS**) with **4.0 ft/s** of sink. Scripted braking brought it below 3 kt groundspeed about **4,270 ft** after contact.

A separate full-tank JSBSim boost trial started at **45,000 ft** and **Mach 0.67**. It reached **Mach 1.92** (**329 KCAS**, **238 lb/ft²**) near **70,400 ft** at propellant exhaustion, about **110 seconds** after release. This profile overran the historical Mach 1.86 peak; it was not a reconstruction of the record flight.

## Rebuild

From this directory: `python3 -B ../dev/build_lifting_bodies.py NASA-HL-10`.

## Earlier full-flight trials (0.1.0)

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The HL-10 completed an airborne release, about 9 seconds of rocket boost, cutoff, a glide approach, and a runway rollout to below 3 knots groundspeed. The earlier-flare re-test touched down at 154 knots indicated with about 21 ft/s of sink. The landing was hard and the flare still needs work.

In a follow-up with 25% propellant at release and verified consumption during boost, a two-stage approach began its preflare at 306 knots indicated and about 1,770 ft above the runway. The final flare began at about 155 ft. The model touched down at 154 knots indicated with 4.8 ft/s of sink and slowed below 3 knots groundspeed on the runway. This used the existing flight model.

## Next steps

- [ ] Refine the canted fins and the deployed pieces of the later transonic configuration.
- [ ] Add the original 1966 configuration if a separate flight comparison is useful.
- [ ] Match the glide and flare against flight data and refine the gear wells.
