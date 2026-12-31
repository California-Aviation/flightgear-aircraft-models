# Fairey Jet Gyrodyne (XJ389)

FlightGear aircraft ID: `Fairey-Jet-Gyrodyne`. See **Help → Aircraft Checklists**
for simulator settings.

## Provenance

The [XJ389 drawing and history](https://aviastar.org/helicopters_eng/fairey_jet.php)
and [transition trial account](https://all-aero.com/2024/12/30/fairey-jet-gyrodyne/)
informed the two-blade rotor and wingtip pushers. Published rotor sizes differ. This
model uses 60 ft and a nominal 210 RPM.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_rotorcraft.py`. The rotorcraft share geometry helpers and the
`tipjet.nas` control script. `rotorcraft_data.py` supplies dimensions and estimated
YASim parameters. `rotorcraft_mesh.py` builds the airframe and test panel.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments, the generic electrical system and audio
(`engine-prop.wav`, `jet.wav`, `rotor-2blade.wav`) at runtime. The package contains
no copies of those files, the font or the reference images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
