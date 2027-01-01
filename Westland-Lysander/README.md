# Westland Lysander Mk III

![Lysander in FlightGear](thumbnail.jpg)

From the parent directory, run:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Westland-Lysander --airport=PHNL --runway=08R
```

## Flying the model

Use **Help → Aircraft Checklists** for the three flight phases. **v** cycles
views, including an enlarged instrument panel. The top row shows airspeed,
attitude, vertical speed and engine RPM. The lower row has the three-pointer
altimeter, directional gyro, flap position and fuel quantity in pounds.
Set local pressure in inches of mercury with the altimeter knob. The long
hand turns once per 1,000 ft. The mechanical VSI reads hundreds of feet
per minute and takes time to settle, especially after an airborne start.

1. Press **s** once to start the Mercury at 14% throttle with rich mixture
   and fine pitch. Check 100% flap with no red flag. Advance smoothly to full
   power and release the parking brake with **Shift+B** as RPM approaches 2,650.
2. Ease the stick forward around 25 KIAS to raise the tail. Begin easing
   back at 43 KIAS. Aim for about 9° nose up and lift off around 55–60 KIAS.
   Use a little left aileron to keep the wings level.
3. Ease forward to accelerate through 75 KIAS. Watch the flaps retract.
   Climb at 95 KIAS, full throttle. Near sea level, try 26% throttle at
   140 KIAS with the propeller still at 2,650 RPM. Trim as speed changes.
4. Slow through 80 KIAS on base. The inner slats and linked flaps open
   automatically below 74 KIAS. At full travel **j** locks them down;
   a red flag appears below the flap needle pivot. Press **j** again to
   release them. Leave them unlocked for a go-around.
5. Try 65 KIAS and 5% throttle on final, about 2,600 RPM. Adjust power for
   descent. Close the throttle and round out low. Hold the stick aft as the
   tail settles, use **b** below 40 KIAS, then **Shift+B** to park and
   **Shift+S** to stop the engine.

## Reference configuration and tests

The model represents an unarmed Mk III with a nine-cylinder, 870 hp Bristol
Mercury XX. At 1,980 kg empty with two 180 lb crew and 313 kg fuel, the test
mass is 2,456 kg. The cranked high wing spans 15.24 m and the fuselage is
9.30 m long. YASim uses an equivalent trapezoidal wing of 24.15 m² (260 ft²).

| Quantity | Published | Model |
| --- | ---: | ---: |
| Maximum at 5,000 ft | 184 kt | 184 KTAS |
| Stall, high-lift devices extended | 56 kt | about 56 kt |
| Time to 10,000 ft | 8 min | about 5.2 min at best climb |
| Takeoff to 50 ft | 279 m | about 365 m |

Level speed is a calibration target. The stall estimate is the lowest speed
at which the standalone YASim test found a steady longitudinal trim at idle.
The climb estimate integrates best rates at sea level, 5,000 and 9,840 ft
at constant mass, starting in flight. The model climbs too quickly and
needs more takeoff distance. Reference test weights and procedures may differ.
Takeoff distance comes from integrating FlightGear groundspeed in calm air
at PHNL to 50 ft above the stationary aircraft's initial height. Holding
about 65 KIAS gave the shorter distance. Accelerating early through the
automatic flap retraction increased it to about 470 m. Allow extra runway.

FlightGear 2020.3 tests covered engine start, flap locking and unlocking,
takeoff, climb, approach, touchdown and braking. With 4.5% throttle, the
model descended through 64 KIAS at about 420 ft/min. For an airborne start,
try 120 KIAS at 2,500 ft and adjust trim and throttle. Avoid starting close
to the ground at approach speed; initial attitude transients can be large.

The simulation approximates slat travel from airspeed and angle of attack.
The inner pair drives the flaps; the outer pair has a separate visual schedule.
YASim applies one aerodynamic slat setting across both panels. Elevator trim
stands in for the variable-incidence tailplane. Propeller matching, brake
torque limits, ground yaw damping and mass distribution are estimates.
The analogue panel approximates the flight instruments and retains the
simulator checklist units. The model omits military equipment and
the special-duties ladder and auxiliary tank. Use these settings only in
the simulator.

## Provenance

The [Lysander history and Mk III specifications](https://en.wikipedia.org/wiki/Westland_Lysander)
supplied the dimensions, engine, performance, flap linkage, speed thresholds
and lock description. The [three-view drawing](https://upload.wikimedia.org/wikipedia/commons/0/0f/Westland_Lysander.png)
guided the wing stations, cabin framing, spats and tail. The camouflage and
roundels are illustrative, without a specific aircraft serial.

California Aviation developed this package with AI assistance in 2026.
Run `python3 -B dev/build_lysander.py` from the development tree to regenerate
the original mesh, panel artwork, animations, YASim configuration, controls
and checklists. The generator uses the shared geometry and panel helpers,
Pillow and DejaVu Sans Bold. FlightGear supplies the attitude indicator,
directional gyro, altimeter, VSI, electrics, engine and wind sounds. The
thumbnail is a cropped FlightGear screenshot. No reference images, fonts or
sound samples are bundled.

## License

California Aviation licenses its original package files, documentation and
contributions to the thumbnail under the [GNU General Public License, version
3 only](COPYING), without warranty. Third-party sources, FlightGear assets
and scenery retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
