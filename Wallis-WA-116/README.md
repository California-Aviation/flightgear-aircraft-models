# Wallis WA-116 Agile

![WA-116 in FlightGear](thumbnail.jpg)

From the parent directory, start on a runway:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Wallis-WA-116 --airport=PHNL --runway=08R
```

## Flying the model

The throttle drives the pusher. The main rotor turns freely in flight. Use
**Help → Aircraft Checklists** and watch the third dial for rotor RPM.
The three-pointer altimeter beside the airspeed indicator reads feet;
set pressure in inHg with its knob. The FT display repeats indicated altitude.

1. Leave the brake set and the stick centred. Tap **s** for the engine start.
   At about 2,100 engine RPM press **r** once to engage the prerotator.
2. Wait about 27 seconds for 420 rotor RPM. **Shift+B** releases the parking
   brake and disengages the prerotator. Check that CLUTCH changes from 1 to 0.
3. Advance to full throttle over three seconds with about one-third aft stick.
   Use pedals to keep straight. Expect the rotor to slow to about 355 RPM
   before it accelerates again. Lift-off is near 45 KIAS.
4. Climb toward 65 KIAS. Ease the stick forward to accelerate. For the
   approach, centre the stick and try 32% throttle. Adjust for 45 KIAS and
   about 400 ft/min down. Round out low, reduce power and lower the nose.
5. Use **b** to brake, then **Shift+B** to park and **Shift+S** to stop.
   The rotor coasts down. The automatic rotor brake acts below 140 RPM.

## Configuration and tests

This single-seat civilian model uses a 3.4 m airframe, 6.20 m two-blade
rotor, exposed 72 hp Wallis-McCulloch 4318A and fixed-pitch pusher. The
default load is 116 kg empty, an 80 kg pilot and 26.3 kg of fuel, below
the published 249 kg gross weight.

In FlightGear 2020.3 at PHNL in calm air the model lifted off at about
45 KIAS, climbed through 61 KIAS at about 820 ft/min, descended through
42 KIAS at 430 ft/min and landed and stopped. In the descent the free rotor
turned at about 417 RPM. Published figures include 87 kt maximum and
56 seconds to 1,000 ft. A separate YASim run at constant sea-level density,
with the head stabilised in pitch and roll, gave about 90 kt in level flight
and 1,200 ft/min at 66 kt. It reached 1,000 ft about 56 seconds after lift-off.
That run omitted heading correction and used constant fuel mass.

YASim calculates rotor torque, thrust and RPM. A simulated ground drive
provides prerotation. Pitch and bank feedback approximate the stabilising
head, with up to 5° of bank correction when roll and yaw controls are centred.
The blade properties, steering, panel, two-stroke engine performance and
mass distribution are approximations. Use ground starts and the default load.
Speeds and procedures are for this simulator model only.

## Provenance

The [WA-116 history, specifications and photograph](https://en.wikipedia.org/wiki/Wallis_WA-116_Agile)
guided the dimensions, powerplant, rotor and open tubular frame. The summary
cites *British Civil Aircraft since 1919*, volume 3, and *Flight*, 31 March
1966, “The Wallis Autogyros”. The yellow pod and tail carry original markings.

California Aviation developed this package with AI assistance in 2026.
`python3 -B dev/build_wa116.py` regenerates the original mesh, artwork, XML,
Nasal controls and checklists from the development tree. It uses the project's
shared geometry and panel helpers, Pillow and DejaVu Sans Bold. The existing
Tercel and tip-driven rotorcraft informed the YASim control setup. FlightGear
supplies the altimeter, electrical system, display font, piston and rotor sounds. The
thumbnail is a cropped FlightGear screenshot. No reference photographs,
fonts or sound samples are bundled.

## License

California Aviation licenses its original package files, documentation and
contributions to the thumbnail under the [GNU General Public License, version
3 only](COPYING), without warranty. Third-party sources, FlightGear assets
and scenery retain their own terms.

`SPDX-License-Identifier: GPL-3.0-only`
