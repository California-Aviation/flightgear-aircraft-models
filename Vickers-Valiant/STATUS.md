# Vickers Valiant B.1

**Status: production B.1 airframe and flight deck (0.3.0).** The exterior uses the [B.1 three-view](https://www.aviastar.org/air/england/vickers_valiant.php) and [XD818 walkaround](https://www.thunder-and-lightnings.co.uk/valiant/walkaround.php) as references. The visual model is 34.85 m across with a 32.99 m fuselage and about 219.9 m² of projected wing area. It has a compound-swept wing, divided wing-root intakes, recessed Avon jetpipes, faceted glazing, a lower fin and a mid-fin tailplane. The wheel wells and retracting forked main gear are represented visually. The white finish and markings are representative of a service Valiant.

The pilot and copilot panels, upper warning panel and shared engine stack follow the [XD875 cockpit photos](https://www.thunder-and-lightnings.co.uk/valiant/walkaround.php) and [Valiant Mk.1 Pilot’s Notes, AP 4377A–PN](https://scottbouch.com/rtfm/uk/sequential/ap/4377/a/pn/al12/ap4377a-pn-al12-p1.pdf). Both flying stations use working FlightGear instruments and an electrically supplied attitude/heading system. The engine stack shows four sets of RPM, jetpipe temperature and estimated oil pressure, plus flap, fuel and undercarriage indications. Select **Flight Deck** from FlightGear’s view menu to see both panels and the centre pedestal. The flap keys retain their three-position selector, with 58° full travel in 38 seconds (Pilot’s Notes, para. 57).

The aircraft normally loads with its engines running. For a ground cold start, launch with `--prop:bool:/sim/valiant/cold-start=true`, close all four throttles, and press **s** or the red **START** button on the upper panel. The four engines start in sequence over about 36 seconds. This is a simplified start; in the real aircraft the pilot selected and started each engine separately.

There are five crew mass stations and 53,936 lb of normal internal fuel at 8 lb per Imperial gallon, representing the [technical table’s 6,742 Imperial gallons](https://scottbouch.com/rtfm/uk/sequential/ap/4377/a/v1/b2/al76/ap4377a-v1-b2-al76-0.pdf). Individual group capacities and arms are estimates. Transfer logic and auxiliary tanks are absent.

The mesh and its animation XML can be rebuilt from the repository root with `python3 dev/valiant_mesh.py`.

## FlightGear 2020.3.18 verification

Checked both cockpit views, both start controls, independent engine indications, flap travel and the undercarriage indications. During climb, indicated attitude and heading tracked simulated pitch and magnetic heading.

A scripted, calm-air takeoff on Honolulu 08R with half flap and 42% fuel (about 99,400 lb gross) reached 50 ft above its start height at about 168 KIAS and 5,500 ft after brake release, following an uneven rotation. This is a functional takeoff check. The result does not reproduce the published 4,700 ft to 50 ft at 140,000 lb, and the weight and rotation technique differ from the reference test.

## Earlier full-flight trials (0.2.0)

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. At 42% initial fuel, the Valiant took off, climbed, and landed straight ahead at 130 knots indicated with about 10 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed. An earlier full-fuel run overran the runway; this trial does not establish a full-fuel landing distance.

A right-hand circuit at 42% initial fuel reached 25 ft above the runway about 3,660 ft past the threshold on departure. It returned at 128 knots indicated and 4.6 ft/s of sink, then rolled below 3 knots groundspeed with about 4,360 ft remaining. At full initial fuel it took about 6,900–7,200 ft to reach the same departure height in the first two circuits. The lighter aircraft’s approach-speed setting produced an undershoot at full fuel; raising it to 172 knots throughout final produced an airborne overrun.

The successful full-fuel circuit started with about 53,940 lb of fuel. On a longer pattern, the pilot used a higher speed on outer final, slowed on short final, and corrected the centerline earlier. Touchdown was at 142 knots indicated with 7.8 ft/s of sink and 53 ft off centerline. The Valiant rolled below 3 knots groundspeed with about 6,110 ft remaining. The touchdown point differed from the lighter run, so the distances remaining do not compare braking at the two weights.

## To do

- [ ] Detail the rear crew compartment and the individual tank, electrical and engine instruments.
- [ ] Replace the 242 m² single-section YASim wing with a calibrated compound planform. The current solver still reports a convergence warning and an aft CG beyond its suggested range.
- [ ] Verify tank allocations against the [fuel system notes](https://scottbouch.com/rtfm/uk/sequential/ap/4377/a/pn/al12/ap4377a-pn-al12-p1.pdf), and check climb, speed, stall and landing across weights. [Aircraft Profile No. 66](https://www.gruppofalchi.com/files/Profile-Publications-Aircraft-066---Vickers-Valiant.pdf) gives 3,600 ft to lift-off and 4,700 ft to 50 ft at 140,000 lb, about 4,000 ft/min initial climb at that weight, and 94 mph (82 kt) stall at 90,000 lb with 55° flap.
