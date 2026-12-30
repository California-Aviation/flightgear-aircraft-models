# Martin Marietta X-24B

**Subsonic landing and gear update to FGAddon’s `x24b-jsbsim`.** The [downloaded 2020.3 package](https://mirrors.ibiblio.org/flightgear/ftp/Aircraft-2020/x24b.zip) supplies Jon Berndt’s JSBSim model and the legacy XLR99 engine files. The white-and-blue exterior has the extended double-delta outline, three fins, ailerons, flaps, rudders, and retractable gear.

The wheel contacts match the exterior, with a shorter steerable nose leg, braked mains, and a 1.5-second travel time based on [NASA SP-4220](https://www.nasa.gov/wp-content/uploads/2023/03/sp-4220.pdf). The modeled ground stance is about 4° nose-down. Spring, damper, friction, and steering limits are working estimates. The visible four-bell exhaust represents the historical XLR11.

The subsonic lift and pitch fit uses the flight points in [NASA TM-113084, figure 4](https://ntrs.nasa.gov/citations/19970027378), taking the small-angle normal-force slope as an approximation for the lift slope. The estimated trimmed slope is 1.23 per radian near Mach 0.5, up from 0.99 in the legacy model. The revised coefficients blend back to their original values by Mach 0.8. They are extrapolated at landing Mach numbers; there is no validated high-angle-of-attack or ground-effect model.

## Fly

From this aircraft directory, start lined up for a glide to Honolulu runway 08L. This example starts at 295 knots indicated with 20% propellant:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=x24b-jsbsim \
     --lon=-158.02843 --lat=21.325246 --heading=90 --altitude=7274 \
     --vc=295 --glideslope=-17 --pitch=-10.7 \
     --disable-real-weather-fetch --wind=0@0 --turbulence=0 \
     --prop:double:/controls/flight/elevator-trim=-0.075 \
     --prop:bool:/controls/gear/gear-down=false \
     '--prop:double:/consumables/fuel/tank[0]/level-lbs=560' \
     '--prop:double:/consumables/fuel/tank[1]/level-lbs=500'
```

Keep the throttle closed for glide practice. Start the preflare around 1,500–1,700 ft above the runway, transition to a shallow glide, then flare again shortly before contact. Press **G** to lower the gear during the transition to the shallow segment and confirm **GEAR DOWN** before the final flare. The annunciator shows **UP**, **TRANS**, or **DOWN** from actual gear travel. Use **v** for exterior views and use rudder pedals for nosewheel steering and the normal wheel brakes on rollout. **g** retracts the gear for simulator practice; the real aircraft’s cockpit control extended it only.

The mini-panel shows the **FUEL** and **OX** remaining as percentages of their respective tank capacities. Click **BAT** to toggle the battery master; the number is the bus voltage. The battery starts on and powers the attitude and directional gyros during the glide.

## Approach speeds

Open **Help → Aircraft Checklists → X-24B Glide & Landing** for the procedure and speed comparison. The 0–450 KIAS dial marks **A** (295 KIAS, steep approach), **G** (240 KIAS, gear extension reference), and **T** (190 KIAS, touchdown reference). These are practice cues rather than aircraft limits. The X-24B was air-launched, and the simulated lift model has no validated stall break, so the dial has no takeoff or stall marks.

| Event | Published X-24B | FlightGear, calm air at PHNL 08L |
| --- | --- | --- |
| Steep final | 290 KIAS peak on the first glide; 300 KIAS was the planned approach | 295 KIAS at preflare, at about 1,650 ft AGL |
| Gear extension | 240 KIAS on the first glide; not a maximum-extension speed | Commands at 267 and 245 KIAS; gear down by 258 and 237 KIAS, respectively |
| Touchdown | 164 KIAS on the first glide; 170–193 KCAS in the lakebed accuracy landings; 178 and 186 KCAS on concrete (flights 27 and 28) | 215.5 KIAS (219.4 KTAS) and 186.9 KIAS (192.5 KTAS); 177–190 KIAS in the earlier trials at 20% propellant |

Sources: J. G. Armstrong, [AFFTC-TR-76-11](https://archive.org/details/DTIC_ADB029224), pp. 39–41 (first glide and pattern), Fig. 38 (touchdown speeds), and pp. 81–82 (concrete-runway technique). Robert Hoey’s [*Testing Lifting Bodies at Edwards*, §7.4.4.2](https://aletro.org/learning_project_files/LBBOOK_updated_contacts.pdf) describes a preflare around 1,000 ft AGL, a shallow segment of about 3°, and a short final flare. Armstrong describes a roughly 1.5° segment close to the concrete runway. The simulator practice profile starts preflare higher. Historical KCAS includes air-data corrections and is not directly equivalent to either simulated KIAS or KTAS.

The scripted runs used the start above, calm wind, and 20% propellant (560 lb oxidizer and 500 lb fuel). Speed was sampled at preflare entry, gear command, and first main-wheel weight-on-wheels. Targeting 3° in the shallow segment produced the faster landing at 3.8 ft/s sink about 50 ft beyond the threshold. Targeting 1.8° produced the slower landing about 2,080 ft beyond the threshold, with a higher sink rate of 9.9 ft/s. The touchdown bug is an energy reference; the comparison shows why sink rate matters more than matching the bug.

## Rebuild

From this directory: `python3 -B ../utils/build_lifting_bodies.py x24b`. This regenerates `Models/airframe.ac` and `Models/airframe.xml`.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot. The original low-energy approach contacted at about 62 ft/s of sink. It started its flare too low and the test’s attempted fuel setting was overwritten; it was not a valid landing-weight comparison. The follow-up used a high-speed approach and a two-stage flare, following the technique described in [*Testing Lifting Bodies at Edwards*, §7.4.4.2](http://aletro.org/learning_project_files/LBBOOK_updated_contacts.pdf). FlightGear’s fuel properties verified the follow-up load of 560 lb oxidizer and 500 lb fuel at release.

On the ground the model supported weight on all three wheels, turned right in response to right nosewheel steering at 18 knots, and braked to below 1 knot. In flight, the gear position traversed between 0 and 1 and the wheel animation followed it.

The updated model’s scripted glide touched down on runway 08L at 177 knots indicated with 3.3 ft/s of sink. The powered trial verified five seconds of thrust, propellant use and cutoff, then touched down at 190 knots indicated with 4.0 ft/s of sink. Both slowed to below 3 knots groundspeed on the runway. The earlier X-24B model also managed a 5.7 ft/s contact when flown on a high-speed, two-stage approach: the approach profile, rather than the model change alone, accounts for most of the improvement over the original impact.

Further scripted glides on 08L checked weight and wind separately. With 40% propellant (2,120 lb) in calm air, touchdown was at 201 knots indicated and 4.6 ft/s of sink. At 20% propellant (1,060 lb), 10-knot crosswinds from either side gave touchdowns at 177 knots indicated and 3.3 ft/s of sink, 38–44 ft off centerline with about 4° of crab into the wind. All stayed on the runway and slowed below 3 knots groundspeed.

The calm-air rollouts from touchdown to below 3 knots were about 2,650 ft at 20% propellant and 3,230 ft at 40%, with aggressive scripted braking. At 20% propellant, limiting the brake command to 0.40 extended the rollout to about 4,990 ft. The Edwards tests used different braking techniques and surfaces; [Hoey, §7.5.2](http://aletro.org/learning_project_files/LBBOOK_updated_contacts.pdf) reports about 34% longer rollouts on concrete than on the lakebed for the same braking. These simulator runs do not establish that surface effect or historical stopping distances.

## Next steps

- [ ] Compare the canopy, strake outlines and livery with [NASA TM-113084](https://ntrs.nasa.gov/citations/19970027378) and photographs.
- [ ] Compare tire and brake behavior against matched Edwards conditions.
- [ ] Replace the borrowed instrumentation and legacy rocket with a verified X-24B fit.
