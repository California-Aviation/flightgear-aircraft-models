# Supermarine Swift FR.5

**Status: cockpit and exhaust update (0.3.0).** The hood meets the fuselage at the sills and tapers into a solid rear fairing. The shaped panel and coaming sit below the windscreen. Cycle **v** to **Instrument Panel View** for the flight instruments, Mach, fuel (hundreds of pounds), Avon speed, flap position, gear lights and reheat selection. The layout is representative; the side switches are decorative.

Pitch trim moves the whole tailplane visually through the [FR.5 Pilot’s Notes’](https://www.rafjever.org/swiftpic032.htm) normal ±4° range. Stick input moves the hinged elevator relative to it. YASim still models the combined pitch-control effect as an equivalent elevator; the extended trim range and boost/reversion modes are absent.

The jet starts running. With particles enabled, look aft for smoke as power rises. Above 93% throttle, reheat adds a longer flame and a low rumble. The update leaves the flight model unchanged.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The Swift took off, climbed, and landed straight ahead at 128 knots indicated with about 6 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed.

In a later right-hand circuit the Swift touched down at 118 knots indicated and 2.3 ft/s of sink, then rolled below 3 knots groundspeed on the runway.

## To do

- [ ] Check the camera window positions, windscreen and wing notch against [WK281 at Tangmere](https://tangmere-museum.org.uk/merston-hall).
- [x] Animate tailplane trim separately from the hinged elevator.
- [ ] Refine incidence-dependent pitch forces, gear doors and the cockpit layout.
- [ ] Validate pitch behaviour and the Avon’s dry/reheat performance, especially at altitude.
