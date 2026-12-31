# Breguet Br.693 AB2

FlightGear aircraft ID: `Breguet-Br693`. See **Help → Aircraft Checklists** for
simulator settings.

## Provenance

The [Br.693 three-view](http://richard.ferriere.free.fr/3vues/breguet693_3v.jpg)
guided the short nose, tandem glazing and twin fins. The model uses the 9.70 m
length from [History of
War](https://www.historyofwar.org/articles/weapons_breguet_693.html) and the speed
and climb figures from
[PassionAir](https://www.passionair1940.fr/Armee%20de%20l%27Air/Appareils/Bombardement/Breguet-693/EN-Breguet-693.htm).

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
