# Talon Topper / HASS recovery glider

FlightGear 2020.3 or later. Add the directory containing `Talon-Topper` to the launcher's aircraft search path, or run this command from that directory. Use an airborne start:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Talon-Topper --airport=PHNL --altitude=4500 --vc=60
```

## Controls

Open **Help → Aircraft Help** or press **?**. The default FPV camera displays airspeed, MSL altitude, terrain clearance, heading, vertical speed, pitch, and bank. **h** toggles telemetry, **v / Shift+V** cycles views, and **Ctrl+V** returns to the FPV camera.

Configure a transmitter in **File → Joystick Configuration**. Send unmixed roll, pitch and yaw: FlightGear mixes pitch and roll into the elevons, and yaw moves the twin rudders. The arrow keys control pitch and roll, **Insert / Enter** controls rudder, and **Home / End** trims nose down / up. **b** applies wheel brakes and **Shift+B** toggles the parking brake. The glider has no propulsion, so throttle and starter are unused.

## Fidelity and limits

This model follows the faceted, unpowered lifting body described by [Barnaby Wainfan](https://wainfan.co/) and shown in the [Near Space HASS reference](https://lynceans.org/wp-content/uploads/2022/02/NSC_HAAS-converted-compressed.pdf). The geometry, mass, gear, camera position and telemetry are approximations. The simulation begins after release, under manual control.

Verified in FlightGear 2020.3.18: FPV rendering, telemetry toggle, and elevon response during a glide. Balloon operations and autonomous recovery are not simulated. Glide performance, landings and physical RC hardware are untested.
