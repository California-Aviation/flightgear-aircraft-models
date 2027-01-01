# Bell X-2 (46-674)

FlightGear aircraft ID: `Bell-X-2`. See **Help → Aircraft Checklists** for simulator
settings.

The long altimeter hand turns once per 1,000 ft. Above 95,000 ft MSL,
**BARO LIMIT** replaces the indicated altitude below the dial. Disregard
the hands and use **MSL ft** beside **AGL ft** until the warning clears.
This geometric altitude is independent of the pressure setting.

## Provenance

[NASA's Bell X-2 history](https://www.nasa.gov/aeronautics/bell-x-2/) and [American
X-Vehicles](https://www.nasa.gov/wp-content/uploads/2023/04/sp-4531.pdf) informed
the air-launched 46-674 configuration, two rocket chambers, central skid and Mach
3.196 comparison.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_xplanes.py`. The research aircraft share geometry and landing gear
helpers. `xplane_mesh.py` and `xplane_fdm.py` use the station tables and estimates
in `xplane_data.py` to build the airframe, test panel and JSBSim flight model.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`jet.wav`, `wind.wav`) at runtime. The package contains no copies of those files,
the font or the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
