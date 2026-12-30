# Mooney M20F Executive with 201 windshield

A FlightGear/YASim variant of Emmanuel Baranger's Mooney M20M Bravo. The
exterior keeps the swept windshield to represent the 201 retrofit, with a
shorter cowling and tailcone, a 35 ft wingspan, and a two-blade propeller.
The later-style one-piece rear side windows and the donor's cockpit layout
are retained. The airspeed indicator is in knots and uses the
[105 mph flap limit and 200 mph redline](https://manualslib.com/manual/2017109/Mooney-M20f.html?page=19)
as its reference. Flap limits vary by serial number.

## Load it

In the launcher, add the directory containing `M20F` under **Add-ons →
Additional aircraft folders** and select **Mooney M20F Executive (201
windshield)**. From that same directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=M20F
```

For a runway start with the scenery bundled with FlightGear 2020.3, append
`--airport=PHNL --runway=08R`. For a cold start, set mixture rich and prop
full forward, crack the throttle, press `}` to configure the electrical
system and magnetos, then hold `s` to crank. Use `g` for gear, `[` / `]` for
flaps, and `v` to cycle views.

Press **Shift+C** to toggle the cowl flaps (listed in Aircraft Help, `?`),
or drag the **COWL FLAPS** lever on the lower panel, left of the radios:
down to **OPEN** for taxi, takeoff and full-power climb; up to **CLOSED**
for cruise and descent. Both lower-cowl doors start open. Opening them
adds a little drag and increases cylinder-head cooling. Watch the CHT
gauge: the temperature responds over minutes, depending on power,
airspeed and outside temperature. The drag and cooling effects are
simulation estimates.

The late-M20F-style center quadrant has throttle (black), propeller RPM
(blue), and mixture (red) levers. Drag up to move a lever forward.

## Flight model

The model uses a normally aspirated, 200 hp Lycoming IO-360-A1A, a
constant-speed propeller, a nominal 1,640 lb empty weight, and a 2,740 lb
gross weight. There are two 32 US gal usable wing tanks and separate loads
for each seat and the baggage compartment. Set them in FlightGear's fuel
and payload dialog.

The clean cruise calibration point is **145 KTAS at 7,500 ft**, at
approximately 2,190 lb with the prop set to 2,450 RPM. The FlightGear
2020.3.18 test at that point indicated about 22 inHg and 10.6 US gal/h
with the mixture leaned. Cruise drag and low-speed handling are estimates.
The model doesn't reproduce a particular serial number's weight and
balance, panel, or modifications.

References: [FAA Type Certificate Data Sheet 2A3](https://drs.faa.gov/browse/excelExternalWindow/6EA0F05ECCA8304486258305006833CF.0001),
[LASAR 201 windshield retrofit](https://lasar.com/mods), and
[M20F owner cruise reports](https://mooneyspace.com/topic/24566-m20f-w201-mods/).
The original aircraft assets are credited to Emmanuel Baranger; see
[`COPYING`](COPYING).
