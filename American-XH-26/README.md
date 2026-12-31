# American Helicopter XH-26 Jet Jeep

FlightGear aircraft ID: `American-XH-26`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

The [National Museum of the US Air Force fact
sheet](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195803/american-helicopter-co-xh-26-jet-jeep/)
and [Aviastar
photograph](https://www.aviastar.org/helicopters_eng/american_h-26.php) informed the
assembled 01840 configuration, 27 ft rotor, pulsejets and twin fins.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_rotorcraft.py`. The rotorcraft share geometry helpers and the
`tipjet.nas` control script. `rotorcraft_data.py` supplies dimensions and estimated
YASim parameters. `rotorcraft_mesh.py` builds the airframe and test panel.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`jet.wav`, `rotor-2blade.wav`) at runtime. The package contains no copies of those
files, the font or the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
