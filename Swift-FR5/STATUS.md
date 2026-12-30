# Supermarine Swift FR.5

**Status: tailplane and cockpit iteration (0.2.0).** Pitch trim moves the whole tailplane visually through the [FR.5 Pilot’s Notes’](https://www.rafjever.org/swiftpic032.htm) normal ±4° range. Stick input moves the hinged elevator relative to it. YASim still models the combined pitch-control effect as an equivalent elevator; the extended trim range and boost/reversion modes are absent. The pilot panel gains heading and vertical-speed instruments.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The Swift took off, climbed, and landed straight ahead at 128 knots indicated with about 6 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed.

In a later right-hand circuit the Swift touched down at 118 knots indicated and 2.3 ft/s of sink, then rolled below 3 knots groundspeed on the runway.

## To do

- [ ] Check the camera window positions, windscreen and wing notch against [WK281 at Tangmere](https://tangmere-museum.org.uk/merston-hall).
- [x] Animate tailplane trim separately from the hinged elevator.
- [ ] Refine incidence-dependent pitch forces, gear doors and the cockpit layout.
- [ ] Validate pitch behaviour and the Avon’s dry/reheat performance, especially at altitude.
