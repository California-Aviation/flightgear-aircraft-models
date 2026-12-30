# English Electric / BAC Lightning F.6

**Status: slab tail and fuel iteration (0.2.0).** The horizontal tail now moves as two complete slabs under pitch and trim commands. YASim still uses an equivalent elevator model for the pitch force. The belly tank is a separate fuel group carrying 4,280 lb of the 10,008 lb total, based on 535 of 1,251 Imperial gallons in the [F.6 aircrew manual](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/10/03-05-06/15a/to-al2/ap101b-1003-5-6-15a-p1-c5.pdf). Transfer logic and optional overwing tanks are absent.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The Lightning took off, climbed, and landed straight ahead at 136 knots indicated with about 5 ft/s of sink. It slowed to below 3 knots groundspeed on the runway, with only about 120 ft of runway left.

In a later right-hand circuit the Lightning landed at 143 knots indicated and rolled below 3 knots groundspeed with about 6,100 ft of runway remaining. First contact was 74 ft from centerline, with 11.8 ft/s of sink before contact. An earlier circuit reached the pavement edge at first contact, so repeatability of the final approach and flare still needs work.

## To do

- [ ] Check the wing crank, intake, ventral tank and tailpipes against [XR770 at RAF Manston](https://rafmanston.co.uk/english-electric-lightning).
- [x] Animate the slab tail and separate the ventral and wing fuel groups.
- [ ] Refine the cockpit and model the gear doors and braking parachute.
- [ ] Check approach trim, validate slab-tail pitch forces and tune dry/reheat climb. The FDM has no validated supersonic envelope.
