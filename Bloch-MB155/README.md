# Bloch MB.155 C.1

FlightGear aircraft ID: `Bloch-MB155`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

The [MB.155 three-view](http://richard.ferriere.free.fr/3vues/mb155_3v.jpg) guided
the narrow radial cowling, canopy and braced tail.
[Aviafrance](https://aviafrance.com/bloch-mb-155-aviation-france-292.htm) supplied
the 520 km/h at 5,500 m reference used to tune drag.

California Aviation developed this model with AI assistance in 2026 using
`dev/build_french_ww2.py`. The French WWII models share geometry helpers and a
metric test panel. The station tables in `french_ww2_data.py` define the airframe
and estimated YASim dynamics. The camouflage and markings represent the period.

The project generated the AC3D mesh, animations, XML and PNG artwork locally. Panel
lettering uses DejaVu Sans Bold. The [launcher thumbnail](thumbnail.jpg) is a
cropped FlightGear screenshot of this model.

FlightGear supplies the instruments and audio (`cranking.wav`, `engine-prop.wav`) at
runtime. The package contains no copies of those files, the font or the reference
images.

## License

California Aviation licenses the original model files, artwork, scripts,
documentation and its contributions to the thumbnail under the [GNU General Public
License, version 3 only](COPYING). You may redistribute and modify them under those
terms. They are provided without warranty.

Third-party material, including cited publications, FlightGear assets and any
scenery visible in the screenshot, retains its own terms.

`SPDX-License-Identifier: GPL-3.0-only`
