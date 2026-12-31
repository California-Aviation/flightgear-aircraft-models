# Sud-Ouest SO.1221S Djinn

FlightGear aircraft ID: `SO-1221-Djinn`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

[Heli
Archive](https://heli-archive.ch/en/helicopters/in-depth-articles/so-1221-djinn-history-and-technical-description)
and the [Sud Aviation Helicopters
Museum](https://sud-aviation-helicopters-museum.com/so1221-djinn) informed the
production rotor, exposed compressor and skid geometry. The metric airspeed
indicator uses altitude-dependent speed limits from [type certificate 7H2, note
2(b)](https://openairdocs.org/tcds/7H2.md).

California Aviation developed this model with AI assistance in 2026 using
`dev/build_rotorcraft.py`. The rotorcraft share geometry helpers and the
`tipjet.nas` control script. `rotorcraft_data.py` supplies dimensions and estimated
YASim parameters. `rotorcraft_mesh.py` builds the airframe and test panel.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`rotor-2blade.wav`, `turbine_loop.wav`) at runtime. The package contains no copies
of those files, the font or the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
