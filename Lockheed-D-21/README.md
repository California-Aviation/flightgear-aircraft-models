# Lockheed D-21 — free flight

From the collection root, start FlightGear without position or speed overrides:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lockheed-D-21
```

Press **s** promptly. The aircraft starts after boost near Mach 3.2 at
80,000 ft. Leave the lever fully forward and the stick centred. Expect
about +2.7° pitch and 3,000 lbf initially. Fuel metering takes over as
Mach approaches 3.3. **Shift+S** cuts fuel. A simulated relight with
**s** requires fuel and speed above Mach 1.5; thrust fades out by Mach 4.
There is no runway start, landing gear or recovery sequence.

## Remote display

The default view follows [Talon Topper](../Talon-Topper/README.md).
**h** toggles the overlay, **v / Shift+V** cycle views and **Ctrl+V**
returns to FPV. The separate **Telemetry View** includes an attitude
indicator, heading gyro, turn coordinator and a numerical strip.
Both displays are simulation aids. The original drone flew a programmed
route; this version leaves navigation to the pilot.

* **EAS** indicates dynamic pressure in equivalent knots. **TAS** is true
  speed through the air. **CMD** is the scheduled altitude, **ALT** the
  actual altitude above sea level. **RJ** is delivered thrust, **JP7**
  remaining fuel in pounds.
* Hold lateral stick to bank, release to level. Pitch input offsets the
  automatic climb command. Leave trim centred for the scheduled climb.
  A quarter-stick roll test reached 13° bank and returned to level.

## Model and checks

The [NASA history](https://ntrs.nasa.gov/api/citations/20000004765/downloads/20000004765.pdf)
and [declassified NRO report](https://www.nro.gov/Portals/65/documents/foia/declass/D-21/SC-2018-00037_C05114889.pdf)
informed the configuration and flight profile. The 13.06 × 5.82 m model
matches the 42.9 × 19.1 ft dimensions. It has a central inlet cone, annular
duct, chines, compound delta, moving elevons and a single fin. Cross
sections and hinge lines are estimates. The carrier, booster, camera
package separation and parachute are omitted.

The mass model uses 5,300 lb empty and 5,900 lb fuel at a fixed CG.
The estimated 180 ft² reference area, lift slope, drag polar and inertia
are in [the generator](../dev/build_d21.py). JSBSim's rocket element
accounts for thrust and fuel. The flight controls multiply available
thrust by a Mach-dependent intake factor and dynamic pressure, limit it
to 3,200 lbf and meter it against speed error. This approximates an
air-breathing RJ43; it omits inlet, combustor and nozzle thermodynamics.
The 1,455 s effective specific impulse was chosen for roughly 3,000 nmi
of powered flight. Range and the linear fuel-to-altitude schedule are
calibration targets.

Standalone JSBSim 1.3.3, 60 Hz, still air, no steering, full lever:

| Elapsed | Altitude ft | Mach | Fuel lb | Thrust lbf | Distance nmi |
| --- | ---: | ---: | ---: | ---: | ---: |
| 10 min | 82,177 | 3.294 | 5,018 | 1,993 | 318 |
| 50 min | 89,331 | 3.293 | 2,220 | 1,441 | 1,595 |
| 90 min | 94,588 | 3.301 | 160 | 1,081 | 2,878 |
| 93 min 38 s, just before cutoff | 94,997 | 3.302 | <0.1 | 1,055 | 2,995 |

A separate depletion test confirmed zero thrust and flow below the
0.1 lb cutoff. FlightGear 2020.3.18 started at Mach 3.21, showed zero
thrust and steady fuel after cutoff and restored 2,988 lbf on relight.
Checked both views, HUD toggle, gyro spin and two checklists at 800×600.
The initial automatic trim and FDM state save report warnings. The
airspeed preset is specific to the tested FlightGear initialization;
check Mach after loading, especially with a different simulator version.

Rebuild with `python3 -B dev/build_d21.py`. California Aviation, 2027,
with AI assistance. Original model and code: [GNU GPL version 3 only](COPYING).
