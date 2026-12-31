# NASA X-38 (V-131R)

FlightGear aircraft ID: `NASA-X-38`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

[NASA's X-38 photographs](https://www.nasa.gov/gallery/x-38-crew-return-vehicle/),
the [V-131R touchdown
image](https://www.nasa.gov/image-article/x-38-v-131r-touching-down-rogers-dry-lake/)
and Jenny M. Stein's [Parachute Testing for the NASA X-38 Crew Return
Vehicle](https://ntrs.nasa.gov/citations/20060056201) informed the uncrewed drop
vehicle, recovery sequence and skids. The remote pilot panel and manual steering are
simulator adaptations.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_xplanes.py`. The research aircraft share geometry and landing gear
helpers. `xplane_mesh.py` and `xplane_fdm.py` use the station tables and estimates
in `xplane_data.py` to build the airframe, test panel and JSBSim flight model.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`wind.wav`) at runtime. The package contains no copies of those files, the font or
the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
