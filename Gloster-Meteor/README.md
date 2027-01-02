# Gloster Meteor F.3 and F.8 for FlightGear

Keep both variants in `Gloster-Meteor`. Add its parent directory to the
launcher's aircraft search path. Select **Gloster Meteor F.3** or its
**Gloster Meteor F.8** variant. The command-line IDs are `gloster-meteor`
and `meteor-f8`. Tested with FlightGear 2020.3.18.

Open **Help → Aircraft Checklists** for start, takeoff, landing, go-around
and shutdown. Ground starts have the parking brake set. Check both levers
at idle, press `s` once and wait about 20 seconds for both engines. `B`
toggles the brake; `b` applies the wheel brakes. `}` toggles engine power.
Airborne starts have both engines running.

| | F.3 | F.8 |
|---|---:|---:|
| ASI | tens of mph; inner scale above 280 mph | knots |
| Engines | Derwent I, 2 × 2,000 lbf | Derwent 8, 2 × 3,500 lbf |
| Idle / maximum rpm | 3,500 / 16,500 | 3,000 / 14,700 |
| Full internal fuel | 2,640 lb | 2,600 lb |
| Loaded with 170 lb pilot | 13,342 lb | 14,460 lb |
| Takeoff flap | one third | up |
| Begin easing the nose up | 100 mph | 80 kt |
| Final, full flap | 115 mph | 120 kt |

Use **Fuel and Payload** to check fuel. For a short F.3 circuit, start
with 600 lb per compartment: the trials report gives a 12,000 lb landing
limit, leaving 1,298 lb for fuel at the default fixed load and pilot weight.
Allow time for engine acceleration on either variant.
The F.8 gauge below the engine instruments shows total internal fuel in
imperial gallons. Full is 325 gal; keep 40 gal (320 lb) for a go-around.

## Assessment and changes

The FGAddon model's help, 13.09 m span and early engines identify an F.3
despite the F.8 figures in its flight-model header. The revised F.3 retains
the original exterior. YASim now uses fuselage fuel, revised loads, stall
and elevator behaviour, and dive brakes on `Ctrl+B`. The two variants use
separate YASim solutions, set files, help, panels and checklists. The F.8
uses different YASim channels for the flaps and ailerons: aileron input
otherwise overrides flap lift on the assembled wing. The F.3 still shares
these channels; its flap calibration needs a separate review.

The F.8 conversion extends the forward fuselage by 30 inches, moves the
cockpit and nose gear, clips the wings and reshapes the tail. The early
sliding hood has a metal rear section. The long, small-inlet nacelles have
revised ducts and jet pipes, with matching YASim bodies and exhaust effects.
Opposed dive brakes open above and below the centre section. Mesh length
and span are 13.58 × 11.33 m. The panel has new knots and fuel dials.
The outlines are estimates from the VZ547 drawing. The original seat,
cockpit layout and most fittings remain approximations. The shared
liveries include other marks; the default
uses Brett Harrison's RAF VZ413 paint. No external tanks, functioning
ejection seat or complete F.8 systems simulation are provided.

YASim supplies thrust and fuel flow. `Nasal/jet.nas` sequences starting,
gates the throttle, powers the gyros and estimates single-shaft rpm and
jet-pipe temperature. For diagnostics use `engines/engine[n]/jet-running`:
FlightGear 2020.3's YASim jet sets the generic `running` flag even at cutoff.
Fuel compartments are equal, at an assumed 8 lb per imperial gallon.
F.8 fixed weight includes an estimated 1,006 lb service load.

## Checks and sources

Scripted tests at PHNL 08R in calm air, full internal fuel: the F.3 cleared
the ground at about 117 mph after 560 m with a 7° pitch target. Easing the
F.8 nose up from 80 kt towards 9° gave liftoff at 117 kt after about 450 m.
These are individual simulator runs.
The F.3 lifts off faster than the roughly 105 mph reported in the trials.
In separate full-flap descents with 1,200 lb of fuel, both held within
3 kt of the checklist targets and climbed away on full power. In separate
landings, main-wheel contact occurred at 96 kt (F.3) and 104 kt (F.8).
An early flare caused prolonged float; keep the round-out low. Also checked
rollout, startup, cutoff, brake and flap controls, gear retraction, cockpit
instruments, canopy motion, exterior views and the checklist dialog.

In idle decelerations near 5,000 ft with 1,300 lb fuel, the F.8 reached
11° angle of attack as sink increased at about 99 KIAS clean, 101 KIAS with
dive brakes and 92 KIAS with full flap and gear down. Dempster reported
100, 102–103 and 92 kt. These are approximate stall cues: weight, pitch
control and the criterion for stall onset affect the comparison.

Both standalone YASim solves finish with a possible convergence warning,
also seen on the original F.3. Approach elevator is −0.24 (F.3) and −0.33
(F.8); calculated CG is 30% and 28% MAC. Cruise solve points are calibration
inputs. High-speed handling, single-engine limits and spins are unverified.
Use the checklists for simulation only.

- Emmanuel Baranger's FGAddon `Gloster-Meteor`, revision 20251120.
  Original credits: `Read-Me.txt`, `Models/Liveries/Readme.txt`; licence: `COPYING`.
- [Meteor III data card](https://www.wwiiaircraftperformance.org/meteor/meteor3ads.jpg)
  and [Central Fighter Establishment trials](https://www.wwiiaircraftperformance.org/meteor/Meteor-CFE.pdf).
- [Derek Dempster, *The Aeroplane*, 11 May 1951](https://www.key.aero/article/read-meteor-flight-test-1951):
  F.8 configuration, engine settings and handling.
- [Wingleader, Meteor F8 sample pages](https://wingleader.co.uk/wp-content/uploads/2024/11/MeteorF8samplepages.pdf):
  VZ547 three-view, early canopy and intake details.

Developers can regenerate the F.8 meshes, animation files and dials from the
F.3 assets with `python3 dev/meteor_f8.py` in the parent directory (Pillow
and DejaVu Sans Condensed Bold required). The generated assets are included.
