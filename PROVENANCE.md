# Asset provenance and licensing

California Aviation licenses its original documentation and the original
aircraft model files identified in the next section under the
[GNU General Public License, version 3 only](LICENSE) (`GPL-3.0-only`).
That grant excludes preview images, comparison plates, third-party material,
and the other aircraft assets listed below. Existing upstream licenses and
attributions still apply. References to real-aircraft drawings, photographs,
and manuals are research credits, not licenses to those materials.

## Models covered by GPL-3.0-only

These packages use original airframe and cockpit meshes, animations, and
flight-model data. Their configurations reference stock FlightGear instruments,
fonts, or sound samples; those assets come from the user's installation.

| Aircraft | Basis |
| --- | --- |
| [Aereon 26](Aereon-26/README.md) | William Miller's *The Dynairship*, fig. 2, and Aereon's 1971 takeoff photo. Original JSBSim airframe, McCulloch engine and fixed-pitch propeller approximations. |
| [Lake LA-4](Lake-LA4/README.md) | FAA Type Certificate 1A13, Seaplane Pilots Association specifications, the 1966 *Modelář* three-view via Numavig, and LA-4-180 photographs. Original YASim land/water model and AC3D mesh. [`Comparison.png`](Lake-LA4/Comparison.png) includes an outline traced from the *Modelář* drawing; reuse rights for that outline have not been verified. |
| [Wainfan FMX-4 Facetmobile](Wainfan-FMX-4/README.md) | Barnaby Wainfan's N117WD notes and the NASA Langley low-aspect-ratio study, fig. 4.0.1. Original JSBSim airframe, estimated coefficients, and Rotax 503 and propeller approximations; uses FlightGear's `wasp.wav` and `cranking.wav`. |

## Other original models

The airframe meshes and flight dynamics were made for this collection, with
shared parts reused where noted. Stock FlightGear gauges, fonts, sounds and
systems are runtime references unless otherwise stated. The license above
does not grant new terms for the model assets in this section.

### British jets and First World War aircraft

These use original AC3D meshes, cockpit geometry and YASim models. The jets
reference FlightGear's `jet.wav`; the biplanes reference `engine-prop.wav` and
`cranking.wav`. The notes link to the historical references.

| Aircraft | Basis and asset notes |
| --- | --- |
| [Vampire FB.5](DH-Vampire/STATUS.md) | Museum airframe VV217, WA432 drawings and FB.5/FB.9 Pilot's Notes for the airframe, gear and instrument layout. |
| [Venom FB.4](DH-Venom/STATUS.md) | WR540 drawings and photograph, BAE Systems and Aeropedia figures, and AP 4335D–PN for the cockpit and fuel fit. |
| [Sea Vixen FAW.2](DH-Sea-Vixen/STATUS.md) | Navy Wings XP924 and the de Havilland Aircraft Museum for the airframe; FAW.2 airframe notes and walkaround photos for the hook. |
| [Folland Gnat T.1](Folland-Gnat/STATUS.md) | RAF Museum XR977 records, preserved-aircraft photos, period profiles and AP 101B-1801. The smoke emitters and markings were made for this model; the separate `Models/smoke.png` image's origin and terms were not verified. |
| [Gloster Javelin FAW.9](Gloster-Javelin/STATUS.md) | FAW.9 drawings, photographs and Gloster servicing notes for the airframe, cockpit and systems. The six PNGs under `Models/` are locally drawn skin and panel textures; lettering uses DejaVu Sans Bold. `Previews/` shows the model in FlightGear. |
| [Swift FR.5](Swift-FR5/STATUS.md) | Tangmere Military Aviation Museum WK281, Aeropedia and the FR.5 Pilot's Notes. Independent of the FGAddon Swift. |
| [Lightning F.6](EE-Lightning/STATUS.md) | BAE Systems Heritage, RAF Manston's XR770 and the F.6 aircrew manual. Independent of the FGAddon Lightning F.1A. |
| [Valiant B.1](Vickers-Valiant/STATUS.md) | *Aircraft in Profile* three-view, XD818 walkaround, XD875 cockpit photos and AP 4377A–PN flight-deck and systems references. |
| [S.E.5a](SE-5a/STATUS.md) | Shuttleworth and Australian War Memorial airframes and period cockpit photos; Wolseley Viper configuration. |
| [Bristol F.2B](Bristol-F2B/STATUS.md) | Canada Aviation and Space Museum and Shuttleworth airframes; Falcon III configuration with locally modeled pilot and observer stations. |

### Civil and experimental aircraft

| Aircraft | Basis and asset notes |
| --- | --- |
| [A.W.52](AW-52/README.md) | TS363 airframe based on the 1947 *Les Ailes* three-view. Original AC3D mesh and JSBSim model with FlightGear gauges and jet sound. |
| [D.H.108](DH-108/README.md) | VW120 exterior from the 1949 U.S. Navy three-view and period photos; panel informed by the TG283/Vampire layout. Original AC3D mesh and JSBSim model with stock gauges and jet sound. |
| [Dyke JD-2](Dyke-JD-2/README.md) | JD-2 three-view, EAA photographs and design profile, and N1AW pilot data used for comparison. Original AC3D mesh and JSBSim model with stock gauges and propeller sound. |
| [Horten Ho 229](Horten-229/README.md) | Smithsonian V3 airframe and historical V2 flight accounts. Original AC3D mesh and provisional JSBSim model, with stock gauges and jet sound. Separate from `Horten-Ho-IX` below. |
| [Northrop YB-49](Northrop-YB-49/README.md) | 1948 parts-catalog three-view, USAF museum photos, and 1949 flight operating instructions. Original AC3D mesh and JSBSim model, with stock gauges and jet sound. Separate from the FGAddon YB-49. |
| [Talon Topper](Talon-Topper/README.md) | Barnaby Wainfan's description and the Near Space HASS material. Original faceted glider mesh, estimated JSBSim dynamics and FPV telemetry. |
| [Trendak Tercel](Trendak-Tercel/README.md) | Original landplane mesh and YASim model from the 2014 Trendak AFM, manufacturer three-view and photos. The experimental Amphib adapts the locally made Cavalon Amphib floats, gear and water-rudder geometry. Both reference the installed C172P's engine and starter sounds; the samples are not bundled here. |
| [Wainfan FMX-7 BatRay](Wainfan-FMX-7/README.md) | Wainfan's render, build photos and wind-tunnel material inform the original mesh and estimated JSBSim model. Reuses the collection's FMX-4 elevon setup and fixed-pitch propeller tables, and references stock FlightGear gauges and sound. |

### NASA lifting bodies

These use original station-based AC3D exteriors and estimated JSBSim flight
models. Common references are NASA's [*Wingless Flight*](https://www.nasa.gov/wp-content/uploads/2023/03/sp-4220.pdf)
and [subsonic comparison](https://ntrs.nasa.gov/citations/20070017478).
Where fitted, the local X-24-style mini-panel artwork and XML are adapted
from the collection's X-24B panel work and reference stock FlightGear
instruments and textures.

| Aircraft | Basis |
| --- | --- |
| [M2-F1](NASA-M2-F1/STATUS.md) | Plywood twin-fin tow glider; fixed-gear lift and drag fit from NASA TN D-3021. |
| [M2-F2](NASA-M2-F2/STATUS.md) | Twin-fin 1966–67 Northrop configuration and unpowered subsonic glide data. |
| [M2-F3](NASA-M2-F3/STATUS.md) | Three-fin configuration, NASA flight-test reports and XLR11 approximations. |
| [HL-10](NASA-HL-10/STATUS.md) | Developed fin and elevon configuration, NASA flight-test reports and simplified XLR11. |
| [Hyper III](NASA-Hyper-III/STATUS.md) | NASA's 1969 remotely piloted glide article, with an estimated fixed deployed-wing configuration. |
| [X-24A](NASA-X-24A/STATUS.md) | NASA X-24A geometry and flight data, with a simplified XLR11. Original airframe and flight model; its mini-panel uses the local X-24B design. |

## Packages with bundled upstream assets

These packages retain their original notices. This repository's GPLv3 grant
does not relicense them.

| Aircraft | Bundled origin and local changes |
| --- | --- |
| [Cessna 172RG](C172RG/README.md) | Derived from the [C172P team's model](https://github.com/c172p-team/c172p) as shipped with FlightGear 2020.3.18. It retains Skyhawk cockpit assets, effects, liveries, avionics and flight-model data; local work adds Cutlass gear, propeller and cowl-flap behavior. Also requires the installed `c172p`. Preserve [`COPYING`](C172RG/COPYING), file-level notices and [`Thanks`](C172RG/Thanks), which credits CC BY and CC0 sound assets. |
| [Mooney M20F](M20F/README.md) | Adapted from Emmanuel Baranger's FGAddon Mooney M20M Bravo, including its airframe, cockpit, instruments, textures, sounds and baseline YASim model. Local work changes the shape, propeller, panel controls and flight model. Retain [`COPYING`](M20F/COPYING) and the [pilot asset credit to Bertrand Augras](M20F/Models/Pilot/Read-Me.txt); separate pilot-art terms were not verified. |
| [Cavalon 915iS and Amphib](Cavalon-915IS/readme.md) | [Sergei “Skydive” Solyshko's Cavalon 0.80](https://github.com/Sky4Viper/Cavalon-915IS), based on Edin Hozic's JT-5B, supplies the landplane mesh, instruments, liveries, textures, bundled samples and baseline YASim model. Local changes include the propeller, lighting, rotor, loading, trim and control behavior. The [Amphib variants](Cavalon-915IS/Amphib/readme.md) reuse that cabin and add local float meshes and water handling informed by AutoGyro, Air Pro Gyro and PuddleJumper references. Retain the [upstream GPLv3 notice](Cavalon-915IS/LICENSE) and [Amphib notice](Cavalon-915IS/Amphib/LICENSE). Individual bundled sample terms were not independently verified. |
| [Horten Ho IX](Horten-Ho-IX/) | Imported FGAddon package by Emmanuel Baranger, with `voodoo`, Cpt Haddock and Cpt Goosen credited in [`ho-ix-set.xml`](Horten-Ho-IX/ho-ix-set.xml). Upstream includes meshes, instruments, sounds and [liveries by Baranger and Tobias Henkel](Horten-Ho-IX/Models/Liveries/Readme.txt), plus a [pilot model from Bertrand Augras's X-Plane collection](Horten-Ho-IX/Models/Pilot/Read-Me.txt). Keep [`COPYING`](Horten-Ho-IX/COPYING); separate pilot-art terms were not verified. |
| [X-24B](x24b/STATUS.md) | The FGAddon 2020.3 package supplies Jon Berndt's `x24b.xml`, John Check's configuration and the legacy XLR99 engine and nozzle XML. The [FlightGear wiki](https://wiki.flightgear.org/Martin_Marietta_X-24) identifies the upstream package as GPLv2 or later. Local work adds the exterior, revised subsonic coefficients, rolling gear, mini-panel and checklist. The panel also references shared FlightGear instruments and textures. |
