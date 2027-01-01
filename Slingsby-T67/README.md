# Slingsby T67M260 Firefly and T67A

![T67M260 in FlightGear](thumbnail.jpg) ![T67A in FlightGear](T67A.jpg)

Keep both variants in the `Slingsby-T67` directory. From its parent,
launch either aircraft:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Slingsby-T67M260 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Slingsby-T67A --airport=PHNL --runway=08R
```

| Feature | T67M260 | T67A |
| --- | --- | --- |
| Airframe represented | Glass fibre, post-Mod M605 | Wood |
| Pilot / canopy | Right / separate windscreen | Left / one-piece hood |
| Lycoming | AEIO-540-D4A5, 260 hp | O-235-L2A, 118 hp |
| Hoffmann propeller | Three blades, constant speed, 1.80 m | Two blades, fixed pitch, 1.78 m |
| Length / span | 7.54 / 10.60 m | 7.37 / 10.60 m |
| Usable fuel | 157.4 L in two wing tanks | 79 L ahead of the panel |
| Empty / maximum mass | 794 / 1,157 kg | 518 / 750 kg |
| Flap limits, takeoff / full | 120 / 98 KIAS | 92 / 92 KIAS |
| VNE | 195 KIAS | 138 KIAS |

## Flying in FlightGear

Use **Help → Aircraft Checklists** for simulator power settings. Press
**v** to cycle through views, including the second seat and an enlarged
instrument panel. The top row has airspeed, attitude, a three-pointer
altimeter and engine RPM. Below it are the turn coordinator with slip/skid
ball, directional gyro and vertical speed indicator (ft/min). The digital
strip gives instantaneous vertical speed; the pressure-driven VSI lags it.
On airborne starts in FlightGear 2020.3 the VSI can initially read full
climb as its case pressure equalises. Use the digital FPM reading until
the needle settles (about 25 seconds at 5,200 ft).

Set local pressure in inches of mercury with the altimeter knob. The long
hand reads hundreds of feet, the short hand thousands and the small marker
tens of thousands. ALT FT shows the same indicated altitude. The T67A repeats RPM
digitally for setting power with its fixed-pitch propeller. The M260 shows
manifold pressure in that position.

The stack across the cockpit repeats active and standby COM1, COM2 and NAV1
frequencies. Tune them through FlightGear's radio dialog.

1. Toggle the canopy with **j** while parked. Close it, then tap **s** once
   to select both magnetos, rich mixture, 14% throttle and fine pitch where
   fitted. The starter disengages automatically.
2. Press **]** once for takeoff flap (50%). Advance to full power and
   release the parking brake with **Shift+B**. Use rudder for steering.
   On the M260, **n** raises governed RPM and **Shift+N** lowers it.
3. Use the speeds below with one 80 kg pilot and full tanks. Ease back
   at rotation, then lower the nose enough to accelerate. Retract the flaps
   with **[**. Trim for the climb and again after levelling off.
4. Below the flap limits, press **]** twice from clean for full flap.
   Use fine pitch on the M260. Adjust power for the descent, close the
   throttle in the flare and hold off. Use **b** to brake, **Shift+B** to
   park and **Shift+S** to cut the ignition.

| Phase, near sea level | T67M260 | T67A |
| --- | --- | --- |
| Rotate / retract flaps | 55 / 70 KIAS | 48 / 63 KIAS |
| Climb, full throttle | 90 KIAS, 2,700 RPM | 75 KIAS, about 2,400 RPM |
| Cruise | 140 KIAS, 65%, 2,700 RPM | 95 KIAS, 67%, 2,350 RPM |
| Final, full flap | 70 KIAS, 9%, about 2,700 RPM | 60 KIAS, 50%, about 1,900 RPM |

The simulated M260 needs unusually low throttle and manifold pressure on
final. The governor can maintain high RPM even with low power. For an
airborne start, allow altitude for trim changes and gyro spin-up.

## Performance and limits

Both YASim wings span 10.60 m with 12.59 m² area (CAA: 12.60 m²). The
table gives steady, sea-level YASim estimates with full usable fuel at
0.72 kg/L and either one or two 80 kg occupants. The maximum speeds are
calibration targets. The stall estimates are the lowest speeds found for
steady longitudinal trim at idle, sampled every half knot. The white and
green airspeed arcs begin near the full-flap and clean dual estimates.

| Model | Mass, kg | Maximum, kt | Best climb, ft/min | Clean / full flap stall, kt |
| --- | ---: | ---: | ---: | ---: |
| T67M260 solo | 987 | 152.5 | 1,533 | 59.5 / 52.5 |
| T67M260 dual | 1,067 | 152 | 1,378 | 62 / 54.5 |
| T67A solo | 655 | 112.5 | 919 | 51 / 45 |
| T67A dual | 735 | 111.5 | 769 | 54 / 47.5 |

Published T67M260/T-3A figures are 152 kt maximum, 54 kt with flaps
and 1,380 ft/min climb. Test weights may differ. The 794 kg empty mass
also comes from that family. The T67A empty mass and performance targets
are estimates. For comparison, the heavier, similarly powered T67B is
listed at 115 kt maximum, 46 kt stall and 660 ft/min climb.

FlightGear 2020.3.18 tests at PHNL covered startup, takeoff, climb,
full-flap approach, touchdown, braking and ignition cutoff. Both models
took roughly 480 m to reach 50 ft above their initial height in calm air,
integrating groundspeed with the solo settings above. Only the M260
responds to propeller RPM commands. Use the weight and fuel dialog to load
the second seat. Crew loads act on the centreline; the solver estimates
inertia and trim from simplified mass distributions.

The default M260 exceeds the 975 kg threshold for the +6/−3 g envelope.
With the default pilot, use 130 L or less for margin below that threshold.
The T67A aerobatic weight limit is 720 kg. Consult the CAA specification
for the conditions and other limits. The models do not enforce g limits,
simulate structural failure or reproduce the fuel and oil systems under
negative g. Spin entry, developed spins and recovery are unvalidated.
The cockpit, paint, airfoil sections, strakes and gear are approximations.
The panel combines analogue instruments and digital readouts for legibility.
These models are for simulation only.

## References and regeneration

- [UK CAA, UK.SAS.A.0001, issue 01](https://www.caa.co.uk/Documents/Download/3943/d2436633-6cee-499d-8516-ea10724ae4ad/3228),
  variants 1 and 7: dimensions, engines, propellers, weights, capacities
  and limitations.
- [Cranfield T67M260 cockpit, Fig. 2](https://www.icas.org/icas_archive/icas2024/data/papers/icas2024_0140_paper.pdf):
  analogue panel reference. The three-pointer altimeter is a simulation choice.
- [Jane's T67 description](https://janes.migavia.com/gbr/slingsby/t67.html):
  wing geometry, tail, controls, gear and equipment.
- [Slingsby T67 Firefly](https://en.wikipedia.org/wiki/Slingsby_T67_Firefly):
  variant history, photographs and T-3A specifications.
- [Airforce Technology](https://www.airforce-technology.com/projects/t-67-trainer/):
  260 hp trainer performance. [Aeropedia](https://aeropedia.com.au/content/slingsby-t-67-firefly/):
  related T67B performance.

Run `python3 -B dev/build_t67.py` from the development tree to regenerate
both meshes, panel and marking textures, animations, flight models, Nasal,
systems, sound definitions and checklists. This uses the shared Python
helpers, Pillow and DejaVu Sans Bold. The thumbnails are cropped FlightGear
screenshots. FlightGear supplies the standard flight instruments, generic
electrics, display font and sounds. No reference photographs or sound samples
are bundled.

## License

California Aviation licenses its original package files, documentation and
contributions to the thumbnails under the [GNU General Public License,
version 3 only](COPYING), without warranty. Third-party sources, FlightGear
assets and scenery retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
