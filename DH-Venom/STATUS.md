# de Havilland Venom FB.4

**Visual reference: RAF Venom FB.4 WR540.** The [FB.4 three-view](https://commons.wikimedia.org/wiki/File:De_Havilland_Venom_FB.4_three-view_silhouette.png), [FB.4 variant drawings](https://warplanedata.com/venom_f.html) and [WR540 at Ringway in March 1956](https://commons.wikimedia.org/wiki/File:DH.112_Venom_FB4_WR540_Ringway_25.03.56_edited-2.jpg) guided the thinner swept-leading-edge wing, wheel blisters, rounded fins, outboard tailplane tips and bullet fairings. The model has a reshaped nose and framed canopy, recessed intakes and jet pipe, and animated landing-gear doors and wells. The grey/green camouflage is an approximation; the Ringway photo is monochrome. The model depicts the tip-tank-only fit.

The visual model measures about 10.06 m long and 12.70 m across the tanks, with 25.74 m² of wing planform versus [25.92 m² published](https://aeropedia.com.au/content/de-havilland-dh-112-venom). Each tip tank carries 624 lb, based on the [FB.4 Pilot’s Notes](https://scottbouch.com/rtfm/uk/sequential/ap/4335/d/pn/ed1/ap4335d-pn-ed1-p1.pdf) figure of 78 Imperial gallons per tip at 8 lb/gal. Transfer and jettison are not simulated.

The cockpit follows [Figure 2 in A.P. 4335D–P.N.](https://scottbouch.com/rtfm/uk/sequential/ap/4335/d/pn/ed2/al2/ap4335d-pn-ed2-al2-p8.pdf): six primary flight instruments (including a 600-knot ASI and an inverter-powered artificial horizon), engine and flap gauges to the left, internal fuel and an accelerometer to the right, and three undercarriage lights. Engine temperatures are approximate. The **Instrument Panel View** (in the **v** view cycle) shows the lower panel.

Regenerate from the aircraft collection directory with `python3 -B dev/build_early_raf.py DH-Venom`.

The rebuilt model was checked in FlightGear 2020.3.18 over Honolulu: the panel clears the canopy, all three gear assemblies and their doors complete a cycle, and the flaps, ailerons, elevator and rudders respond to the controls.

## Full-flight trial

With the revised model in FlightGear 2020.3.18 at Honolulu 08R, a scripted takeoff with one step of flap reached 1,040 ft AGL at 210 knots indicated, climbing at about 4,070 ft/min with gear and flaps up. A separate climb flown from the powered attitude indication went from 5,000 ft to 8,410 ft in 58 seconds.

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. The Venom took off, climbed to about 90 ft above the runway, and landed straight ahead at 114 knots indicated with about 7 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed.

In a later right-hand circuit the Venom touched down at 115 knots indicated and 1.7 ft/s of sink, then rolled below 3 knots groundspeed on the runway.

These are earlier handling checks, not a verification of the published maximum speed or initial climb rate. The visual revision preserves the existing YASim flight model, which uses the [BAE Heritage](https://heritage.baesystems.com/page/de-havilland-dh-112-venom-sea-venom) Ghost 105 rating. The RAF FB.4 Pilot’s Notes (A.P. 4335D–P.N., paragraph 1) name the Ghost Mk. 103.

## To do

- [x] Compare the FB.4 wing and fin tips with drawings and the period photo of WR540.
- [x] Separate the main and tip-tank fuel and size the tip tanks from the pilot’s notes.
- [ ] Resolve the Ghost 103 versus 105 documentation discrepancy before retuning performance.
- [ ] Model tip-tank transfer; compare roll and approach with the tip tanks full and empty.
