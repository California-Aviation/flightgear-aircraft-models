# Fairey Rotodyne Y (XE521)

FlightGear aircraft ID: `Fairey-Rotodyne`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

[The Helicopter Museum](https://helimuseum.com/heli.php?ident=rotodyne) and
[Aviastar's three-view and development
history](https://www.aviastar.org/helicopters_eng/fairey_rotodyne.php) informed
XE521's layout. [Cameron and Kendrick, figure
31](https://dspace-erf.nlr.nl/bitstreams/1c272c45-c81c-4ce7-97bd-aeaf8ddc9335/download)
documents the ailerons' contribution to roll control. The elevator linkage and
descent assistance are simulator approximations.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_rotorcraft.py`. The rotorcraft share geometry helpers and the
`tipjet.nas` control script. `rotorcraft_data.py` supplies dimensions and estimated
YASim parameters. `rotorcraft_mesh.py` builds the airframe and test panel.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`jet.wav`, `rotor.wav`, `turboprop1.wav`) at runtime. The package contains no
copies of those files, the font or the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
