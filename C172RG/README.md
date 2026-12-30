# Cessna 172RG Cutlass RG

This FlightGear prototype uses the bundled C172P Skyhawk's airframe, cockpit
and JSBSim flight model. **Keep `Aircraft/c172p` installed.** The Cutlass
loads the Skyhawk's base configuration, instruments, effects and livery data.
It has a separate aircraft ID and does not change the Skyhawk.

Run this from the directory containing `C172RG`:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=c172rg --airport=PHNL --runway=08R
```

Or add the parent directory under **Add-ons → Additional aircraft folders**
and select **Cessna 172RG Cutlass RG**. Use **Cessna 172RG → Autostart**.
Press `y` to hide the yokes for a better view of the controls.

| Control | Keys | Cockpit |
| --- | --- | --- |
| Gear up / down | `g` / `G` | Click the small wheel handle below the switches, left of the throttle. |
| Raise / lower governed RPM | `n` / `N` | Drag the blue knob between throttle and mixture. Full in selects 2,700 RPM. |
| Open / close cowl flaps | `u` / `U` | Drag the lever on the right of the pedestal. Up is open. Each keypress moves it 25%. |

The gear takes about five seconds in either direction. The mains swing
aft and inward; the nose wheel folds forward. The electric pump requires
bus power. Weight on the nose strut inhibits retraction. Selecting UP
on the ground leaves the lever up, so the gear can retract at liftoff.
**Green** indicates down, **amber** indicates up and both lights go out
in transit. With the gear short of full extension, the horn sounds if
the throttle is within 5% of idle or the flaps extend beyond 20°.
The 5% allowance accommodates joystick travel. The handbook describes
the real throttle switch as tripping at about 12 inHg at low altitude.

![Gear retraction in FlightGear, from down to fully stowed](Gear.jpg)

Start with the propeller full forward and cowl flaps open. The governor
can hold the selected speed only within its blade-angle limits. Opening
the cowl flaps increases cooling and drag. Check manifold pressure (inHg)
and estimated cylinder-head temperature (°F) below the right yoke.

## Model and limitations

The [172RG handbook](https://flugschule-eichenberger.ch/AFM%20C172RG.pdf)
gives 180 hp at 2,700 RPM, 2,650 lb maximum takeoff weight, 66 US gal
total fuel (62 usable), a 140 KIAS gear operating limit and a 164 KIAS
gear extended limit. The airspeed arcs follow figure 2-2. Gear movement
changes the longitudinal moment by +2,424 lb in on retraction.

The propeller uses the Skyhawk team's NACA 640 tables scaled to 76.5 in.
The model uses a 15° fine stop at the edge of the table; the handbook
specifies 12° at the 30 in station. The 1,500 RPM lower governor setting,
drag increments, heat balance and pivot locations are estimates. The
cockpit, fixed-gear strut shapes, checklists and tutorials retain Skyhawk
details. There are no modeled wheel wells, nose doors or emergency
hand pump. Cruise, climb, stall performance and handling have not been
calibrated against flight tests. For simulation use only.

Based on the [C172P team's work](https://github.com/c172p-team/c172p)
as packaged with FlightGear 2020.3.18. See the donor's `README.md`,
[`Thanks`](Thanks) and [`COPYING`](COPYING) for credits and licensing.
