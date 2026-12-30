# Gloster Javelin FAW.9

**Status: airbrake and crew iteration (0.2.0).** **Ctrl+B** cycles the four slotted inner-wing airbrake panels. They add drag and reduce lift through YASim’s spoiler model. The [Gloster servicing notes](https://scottbouch.com/rtfm/manufacturer/gloster/ssn/javelin/airframe/ssn-javelin-faw-airframe-s4.pdf#page=27) informed their layout; the angles, rate and aerodynamic effect are estimates. The navigator has a separate mass station and a view with basic navigation instruments.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. At 65% initial fuel, the Javelin took off, climbed, and landed straight ahead at 135 knots indicated with about 2 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed. The earlier full-fuel trial landed too far along the runway and overran.

In a later right-hand circuit the Javelin touched down at 140 knots indicated and 2.4 ft/s of sink, then rolled below 3 knots groundspeed on the runway.

## To do

- [ ] Check the outer leading-edge droop and tailplane proportions against the [IWM FAW.9 airframe](https://www.iwm.org.uk/collections/item/object/70000169).
- [x] Add the navigator station and functional upper and lower wing airbrakes.
- [ ] Refine the linked airbrake motion, build the dedicated navigator’s panel and model the undercarriage doors.
- [ ] Validate low-speed pitch and airbrake drag, followed by dry and reheat climb performance.
