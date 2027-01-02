# Blackburn Buccaneer S.2

Royal Navy S.2 for FlightGear 2020.3.18. Keep `Blackburn-Buccaneer` intact
in an aircraft search directory. From that directory, run:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=buccaneer --airport=PHNL --runway=08R
```

Choose `buccaneer` for solo flight. `buccaneer-wingman` uses FlightGear's
formation scenario. `buccaneer-obs` is a multiplayer observer station with
no flight model of its own. Both players should use the same package.
Avoid loading another copy of the original Buccaneer under the same IDs.

## Flying the model

Open **Aircraft Checklists** for the nine phase cards. These speeds and
power settings are for the simulator at the stated loads. The default
departure carries full fuel. The approach cards assume about **4,100 lb**
indicated, roughly 32% in each main tank. Allow extra speed at higher weight.

| Control | Function |
| --- | --- |
| `s` / `S` | Start both Speys in sequence / close both LP fuel cocks. Start at idle. Airborne starts already have power. |
| `B` / `b` | Toggle parking brake / apply wheel brakes. The parking brake starts set on the ground. |
| `G` / `g` | Lower / raise undercarriage. |
| `[` / `{` | Increase / decrease wing flap one step. |
| `]` / `}` | Increase / decrease aileron droop and tail flap together. |
| `Ctrl-B`, `j` / `k` | Toggle the split tail airbrake, or step it in / out. |
| `t` / `T` | Hold `t` at the desired attitude, centre the stick and release. `T` clears trim on all axes. |
| `f` / `F`, `o` / `O` | Open / close canopy; raise / lower arrestor hook. |
| `=` | Fold / spread wings while stopped with parking brake set. On the wingman this selects formation; use the Buccaneer menu to fold. |
| `v`, `u` / `U`, `Ctrl-U` | Cycle to Instrument Panel View; raise / lower the pilot seat in Cockpit View; reset seat. |

Press `[` then `]` per step: **15/10/10**, **30/20/20**, **45/25/25**
degrees of flap, droop and tail flap. The first step is the normal unblown
runway setting. The second opens the boundary layer control (BLC) valves
with **Buccaneer → Automatic blowing** checked. Watch both pressure gauges
on the right coaming. Power supplies the air for lift; full airbrake lets
the engines stay spooled up on final. For a go-around, advance both
throttles and retract the brake together. Allow for the loss of lift as
droop comes off. For an unblown practice approach, disable automatic
blowing before configuring and check zero pressure.

The [panel](Previews/panel.jpg) reads IAS in tens of knots above the bar
and Mach below. The upper engine pair reads LP speed, the middle pair jet
pipe temperature in °C and the bottom pair HP speed. Speed is percent RPM;
the small hands resolve units. Port is on the left. The fuel dial reads
thousands of pounds, the flow gauge combined thousands of pounds per hour.
Allow about 35 seconds for the master reference to settle after starting.

## Comparison and changes

The [24 Squadron specifications](https://24sqnbuccaneers.org/bucc-specs/)
cover the South African S.50. The shared S.2 dimensions and Spey figures
are useful comparisons; this model has naval markings, hook, split brake,
folding outer wings, tandem seats, offset probe and high tail. It omits
the S.50 rocket installation. See also the [Buccaneer overview and
specifications](https://en.wikipedia.org/wiki/Blackburn_Buccaneer),
[Eye of the needle](https://www.key.aero/article/eye-needle) and crew
discussions of [blowing](https://www.pprune.org/aviation-history-nostalgia/619039-buccaneer-blc.html)
and [handling](https://www.pprune.org/military-aviation/71375-flying-buccaneer.html).
The handling accounts give context for a roughly 130 kt blown approach
and a 17–19 kt increase without blowing. They are not a weight schedule.

| Item | Reference | Model |
| --- | --- | --- |
| Length / span | 19.33 / 13.41 m | Original mesh 19.337 / 13.590 m. YASim span changed from 13.13 to 13.42 m. |
| Height | 4.95 m | Mesh vertical extent 5.64 m including extended gear. A loaded, pitched ground stance differs from this bounding box. |
| Wing area | 47.8 m² | YASim reports 31.77 m² for the exposed equivalent wing. The fuselage and lift calibration also contribute. |
| Empty / maximum takeoff | 29,980 / 62,000 lb | 30,000 / 62,000 lb; previously 36,000 lb empty. Two separate 200 lb crew loads. |
| Spey Mk 101 | 2 × 11,100 lbf | Previously 11,300 lbf each with both on the port control. Independent levers, fans, instruments, sounds and dry exhaust effects. |

The original exterior geometry and liveries remain. The new fascia replaces
an engineering drawing. The IAS and Mach strips, turn and slip indications,
standby attitude, pressure and engine instruments, fuel and brake displays
use live properties. The supplementary dials and labels are simulator aids.
The flight-instrument supply drives a 5 inHg equivalent for FlightGear's
standby gyro. The start sequence, oil flags, idle temperature and jet audio
are approximations. YASim still computes thrust and burn. The eight main
tanks hold 12,926 lb; the initial indication was 12,946 lb including the
two proportioners. The two 63 lb recuperators are separate.

## FlightGear checks

Scripted controls and keypresses, calm air, PHNL 08R and nearby airspace,
no stores. Ground rolls are distances to liftoff. Power figures are lever
positions. LP/HP and JPT are simulated indications, not operating limits.

| Test | Observed result |
| --- | --- |
| Start, taxi, stop | At idle about 57/58%, 300°C and 575 lb/h combined. At 75% port and idle starboard, about 6,700 versus 290 lbf during spool-up. After cutoff both indicated zero RPM; residual YASim thrust fell below 1 lbf per side. Restart and fuel freeze/resume checked. |
| Normal takeoff | About 43,500 lb, 15/10/10, full throttle. Rotate at 146 KIAS, off at 168–169 KIAS after 920–940 m. The original package lifted at 159 KIAS after 913 m with rotation commanded at 155. |
| Blown takeoff | Same load, 30/20/20, about 69 psi. Rotate at 139 KIAS, off at 142 after 703 m. Hold configuration to 170, then 15/10/10 and clean near 195. Early cleanup in a 125 kt rotation trial caused a sink back to 18 ft AGL. |
| Climb and level flight | Normal departure reached 241 KIAS at 987 ft AGL, 14.7° up and about 4,800 ft/min. Near 4,900 ft, 42% and 2.2° up held about 307 KIAS. Transferring stick to trim preserved elevator deflection. |
| Low level | Clean, full power, 572 KIAS and 580 kt groundspeed near 440 ft, slowly decelerating. The published clean maximum is 580 kt. This is a sampled pass near the calibration point. |
| Blown final | 45/25/25, wheels down, brake out, 60%, 80/83%, 445°C, 35 psi. At 132 KIAS, 1.9° up and 4.8° angle of attack, descent about 690 ft/min. |
| Go-around | Full power, brake in, aim 8° up. Positive climb within about 3 s, then gear up. Reduce to 15/10/10 at 160 KIAS, clean near 190. Climb rate briefly decreased as blowing decayed. |
| Landing | Idle near 25 ft AGL, ease to 4–5° up. Two runs touched at 120–121 KIAS, 550–570 m past the threshold. With 75% wheel brakes the aircraft slowed below 2 kt in another 640–660 m. |
| Unblown final | Same light load, full flap, droop and brake, both engines at 69%, 84/87%, 505°C. At 150 KIAS and 1.6° up, descent about 520 ft/min. Tested through go-around. |

The published comparison gives 175 kt in 1,128 m unblown and 144 kt in
914 m blown. Both simulated rolls are shorter. The reference loading and
rotation technique are uncertain. The clean, full-fuel deceleration test
reached 126 KIAS with nearly full aft stick before the nose dropped;
angle of attack peaked near 10°. This establishes no calibrated stall speed.

YASim solves at 580 kt / 200 ft clean and 132 kt / 5° with blown lift at
32% fuel. The approach solve uses idle and brake in to avoid carrying high
initial thrust into a parked start. Powered approach drag is distributed
between an equivalent tail brake and the wing as flap and brake deploy.
Both versions give a possible convergence warning. The revised solve
returns a result, with CG at 2% of the equivalent mean aerodynamic chord.
The model does not resolve individual blown jets, asymmetric lift loss or
a separate engine bleed penalty. Wing fold is visual and interlocked on
the ground. Carrier launches and arrests, live multiplayer, weapons, radar
operation, maximum-weight performance and range remain unverified.

## Origin

Based on [FGAddon Buccaneer](https://mirrors.ibiblio.org/flightgear/ftp/Aircraft-2020/Buccaneer.zip),
catalogue revision 20170612, MD5 `7597c445ee6cc0fdd90290ad1c1de67c`.
Original credits include Vivian Meazza, AJ MacLeod, Melchior Franz and
Anders Gidenstam. Preserve the upstream notices and terms. The archive
has no standalone licence file; the dual-control source carries its own
GPL v2 or later notice. Check asset permissions before redistribution.
