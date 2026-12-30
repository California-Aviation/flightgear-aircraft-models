# Cavalon 915iS (autogyro)

![Cavalon 915iS in FlightGear](gui/Previews/screen3.png)
 
Cavalon 915iS is an addon aircraft (autgyro/gyrocopter/gyroplane) for FlightGear flight simulator. <br>

Cavalon has been designed and produced by a German company AutoGyro GmbH of Hildesheim.
It was introduced at the 2011 Aero show in Friedrichshafen.
The aircraft is supplied as a complete ready-to-fly-aircraft

# General characteristics

<ul>
  <li><b>Seats:</b> ....................................... Two/Side by Side</li>
  <li><b>Empty Weight:</b> ................................ 661 lb (300 kg nominal)</li>
  <li><b>Max Takeoff Weight:</b> .......................... 1235 lbs (560 kg)</li>
  <li><b>Never-exceed speed at sea level:</b> ............... 120 mph (105 KIAS)</li>
  <li><b>Cruise Speed:</b> ................................ 75-110 mph</li>
  <li><b>Range (100 mph):</b> ............................. 380 sm +30 minute reserve</li>
  <li><b>Service Ceiling:</b> ............................. 12,000 feet</li>
  <li><b>Engine Model:</b> ................................ Rotax 915iS (141 hp / 104kW)</li>
  <li><b>Propeller model:</b> ............................. Woodcomp KW-30, 3 blades, 1.72 m</li>
  <li><b>Rotor:</b> ....................................... RotorSystem II TOPP, 2 blades, 8.4 m</li>
  <li><b>Fuel Tank Capacity:</b> ........................... 100 L / 26.4 US gal</li><br>
  <li><b>POH:</b> <a href="https://auto-gyro.com/wp-content/uploads/2023/03/POH_CV915_1.1_EN.pdf">Cavalon 915iS, revision 1.1</a></li>
    
</ul>

## Upstream release 0.80 (Alpha)

Sergei “Skydive” Solyshko's add-on uses YASim and is based on the JT-5B by
Edin Hozic (mr_no). Upstream tested on FlightGear 2020.3.13.

## Local version: start and pre-rotation

From the directory containing `Cavalon-915IS`, launch with:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Cavalon-915IS
```

Set the parking brake, turn the cockpit ignition key to ON (or select both
mags with `}`), open the throttle slightly, then hold lowercase `s` to start.
Set the propeller to fine (`n`, or use the cockpit propeller switch).
With the engine running, the aircraft stationary, and the stick forward,
hold **Shift+R** or a stick button until the rotor reaches about 300 RPM.
Release the button before moving the stick aft and starting the takeoff roll.
Lowercase `r` applies the rotor brake. See **Help → Aircraft Help** for the
simulator takeoff sequence.

## Assessment

The reference is the early **915iS with the Woodcomp KW-30 and the 8.4 m TOPP
rotor**, using the [915iS handbook](https://auto-gyro.com/wp-content/uploads/2023/03/POH_CV915_1.1_EN.pdf)
§§1.6–1.11, 4.8–4.10, 5.4–5.6 and 9-1, the
[AutoGyro USA photos](https://autogyrousa.com/models/cavalon/), and the
[Rotax operating manual](https://www.rotax-owner.com/pdf/OM_915iA_Series_Ed0_R2.pdf).
The untwisted 0.20 m chord blades at 2.5° fixed incidence use the dimensions
reported for the 8.4 m Cavalon rotor in [DLR's gyroplane study](https://elib.dlr.de/98019/1/ERF_2015_Duda_final.pdf),
Table 1. The measured aircraft used the earlier 914 engine.
The 31 kg head-and-blade assembly mass is from
[AAIB bulletin G-CKYT](https://assets.publishing.service.gov.uk/media/672b353e541e1dfbf71e8c0f/Rotorsport_UK_Cavalon_G-CKYT_12-24.pdf),
footnote 4; the split between head and blade masses is estimated.

The existing mesh matches the three-view's enclosed side-by-side cabin,
waisted mast, low tail boom, three-wheel gear with spats and swept tail.
Its static mesh measures approximately 4.77 m long, 1.76 m wide at the
spats, 2.78 m tall at the rotor head and 8.45 m across the blades, versus
4.73, 1.77, 2.77 and 8.40 m in the handbook. The major visual dimensional
correction was the propeller: the approximately 1.87 m blade mesh and 1.90 m
blur now both depict the 1.72 m installed diameter. The dual-display cabin
represents the optional glass panel.

The stock YASim model omitted both crew stations and added up to 270 lb of
temporary ballast at the wheels. The revised model uses a 300 kg nominal
empty mass, two seat loads and 560 kg MTOM; wheel loads now follow the
gear physics. The payload sliders are independent and do not enforce the
handbook's 200 kg combined cockpit load limit. The YASim governor models
the Woodcomp constant-speed function, and the separate pre-rotator is
limited to about 320 RPM.
The original engine model is a generic turbo piston approximation; it does
not reproduce the 915iS electronic fuel injection or the pneumatic clutch
in detail.

### FlightGear 2020.3.18 checks

Runs used the paved runway at Half Moon Bay (KHAF), with calm wind and
scripted control inputs. The revised model started the roll at about 560 kg
and 300 rotor RPM. The stock comparison used its default loading; its
effective mass changed as its wheel ballast came off. Handbook takeoff
figures are for short grass in standard sea-level conditions.

| Check | Handbook | Stock add-on | Revised add-on |
| --- | --- | --- | --- |
| Rotor pre-rotation | 300 RPM for the published takeoff; 320 RPM maximum | About 200 RPM after 85 s using the starter | 300 RPM in about 16 s using the separate drive |
| Ground roll to lift-off | 90–100 m; about 45 KIAS | About 270 m at 81 KIAS, after pre-rotating to 208 RPM | About 230–245 m at 67–68 KIAS |
| Full-power climb | About 1,000 ft/min at 60 KIAS | No stabilized climb measured | About 980 ft/min at 62–63 KIAS |

The takeoff roll and lift-off speed remain too high. These are
near-sea-level runs; landing distance, cruise performance and handling
across the envelope are unverified.

