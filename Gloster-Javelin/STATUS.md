# Gloster Javelin FAW.9

**Aircraft version 0.3.0 for FlightGear.** Two Sapphire Sa.7Rs, two crew and two ventral tanks. This represents an FAW.9 with no refuelling probe or underwing stores.

[Exterior](Previews/exterior.jpg) · [Pilot’s view](Previews/pilot.jpg) · [Panel close-up](Previews/panel.jpg) · [Navigator](Previews/navigator.jpg)

## V-speeds and normal checks

Open **Help → Aircraft Checklists** for the [three-page checklist](checklists.xml). Use **v** to cycle through the views. The navigator’s card and the two yellow marks on the ASI (115 and 145) refer to the lighter load. The pilot’s **Instrument Panel View** shows the lower controls and fuel gauge.

**Simulator estimates in knots indicated (KIAS).** These are practice targets for this model in calm air. No authoritative FAW.9 Pilot’s Notes speed schedule was verified. Use the column nearest the current weight. FlightGear may start full. To reproduce the lighter load, launch from the aircraft search directory with:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Gloster-Javelin --prop:/sim/fuel-fraction=0.65
```

| Phase | 35,900 lb (65%) | 40,000 lb (full) |
| --- | ---: | ---: |
| VR, begin gentle rotation, half flap | 115 | 115 |
| VLOF, approximate lift-off | 140 | 147 |
| Initial climb, accelerate to clean up | 160–170 | 170–180 |
| VAPP, final approach | 150 | 160 |
| VREF, threshold target, full flap | 145 | 153 |
| Main-wheel touchdown | 135–140 | 140–145 |
| VS1, clean, approximate | 135 | untested |
| VS0, gear down and full flap, approximate | 120 | untested |

VS1 and VS0 mark the onset of rapid sink in idle decelerations at about 5,700 ft. Angle of attack rose through 16° and the aircraft continued sinking under sustained back pressure. These are approximate cues from a dynamic test. A steady 1 g stall, VFE, VLO, VLE, VNE and engine-out speeds remain unverified.

The three undercarriage indicators show green when down, red in transit and dark when up. The amber indicators below the flight instruments show extended airbrakes and reheat commands. The vertical speed and fuel dials read thousands of ft/min and thousands of lb respectively.

1. **Start.** The default is engines running. For a cold ground start add `--prop:bool:/sim/javelin/cold-start=true`. Set the parking brake (**Shift+B** toggles it), check fuel, close both throttles and tap **s** or click **START**. Keep both throttles closed for 18 seconds. Check for two idle RPM indications, three green gear lamps and settled attitude and heading gyros before taxiing.
2. **Takeoff.** Use a long dry runway. Set half flap (**]** once, indicated 20°), airbrakes in and initial pitch trim −0.24 (about 2.4 on the UP side of the dial). Release brakes, use full dry thrust and ease the nose up towards 8–9° from VR. At positive climb retract the gear (**g**), then the flaps (**[**) near 170 KIAS. Retrim nose down as speed increases.
3. **Climb.** Accelerate through 200 KIAS clean. Full dry thrust is available at 93% throttle. The last 7% commands reheat at or above 20,000 ft. Watch the Machmeter. Published level speeds are 610 kt at sea level and Mach 0.93 at height.
4. **Approach.** **Ctrl+B** toggles the airbrakes. Stow them before final. For practice, slow below 200 KIAS before lowering gear (**G**) and selecting half flap. Check three greens. Select full flap (40°), retrim and stabilise at VAPP. Use power to control sink. Around 48% throttle at the lighter load or 54% at full fuel gave a roughly 3° descent near VREF.
5. **Landing.** Ease off power and flare gently. Lower the nose after the mains touch, then brake (**b**). For a go-around apply full dry thrust, arrest the sink, select half flap and retract the gear in positive climb. Clear of the runway, retract flaps and airbrakes; park with brakes set.

## Reference comparison

- [FAW.9 plan, photographs and variant table](https://www.thunder-and-lightnings.co.uk/javelin/history.php) and [second three-view](https://commons.wikimedia.org/wiki/File:Gloster_Javelin_3-view_line_drawing.svg): the previous broad nose, short outer wing and oversized T-tail distorted the outline. The revised model has a tapered black radome, separate intake lips and ducts, swept outer panels with drooped leading edges, vortex generators, rounded tips, twin jet pipes and a smaller moving tailplane. The YASim wing area changed from 90.25 to 86.11 m² (927 ft²); tail span from 6.56 to 5.10 m.
- [RAF Seletar & Tengah Association](https://www.rafseletarandtengah.org.uk/raf-tengah/aircraft-based-at-raf-tengah/gloster-javelin/) gives a 52 ft span, 56 ft 4 in length and 16 ft height. The model uses 15.85 m span, 17.30 m length and about 5.10 m height with legs extended. References differ: the variant table gives 52 ft 10 in span, 56 ft 3 in length and 43,165 lb maximum takeoff weight. The model uses that weight and 28,036 lb empty. The revised single fuel group represents 950 Imperial gallons internal plus two 250-gallon tanks at an assumed 8 lb/gal, or 11,600 lb versus 8,900 previously.
- [Walkaround photographs](https://www.thunder-and-lightnings.co.uk/javelin/walkaround.php), including [FAW.9 XH903](https://www.thunder-and-lightnings.co.uk/javelin/full/kem97215.jpg) and [FAW.5 XA699](https://www.thunder-and-lightnings.co.uk/javelin/full/cov99508.jpg), informed the pilot’s blind-flying group, sight, port control box, twin throttles and side consoles. The former high rectangular panel obscured the runway. The new coaming sits about 21° below the pilot’s eye line. The [Gloster electrical notes, p. 3](https://scottbouch.com/rtfm/manufacturer/gloster/ssn/javelin/electrical/ssn-javelin-faw-electrical-s1.pdf#page=3) informed the navigator’s raised centre stack, side panels and plotting shelf.
- Gloster servicing notes on the [hoods](https://scottbouch.com/rtfm/manufacturer/gloster/ssn/javelin/airframe/ssn-javelin-faw-airframe-s6.pdf), [undercarriage](https://scottbouch.com/rtfm/manufacturer/gloster/ssn/javelin/airframe/ssn-javelin-faw-airframe-s9.pdf) and [airbrakes, p. 27](https://scottbouch.com/rtfm/manufacturer/gloster/ssn/javelin/airframe/ssn-javelin-faw-airframe-s4.pdf#page=27) guided the framed tandem glazing, inward-folding mains, aft-folding nose leg and sliding, rotating upper and lower brakes. The wheels now have rounded tread, recessed rims and fasteners; the legs have forks, braces, oleos, wells and doors.

## Flight checks and limitations

FlightGear 2020.3.18, calm air, Honolulu 08R, two 170 lb crew, scripted controls. Distances integrate groundspeed from brake release or touchdown. The straight-ahead landing tests used a short hop on the same runway and 65% wheel braking after nose-wheel contact.

| Test | Result |
| --- | --- |
| Half-flap takeoff, 65% fuel | 139.4 KIAS after 1,749 ft. The earlier aircraft lifted at 143.1 KIAS after 1,499 ft with less fuel mass and reheat available. |
| Half-flap takeoff, full fuel | About 147 KIAS after 2,210 ft. |
| Separate stabilised approaches | 145.0 and 152.7 KIAS at 12.6 ft/s sink, lighter and heavier loads respectively. |
| Touchdown and rollout, 65% fuel | Two trials at 136.4 and 136.7 KIAS, 1.9 and 0.4 ft/s sink at first sampled main contact; about 3,110–3,125 ft to below 3 kt. |
| Touchdown and rollout, full fuel | 143.1 KIAS, 2.1 ft/s sink at first sampled main contact; about 3,390 ft to below 3 kt. |
| Dry, clean, near sea level | 599 KIAS at 498 ft after 100 s, still accelerating slowly; pitch near 0° versus −3.4° in the earlier low-level trial. |
| Reheat, clean, at height | Mach 0.931 at 25,754 ft after 100 s. Before adding drag rise the model passed Mach 1 in near-level flight. |

Verified the default running start, cold **s** sequence, both gyro spins, cockpit views, gear, flap and airbrake cycling, and the three-page checklist dialog. Air starts from 200 KIAS select gear up and estimate pitch trim when the original takeoff trim is still set. The earlier circuit trials belong to version 0.2.0.

YASim still reports its earlier “possible convergence problem” warning. The revised mass distribution moved the calculated CG from 41% to 28% MAC, inside the solver’s suggested range, and reduced approach elevator demand from −0.715 to −0.401. The ballast represents equipment distribution within the empty mass. Above Mach 0.914 an empirical drag rise uses YASim’s SLAT drag multiplier with zero change to stall angle. The aircraft has fixed leading edges.

The instrument grouping and scales are approximate. The flight instruments include stock FlightGear units. The scope, sight, radio and most switches are decorative. YASim keeps the jets at idle during the simulated liquid-fuel start; the script gates throttle, indicated RPM, temperature, sound and gyro power. Jet temperature follows YASim and reads near ambient at idle. The 20,000 ft reheat inhibit approximates the reported low-altitude thrust penalty. Fuel transfer, starter failures, radar, weapons and ejection are outside this model. The canopy is fixed. Door linkages, brake drag and high-angle-of-attack behaviour still need comparison with flight-test data.
