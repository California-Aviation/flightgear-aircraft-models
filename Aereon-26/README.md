# Aereon 26 for FlightGear

The Aereon 26, N2627, was the piloted lifting-body demonstrator made
famous by John McPhee's *The Deltoid Pumpkin Seed*. This model depicts
the 1971 Project TIGER flight-test configuration: an orange deltoid hull,
twin fins and rudders, drooped tip surfaces, fixed tricycle gear, and
an exposed McCulloch flat-four driving a four-blade Sensenich pusher.
The demonstrator flew on aerodynamic lift alone.

![Aereon 26 climbing out in FlightGear](preview.jpg)

## Fly

Select **Aereon 26 (Deltoid Pumpkin Seed)** in the launcher. Add the
parent directory to FlightGear's aircraft folders if needed. To launch
from the parent directory:

```sh
fgfs --aircraft-dir="$PWD/Aereon-26" --aircraft=Aereon-26
```

- Open the throttle about a quarter and hold `s` to start. The propeller
  is fixed-pitch and the gear stays down.
- Use a long runway. Start easing the nose up near 46 KIAS and expect
  liftoff around 50–55 KIAS. Keep the climb shallow and let the speed build.
- Use rudder with roll inputs to keep the slip/skid ball centred. The
  panel also provides airspeed, altitude, vertical speed, magnetic
  heading, RPM and fuel remaining in pounds.

## Model basis

The hull stations were estimated from the three-view in William Miller's
[*The Dynairship*, figure 2](https://ntrs.nasa.gov/citations/19760007965)
and checked against [Aereon's 1971 takeoff photograph](https://aereoncorp.com/pages/aereon26.html).
The model uses a 27 ft 6 in length excluding the pitot boom, a 22 ft 4 in
span, and a 1,200 lb loaded test weight.

The historical report does not publish the detailed test data. The
JSBSim aerodynamic coefficients, inertia, propeller curves, and ground
effect are estimates; the cockpit layout is representative.
`python3 Aereon-26/Models/build_mesh.py` rebuilds the included AC3D mesh
from the parent directory. Python is only needed to rebuild the mesh.
