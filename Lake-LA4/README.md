# Lake LA-4 Amphibian for FlightGear

This model represents the original four-seat, 180 hp Lake LA-4. It includes a
3D cockpit with working flight instruments, animated flight controls and gear,
and YASim flight dynamics with separate wheel, hull, and float contacts.

## Load the aircraft

Point FlightGear at the directory **containing** `Lake-LA4`. In the launcher,
add that parent directory under **Add-ons → Additional aircraft folders** and
select **Lake LA-4 Amphibian (180 hp)**. Or run this from the parent directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lake-LA4
```

The revised geometry is aircraft version **0.4.0**. To select this exact copy
when multiple copies are installed, run `fgfs --aircraft=Lake-LA4 --aircraft-dir="$PWD"`
from inside `Lake-LA4`.

For a runway at Honolulu with the corresponding scenery installed:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lake-LA4 --airport=PHNL --runway=08R
```

For an on-water start south of Honolulu, with the wheels already retracted:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Lake-LA4 \
   --lat=21.272 --lon=-157.928 --heading=240 --on-ground \
   --prop:/controls/gear/gear-down=false
```

## Controls

| Key | Action |
| --- | --- |
| `s` | Hold to engage the engine starter. Magnetos, mixture and propeller controls start set for a sea-level start. |
| `n` / `Shift+N` | Increase / decrease the constant-speed propeller RPM setting. |
| `m` / `Shift+M` | Richen / lean the mixture. |
| `g` / `Shift+G` | Retract / extend the wheels. Three green lamps indicate all wheels are down. |
| `[` / `]` | Retract / extend the flaps. |
| `w` | Toggle the water rudder for low-speed steering. Stow it before takeoff. |
| `Shift+B` | Toggle the parking brake. |
| `v` | Cycle through views. |

Look up toward the center of the cabin to find the overhead throttle (black),
propeller RPM (blue), and mixture (red) levers. Drag a grip up or down to adjust it.

Use the wheels down on a runway and retracted on water. For a simulated water
takeoff, use full flaps, stow the water rudder, and use gentle back pressure as
speed builds. Ease the pressure as the aircraft climbs. Load passengers,
baggage and fuel through FlightGear's fuel and payload controls.

## Model notes

The configuration uses the LA-4's 38 ft wingspan, 170 ft² wing area, 2,400 lb
maximum weight, 40 US gal fuel capacity and 180 hp Lycoming O-360. See
[FAA Type Certificate Data Sheet 1A13, section III](https://lakeamphibclub.com/wp-content/uploads/2021/03/Type_Certificate.pdf)
and the
[Seaplane Pilots Association specifications](https://lakeamphibclub.com/wp-content/uploads/2021/03/1997_spa_la-4_and_la-4-200_buccaneer.pdf).
The [side and plan comparison](Comparison.png) shows the previous and corrected
meshes beside the [1966 Modelář three-view](https://numavig.com/plans/Lake_LA-4/).
The wing leading edge meets the hull about 2.74 m aft of the bow. FAA 1A13
measures 90.75 in from hull station zero; the production LA-4's 17 in bow
extension places that datum aft of the bow. The same offset is applied to the
YASim seat, fuel and baggage arms.

The enlarged fuselage views compare the lower cabin roof and foredeck and the
deeper, fuller aft hull. The aft cross-sections use the drawing's low chine
and shallow V. The horizontal tail sits slightly lower with its trailing edge
raised and its leading edge behind the fin's. The rudder ends below the fixed
fin cap.

The drawing and [LA-4-180 photographs](https://commons.wikimedia.org/wiki/Category:Lake_LA-4-180_Skimmer)
also show the deeper wing floats, the inclined pusher shaft and braced pylon,
separate outboard tail trim tabs, and main wheels that retract into uncovered
wing wells. The pylon reaches forward under the cowling, which keeps a broad
cross-section toward the propeller. YASim models pitch trim through its
elevator control.

The cockpit layout, aerodynamic coefficients and stepped-hull water behavior
are approximations. Rudder pedals steer the simulated nose wheel for ease of
taxiing; the real aircraft has a castering nose wheel. The simulated water
takeoff run can be longer than published, and the hull does not flood.
If a FlightGear 2020.3 airborne start overspeeds the propeller, add
`--prop:/engines/engine/rpm=2400` to initialize the propeller speed.

The exterior and cockpit mesh are included as `Models/la4.ac`. To regenerate
the mesh after editing its source, run `python3 Models/build_mesh.py` from
`Lake-LA4`. The model uses instruments and sound samples shipped with FlightGear.
