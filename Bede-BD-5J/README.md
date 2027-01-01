# Bede BD-5J Microjet

![BD-5J in FlightGear](thumbnail.jpg)

From the parent directory, run:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Bede-BD-5J --airport=PHNL --runway=08R
```

## Flying the model

Use **Help → Aircraft Checklists** for the three flight phases. Press **s** once
at idle. Allow about 25 seconds for the turbojet to reach 52% N2. Press **]**
once for half flap. Advance to full power, wait for 100% N2 and release the
parking brake with **Shift+B**. Use a long runway and start easing the nose up
at 75 KCAS. Retract the gear with **g** and raise the flaps with **[** at 95 KCAS.
Climb at 140 KCAS. Use small pitch inputs as speed builds.

Below 110 KCAS use **Shift+G** for gear down and **]** twice for full flap.
Try 66% throttle on a 3° final at 85 KCAS. Allow for spool lag. The pilot sits
very low: keep flying down to the runway before flaring. Hold **b** for brakes.
**Shift+S** cuts fuel. **v** cycles views, including a close-up of the panel.

The directional gyro sits between the attitude indicator and altimeter.
Amber lamps go out as the gyros spin up on battery power. Compare the
directional gyro with the digital magnetic heading (HDG). The three-pointer
altimeter and ALT FT use the same pressure setting. Adjust it in inches
of mercury with the altimeter knob. At the starting
weight, the white flap range (58–110 KCAS) overlaps the green normal
operating range (66–245 KCAS).

## Reference configuration and tests

This represents a 17 ft wing aircraft with a 220 lbf Microturbo TRS-18, a 425 lb
empty weight, a 180 lb pilot and 201 lb of fuel. The simulation starts at 806 lb.
Individual homebuilts varied considerably.

| Quantity | Published | Model |
| --- | ---: | ---: |
| Span / length | 5.18 / 4.05 m | 5.18 / 4.05 m, excluding pitot |
| Maximum level speed near sea level | 330 mph | 287 KCAS (330 mph) |
| Initial climb | 2,400 ft/min | about 2,500 ft/min at 141 KCAS |
| Clean / full-flap stall | 81 / 71 mph | estimated 66 / 58 KCAS at 806 lb |
| Takeoff roll | 335 m | about 460 m to clear the ground |
| Landing roll | 244 m | about 220 m with 65% braking |

The model figures come from standalone JSBSim runs near sea level, except for
stall speeds calculated from the lift curve. FlightGear 2020.3 tests covered
starting, takeoff, retraction and shutdown. A separate 145 kt air start at
3,000 ft confirmed that the engine ran, the gear retracted and **Shift+G**
extended it. Adjust throttle and trim promptly to level off. The published loaded weight is
910 lb; the reference performance lacks a matching test loading and procedure.
The flight model uses estimated aerodynamic coefficients, combined wing fuel
at the CG and a simplified turbine. JSBSim's minimum turbine fuel flow is high
for this engine, so range and endurance are unreliable. The hybrid panel,
paint scheme and control limits are for simulator use only.

## Provenance

[David Eyre’s BD-5J entry](https://aeropedia.com.au/content/bede-bd-5j-jet/)
supplied the reference figures and a side photograph. [Rob de Bie’s BD-5
research](https://robdebie.nl/models/bd5.htm) supplied a cutaway, planform
references and the 37.8 ft² jet wing area. [AOPA’s interview with Bob
Bishop](https://aopa.org/news-and-media/all-news/2012/november/20/james-bond-jet-takes-on-u-s-air-force-mission)
describes the low seating position and standard 30 US gal fuel capacity.

California Aviation developed this package with AI assistance in 2026. Run
`python3 -B dev/build_bd5j.py` from the development tree to regenerate the
AC3D model, animations, artwork, JSBSim files, controls and checklists. It
uses `light_aircraft.py`, the project's shared geometry and research aircraft
aerodynamics helpers, Pillow and DejaVu Sans Bold. FlightGear supplies the
attitude indicator, directional gyro, altimeter, generic electrics, display font,
jet and wind sounds.
The thumbnail is a cropped FlightGear screenshot. No reference photographs,
drawings, fonts or sound samples are bundled.

## License

California Aviation licenses its original package files, documentation and
contributions to the thumbnail under the [GNU General Public License, version
3 only](COPYING), without warranty. Third-party sources, FlightGear assets
and scenery retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
