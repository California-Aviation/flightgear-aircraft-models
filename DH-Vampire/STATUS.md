# de Havilland Vampire FB.5

**Status: airframe and cockpit iteration (0.3.0).** The pod has a lower, rounded nose and a tapered sliding hood with a separate windscreen frame. The nosewheel sits farther forward, and all three bays have smaller, skin-fitted doors. The mains fold outward and the nosewheel retracts aft.

The pod and hood follow [James Goulding’s WA432 drawings](https://warhistory.org/image/vampire-fb-mk5-wa432-aircraft-views), checked against [FB.5 walkaround photos](https://hedgehoghollow.com/ipms/walkarounds/vampire.html) and [gear-bay close-ups](https://aircraftinplastic.com/models/vampire-32/vampire-32-2.html). The bay dimensions and hinges are approximate; the model uses 3 seconds for nosewheel travel and 4.5 seconds for the mains.

The cockpit follows [Figure 2 of the FB.5/FB.9 Pilot’s Notes](https://www.rafjever.org/vamp5pic050.htm). It has a six-instrument flying panel with a 600-knot ASI, Mach, RPM and jet-pipe temperature gauges on the left, a compass repeater on the right, fuel and clock below centre, and flap and gear indications. Fuel is displayed as a combined quantity and temperature is estimated from the generic YASim jet.

## Engine start

By default the Goblin is running at launch. For an optional cold start, add `--prop:bool:/sim/vampire/cold-start=true` to a ground launch. Close the throttle and press **s** or click **START** on the right of the panel. The parking brake is set for the start; release it with **Shift+B** when ready to taxi. Air starts still launch with the engine running. The starter and fuel-cock systems are simplified.

The **Instrument Panel View** (in the **v** view cycle) shows the lower panel. In FlightGear 2020.3.18, the cold start held all three wheels on the runway and responded to throttle after spool-up. An airborne check retracted and extended all three wheels and confirmed the artificial horizon tracked pitch after gyro spin-up.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The Vampire took off, climbed to about 80 ft above the runway, and landed straight ahead at 101 knots indicated with about 8 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed.

In a later right-hand circuit the Vampire touched down at 102 knots indicated and 3.1 ft/s of sink, then rolled below 3 knots groundspeed on the runway.

## To do

- [ ] Verify gear stance and bay stations against airframe measurements.
- [x] Add recessed wheel wells and animate the gear doors and retraction cycle.
- [x] Refine the intake lips and boom junctions using [period FB.5 views](https://ferrymeadaero.org.nz/de-havilland-dh100-vampire-fb-5/).
- [ ] Check climb, approach and stall speeds against the Pilot’s Notes; add the remaining cockpit systems.
