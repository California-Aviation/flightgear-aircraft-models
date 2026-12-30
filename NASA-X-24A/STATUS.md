# Martin Marietta X-24A

**First cut (0.1.0).** The rounded three-fin lifting body has animated pitch and roll flaps, rudders and retractable wheels. The XLR11 is a simplified pilot-controlled boost model.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 179 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-X-24A \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=179 --glideslope=-14 --pitch=-4.6
```

Press **v** for exterior views, **g** to retract the gear, and **G** to extend it. The throttle controls the XLR11 boost; keep it closed for glide practice and use pitch trim to hold your chosen speed.

**Ctrl+B** toggles the speed brake. **SPD BRK** lights while the surfaces are out. Allow about 10 seconds for a full transition. Use the brake below Mach 0.6, the range cited in Armstrong's flight-test report. The X-24A used upper-flap and rudder bias together; the simulator animates both and adds an estimated drag coefficient increment of 0.025 at full travel. That estimate uses the report's approximate approach L/D change from 3.0 to 2.2 as a guide, at a representative lift coefficient of 0.2. The model does not reproduce the associated trim and stability changes or provide a separate landing-flap setting.

The mini-panel shows **FUEL** and **OX** as percentages of the two propellant tanks. Click **BAT** to switch power to the attitude and directional gyros; it starts on. The **GEAR** annunciator reads **UP**, **TRANS**, or **DOWN** from actual simulated gear travel. Confirm **DOWN** before the final flare.

## Approach speeds

Open **Help → Aircraft Checklists → X-24A Glide & Landing** for the procedure and speed comparison. The 0–450 KIAS dial marks **A** (280 KIAS, steep approach), **G** (250 KIAS, gear extension), and **T** (155 KIAS, light-load touchdown cue). These are simulator references. The X-24A was air-launched, and the model’s low-speed lift curve is not validated as a stall boundary.

Armstrong’s [*Flight Planning and Conduct of the X-24A Lifting Body Flight Test Program*](https://archive.org/details/DTIC_AD0902183) describes **300 KCAS** on the typical glide final and records gear deployment at **240 KCAS** and touchdown at **194 KCAS** on the first glide, which used separate landing rockets. [NASA TN D-6708, Table 4](https://ntrs.nasa.gov/citations/19720011245) gives **165–208 KTAS** (mean **184 KTAS**) across 25 X-24A touchdowns. These are different airspeed measures. The X-24A flight-test program also published an operational restriction of 330 KCAS below Mach 1.05 and a separate dynamic-pressure restriction above it. The simulated KIAS dial does not mark either restriction.

| Event | Historical X-24A | JSBSim, empty tanks (6,360 lb) | JSBSim, 25% in each tank (7,330 lb) |
| --- | --- | ---: | ---: |
| Steep final | 300 KCAS typical | 281 KCAS at preflare | 281 KCAS at preflare |
| Gear selection | 240 KCAS, first glide | 249 KCAS | 257 KCAS |
| Main-wheel touchdown | 194 KCAS, first glide; 165–208 KTAS across 25 landings | 158 KCAS / 158 KTAS | 130 KCAS / 130 KTAS |

The new trials used the unchanged X-24A flight model in standalone JSBSim 1.3.3, calm sea-level terrain, a 7,100 ft start, 275 KCAS on entry, and no rocket thrust. The scripted pilot started preflare at about 1,575 ft AGL, commanded gear around 230 ft AGL, and began the final flare at 45 ft AGL. The gear was fully down at 231 and 240 KCAS, respectively; first main-wheel contact was at 2.8 and 1.8 ft/s sink. The heavier run spent longer in the flare, so the runs do not isolate weight as the cause of its lower touchdown speed. Both are below the historical touchdown range, as was the earlier FlightGear run at 133 KIAS. The touchdown mark is a cue for the light profile, not a minimum or a speed to chase at the expense of sink rate.

An empty-tank FlightGear 2020.3.18 cross-check at Honolulu 08R entered preflare faster, at **296 KIAS** (292 KCAS), with gear selected at **258 KIAS** and fully down at **245 KIAS**. First main-wheel contact was at **225 KIAS** (225 KCAS) and **14.4 ft/s** of sink. That hard contact is a high-energy comparison, not a practice target.

## Rebuild

From this directory: `python3 -B ../dev/build_lifting_bodies.py NASA-X-24A`.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The X-24A completed an airborne release, about 9 seconds of rocket boost, cutoff, a glide approach, and a runway rollout to below 3 knots groundspeed. The earlier-flare re-test touched down at 131 knots indicated with about 27 ft/s of sink. The simulator tolerated the contact, but the flare was too hard to count as a normal landing.

In a follow-up with 25% propellant at release and verified consumption during boost, a two-stage approach began its preflare at 278 knots indicated and about 1,620 ft above the runway. The final flare began at about 155 ft. The model touched down at 133 knots indicated with 6.4 ft/s of sink and slowed below 3 knots groundspeed on the runway. This used the existing flight model.

## Next steps

- [ ] Refine the flap and rudder bias effects on trim and stability against NASA data.
- [ ] Check body and panel stations against photographs and drawings.
- [ ] Match the approach, flare and powered acceleration to the flight-test data.
