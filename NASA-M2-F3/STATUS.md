# Northrop / NASA M2-F3

**Version 0.2.0.** The M2-F2 rebuild has the added centre fin, differential upper flaps and a simplified XLR11 rocket. The mini-panel follows the X-24 layout, with M2-F3 approach marks, Mach and dynamic pressure.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 208 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-M2-F3 \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=208 --glideslope=-16.1 --pitch=-6.6 \
     --prop:bool:/controls/gear/gear-down=false
```

Press **v** for exterior views. The throttle controls the XLR11; keep it closed for glide practice. The **FUEL** and **OX** displays show the percentage remaining in each tank. Click **BAT** to switch power to the attitude and heading gyros; it starts on.

- **Ctrl+B** opens or closes the split-rudder speed brake. It takes about seven seconds to travel, adds drag, and pitches the nose down. Stow it before the flare. **SPD BRK** lights while the rudders are biased.
- **G** extends the gear in about one second. Expect a nose-down trim change and confirm **GEAR DOWN**. **g** stows the gear for repeated practice; the real M2-F3's pneumatic gear was manually restowed on the ground.
- The twin nosewheel casters freely; **,** and **.** apply the left and right main brakes for ground steering. **b** applies both.

The gear models two nose tires on one contact, articulated struts with visible compression, and separate folding doors. Its estimated contact stations and drag and pitching-moment increments reproduce the arrangement and the direction of the historical gear transient. [NASA TN D-6708](https://ntrs.nasa.gov/citations/19720011245), Fig. 5, gives the low-speed gear drag comparison for the M2-F2.

## Approach speeds

Open **Help → Aircraft Checklists → M2-F3 Glide & Landing**. The **0–450 KIAS** dial marks **A** (300 KIAS steep final), **G** (230 KIAS gear cue), and **T** (180 KIAS touchdown cue). Aim for the runway and control sink rate rather than chasing the touchdown mark. The range is for indicated speed; read the separate Mach display for high-altitude flight. **Q** reads dynamic pressure in lb/ft², and **Q HIGH** appears above the historical 400 lb/ft² structural boundary. This annunciation does not model structural failure.

[NASA TN D-8027](https://ntrs.nasa.gov/citations/19750018943) describes a 300-knot unpowered final, a 1.5 g flare at 1,000 ft AGL, and gear extension at 100 ft AGL or below. The [NASA pilot account](https://ntrs.nasa.gov/citations/19710000627) gives 270–300 KIAS on steep final and 220–240 KIAS at gear deployment for the shared lifting-body procedure. [NASA TN D-6708](https://ntrs.nasa.gov/citations/19720011245), Table 2, records 175–193 **KTAS** for the six M2-F3 landings in its sample (flights 17–22, 6,440–6,817 lb). These are test observations. There is no runway takeoff speed for this air-launched vehicle, and the cited reports do not establish a stall speed, a VLO, or a fixed IAS redline. Mach 1.61 was the fastest historical flight-test point.

### Simulator speed tests

Standalone JSBSim 1.3.3, calm sea-level terrain, throttle closed. The scripted pilot started descending at 7,100 ft and 300 KCAS, began the preflare at 1,800 ft AGL, selected gear near 115 ft AGL, and made the final flare at 45 ft AGL.

| Event | Empty tanks (6,100 lb) | 25% propellant (7,063 lb) |
| --- | ---: | ---: |
| Preflare entry | 308 KCAS | 307 KCAS |
| Gear selected | 236 KCAS | 251 KCAS |
| Gear fully down | 227 KCAS | 242 KCAS |
| First main-wheel contact | 163 KTAS, 8.2 ft/s sink | 185 KTAS, 6.3 ft/s sink |

The empty trial landed below the historical touchdown range; the quarter-load trial landed within it. Both test weights lie outside the historical sample. The modeled approach used a higher preflare than the NASA procedure.

A FlightGear 2020.3.18 cross-check at Honolulu 08R started at 7,100 ft, 293 KCAS, and 25% propellant. The approach was flown in calm air with the speed brake stowed. It entered preflare at **305 KIAS** (298 KCAS) at about 1,900 ft AGL, selected gear at **249 KIAS** at 113 ft AGL and had it fully down one second later at **240 KIAS**. Main-wheel contact was at **198 KIAS** (199 KCAS / 201 KTAS) and **7.8 ft/s** of sink. It rolled about **4,145 ft** from touchdown to below 3 kt groundspeed with scripted braking.

An empty-tank high-energy run entered preflare at **322 KIAS** (317 KCAS) and selected gear at **285 KIAS**. It hit hard at **265 KIAS** (268 KTAS) and **35 ft/s** of sink, then bounced. An empty-tank retest entered preflare at **297 KIAS** but still carried too much sink into the shallow segment; it made hard contact at **259 KIAS** and **46 ft/s** of sink. The scripted FlightGear flare was not reliable at empty weight, even when it met the approximate entry-speed cue.

A separate full-tank JSBSim boost run started at 45,000 ft and Mach 0.67. It peaked at **Mach 1.99 (323 KCAS, 226 lb/ft²)** near 72,850 ft at propellant exhaustion, about 116 seconds into the run. This profile exceeds the historical Mach 1.61; the simplified thrust and high-Mach drag do not establish a simulated operating limit.

## Rebuild

From this directory: `python3 -B ../dev/build_lifting_bodies.py NASA-M2-F3`.

## Earlier full-flight trials (0.1.0)

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The M2-F3 completed an airborne release, about 9 seconds of rocket boost, cutoff, a glide approach, and a runway rollout to below 3 knots groundspeed. The earlier-flare re-test touched down at 149 knots indicated with about 26 ft/s of sink, down from 30 ft/s. The simulator tolerated the contact, but the flare was too hard to count as a normal landing.

In a follow-up with 25% propellant at release and verified consumption during boost, a two-stage approach began its preflare at 300 knots indicated and about 3,200 ft above the runway. The final flare began at about 155 ft. The model touched down at 161 knots indicated with 5.9 ft/s of sink and slowed below 3 knots groundspeed on the runway. This used the existing flight model.

## Next steps

- [ ] Compare the fixed fin and lower flap with the [NASA handling-qualities report](https://ntrs.nasa.gov/citations/19750018943).
- [ ] Tune the roll–yaw response and subsonic glide against the flight data.
- [ ] Refine XLR11 chamber controls, transonic trim and gear-well geometry.
