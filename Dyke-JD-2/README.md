# Dyke JD-2 Delta

FlightGear 2020.3 or later. Add the directory containing `Dyke-JD-2` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Dyke-JD-2 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Dyke-JD-2 --airport=PHNL --altitude=4500 --vc=90
```

## Controls

Open **Help → Aircraft Help** or press **?**. On the ground, leave mixture rich, close the throttle, and press **s** once. Release the parking brake with **Shift+B** when ready; hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **m / Shift+M** enriches / leans mixture.

**g / Shift+G** raises / lowers the tricycle gear. Allow four seconds for travel. The green lamps show full extension of the nose leg (top) and each main leg (below). The JD-2 uses elevons for pitch and roll and has no separate landing flaps. Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for rudder, and **Home / End** for nose-down / nose-up trim.

**Ctrl+V** returns to the forward pilot view. **v / Shift+V** cycles views, including Instrument Panel for a closer look at all the gauges and Rear Bench for the right passenger's view. The attitude, heading and turn instruments run from the battery. Click **BAT** to toggle the battery and **START** to start the engine. The stick, pedals, power controls and gear lever follow keyboard or joystick inputs.

## Fidelity and limits

The double delta has a 180 hp Lycoming O-360, a centreline pilot seat and a three-place rear bench, as described in the [EAA design profile](https://www.eaa.org/eaa/aircraft-building/kits-and-plans/d---g/dyke-delta). The [JD-2 three-view](https://commons.wikimedia.org/wiki/File:KN_Dyke_JD2_Delta_1964.jpg) and [EAA photos of N555A](https://inspire.eaa.org/2019/05/30/dyke-delta-donated-to-eaa-aviation-museum/) guided the planform, glazing, cowling and trim. Dimensions and panel layout are estimates; individual homebuilts vary.

JSBSim models retractable wheel contacts and greater drag with gear down. The nose leg swings aft and the mains fold inward. Gear paths, door sequencing and lever travel are approximations. Wing fold joints are visible but fixed. Only the pilot contributes occupant mass. The 72-inch fixed-pitch propeller uses an estimated inertia of 1.35 slug·ft² (30 lb at a 1.2 ft radius of gyration).

[Pilot-reported N1AW data](https://www.eaa.org/eaa/eaa-chapters/chaptergram-articles/2016-07-the-rest-of-the-story-dyke-delta-n1aw) include an 800 ft takeoff run and 166 kt true airspeed at 8,500 ft. That aircraft has a different propeller, equipment and weight. The simulator's takeoff distance, climb, cruise, and landing performance have not been calibrated to N1AW.

FlightGear 2020.3.18 checks at Honolulu covered both cockpit switches, cold start with **s**, takeoff, initial climb, a 4,500 ft / 90 kt airborne start, and full gear cycles. The airborne start failed during trim with the earlier 0.19 slug·ft² propeller inertia.
