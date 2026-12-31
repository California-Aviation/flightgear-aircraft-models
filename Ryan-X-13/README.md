# Ryan X-13 Vertijet (54-1619)

FlightGear aircraft ID: `Ryan-X-13`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

[NASA's American
X-Vehicles](https://www.nasa.gov/wp-content/uploads/2023/04/sp-4531.pdf) and the
[Vertijet specifications](https://en.wikipedia.org/wiki/Ryan_X-13_Vertijet) informed
the delta wing, tip plates and performance estimates. The model depicts 54-1619 on
training gear. Vertical transition is assisted and trailer capture is omitted.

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
