# Wainfan FMX-4 Facetmobile for FlightGear

This prototype models N117WD, the single-seat lifting body that first flew in
1993. The white faceted hull, wraparound glazing, twin tip fins, elevons and
exposed fixed tricycle gear are based on the original aircraft. The cockpit
has working airspeed, altitude and vertical-speed indicators.

![The FlightGear Facetmobile prototype](preview.jpg)

## Run

From the directory containing `Facetmobile/`:

```sh
fgfs --aircraft-dir="$PWD/Facetmobile" --aircraft=Facetmobile
```

Select an airport with installed scenery. Set the throttle about a quarter
open and hold **S** until the engine catches, then release the parking brake
if set (**Shift+B**). Use the standard pitch, roll and rudder controls; the
model mixes pitch and roll into the two elevons. Start with a gentle rotation
around 40 KIAS and keep the wings level through liftoff. **V** cycles to
external views, and **H** cycles the standard HUD.

## References and assumptions

- [Barnaby Wainfan's Facetmobile notes](https://wainfan.co/#facetmobile):
  19 ft 6 in long, 15 ft span, 370 lb empty, 620 lb normal gross and 740 lb
  maximum gross; a Rotax 503 DC rated at 46 hp in N117WD. The prototype
  loads at 620 lb with a 190 lb pilot and 10 US gallons of fuel.
- [*Feasibility Study of the Low Aspect Ratio All-Lifting Configuration as a
  Low-Cost Personal Aircraft*](https://wainfan.co/media/pavreport.pdf),
  February 2004, prepared for NASA Langley. Figure 4.0.1 gives the photo and
  three-view used for the mesh; Table 6.4.1.1 gives the 214 ft² reference
  area. Section 4 reports about 80 knots cruise, 96 KTAS maximum at
  4,000 ft and 750 ft/min climb. The flight test reported a steady
  high-angle-of-attack descent with the stick fully aft.

The JSBSim model uses the report's parasite drag area and a lift-dependent
drag term. Its lift curve, control and damping derivatives, mass distribution,
and fixed-pitch propeller tables are estimates. In a JSBSim check near
4,000 ft, the model held about 89 KTAS at full power in nearly level flight.
In a calm runway test at KSFO, it climbed at about 840 ft/min at 55 KIAS.
At full aft stick with the engine off, it settled near 30° angle of attack,
31 KTAS and 1,150 ft/min down. The simulation does not model the reported
buffet or validate the original aircraft's departure resistance. The default
FlightGear airspeed indicator does not reproduce the real aircraft's pitot
error at high angles of attack.

`Models/build_mesh.py` regenerates `Models/fmx4.ac` with Python 3 and the
standard library. The generated mesh ships with the aircraft, so Python is
not needed to fly it.

The former Facetmobile 912P is now the [FMP-1](../FMP-1/README.md), a separate aircraft.
