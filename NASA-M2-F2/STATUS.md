# Northrop / NASA M2-F2

**Version 0.2.0.** The twin-fin heavyweight in the unpowered configuration flown in 1966–67, with an X-24-style mini-panel. It has animated upper and lower flaps, rudders and retractable gear. Its handling is a provisional subsonic glide model.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 165 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-M2-F2 \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=165 --glideslope=-17.1 --pitch=-7.6 \
     --prop:bool:/controls/gear/gear-down=false
```

Press **v** for exterior views. Click **BAT** to switch the attitude and heading gyros on or off; it starts on. **AOA** is in degrees. **g** stows the gear for practice and **G** extends it. Allow about 2.4 seconds for travel and confirm **GEAR DOWN**. Use the rudder pedals for nosewheel steering and **b** for wheel braking.

## Approach speeds

Open **Help → Aircraft Checklists → M2-F2 Glide & Landing**. The **0–450 KIAS** dial marks **A** at **290 KIAS**, **G** at **230 KIAS**, and **T** at **175 KIAS**. The separate Mach and **Q** displays report Mach number and dynamic pressure in lb/ft². **Q HIGH** appears above the **400 lb/ft²** design limit cited in [NASA TM X-1713](https://ntrs.nasa.gov/citations/19710005529).

[NASA TN D-6263](https://ntrs.nasa.gov/citations/19710009392) describes a typical M2-F2 approach near **300 knots** on a **25°** descent. In [*Wingless Flight*](https://www.nasa.gov/wp-content/uploads/2023/03/sp-4220.pdf), the first flight is described as **280 knots** at preflare near **1,200 ft**, gear down selection at **218 knots**, and touchdown at **164 knots**, without specifying an airspeed basis for those values. [NASA TN D-6708, Table 2](https://ntrs.nasa.gov/citations/19720011245) lists **161–212 KTAS** for the first 15 M2-F2 landings. The marks are practice cues, not a published stall speed, gear limit, or IAS redline.

### Simulator speed tests

In standalone JSBSim 1.3.3, the 6,000 lb model started at **4,500 ft AGL** and **295 KCAS** in calm air over a flat sea-level surface. The scripted pilot began preflare at **294 KCAS** near **2,200 ft AGL**, selected gear at **241 KCAS** near **220 ft AGL**, and had it fully down at **222 KCAS**. First main-wheel contact was at **177 KCAS / 177 KTAS** with **9.2 ft/s** of sink. The model uses an earlier preflare and longer gear travel than the historic procedure.

In FlightGear 2020.3.18 at Honolulu 08R, a calm-air repeat entered preflare at **300 KIAS** (**291 KCAS**), selected gear at **238 KIAS** near **215 ft AGL**, and had it fully down at **215 KIAS**. First main-wheel contact was at **166 KIAS** (**170 KTAS**) with **4.5 ft/s** of sink. Scripted braking brought it below 3 kt groundspeed about **3,480 ft** after contact.

## Rebuild

From this directory: `python3 -B ../dev/build_lifting_bodies.py NASA-M2-F2`.

## Earlier landing trials (0.1.0)

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The M2-F2 glided from about 1,600 ft above the runway to main-wheel contact at 112 knots indicated and stayed on the runway to below 3 knots groundspeed. It was about 24° off runway heading at first contact, with about 10 ft/s of sink. A repeat held runway heading and completed the rollout but landed much harder. The trials did not establish a clean flare.

The follow-up kept more speed for the flare by starting just 10,500 ft out on a 26° descent. Preflare began at 271 knots indicated and about 1,510 ft above the runway. The aircraft touched down at 127 knots indicated and 8.0 ft/s of sink, within 0.4° of runway heading and 3 ft of centerline. One main touched first; all three wheels supported weight on rollout, which stayed on the runway to below 3 knots groundspeed. Longer approaches lost too much speed and produced harder contacts with the same flight model.

## Next steps

- [ ] Check control travel and flap bias against NASA’s M2-F2 flight-control reports.
- [ ] Refine the landing gear and canopy.
- [ ] Compare roll/yaw response and the steep landing approach with test reports.
