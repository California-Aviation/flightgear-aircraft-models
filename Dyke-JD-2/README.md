# Dyke JD-2 Delta

FlightGear 2020.3 or later. Add the directory containing `Dyke-JD-2` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Dyke-JD-2 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Dyke-JD-2 --airport=PHNL --altitude=4500 --vc=90
```

## Controls

Open **Help → Aircraft Help** or press **?**. On the ground, leave mixture rich, close the throttle, and press **s** once. Release the parking brake with **Shift+B** when ready; hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **m / Shift+M** enriches / leans mixture.

**g / Shift+G** raises / lowers the tricycle gear. The three **GEAR DOWN** lamps indicate the three gear legs are fully extended. Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for rudder, and **Home / End** for nose-down / nose-up trim. **v / Shift+V** cycles views, including Instrument Panel and Rear Bench; **Ctrl+V** returns to the pilot view. The attitude and heading instruments run from the battery supply.

## Fidelity and limits

The double delta has a 180 hp Lycoming O-360, a centreline pilot seat and a three-place rear bench, as described in the [EAA design profile](https://www.eaa.org/eaa/aircraft-building/kits-and-plans/d---g/dyke-delta). The visual gear and covers are simplified; JSBSim models retractable wheel contacts and greater drag with gear down. Only the pilot contributes occupant mass. Wing folding and the cockpit's mechanical gear linkage are not modeled.

[Pilot-reported N1AW data](https://www.eaa.org/eaa/eaa-chapters/chaptergram-articles/2016-07-the-rest-of-the-story-dyke-delta-n1aw) include an 800 ft takeoff run and 166 kt true airspeed at 8,500 ft. That aircraft has a different propeller, equipment and weight. The simulator's takeoff distance, climb, cruise, and landing performance have not been calibrated to N1AW.

FlightGear 2020.3.18 checks on the revised aircraft at Honolulu covered cold start with **s**, takeoff and initial climb, and a complete gear-up / gear-down cycle.
