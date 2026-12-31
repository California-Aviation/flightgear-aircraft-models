# Amiot 354 B4

FlightGear aircraft ID: `Amiot-354`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

The [Amiot three-view](https://www.aviastar.org/pictures/france/amiot-354.gif) and
[PassionAir variant
history](https://www.passionair1940.fr/Armee%20de%20l%27Air/Appareils/Bombardement/Amiot-350/Amiot-350.htm)
guided the glazing and the 354's single fin. The speed target comes from
[specifications attributed to William
Green](https://en.wikipedia.org/wiki/Amiot_354). Published climb times vary.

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
