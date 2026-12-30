# Horten Ho 229 V3

FlightGear 2020.3 or later. Add the directory containing `Horten-229` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Horten-229 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Horten-229 --airport=PHNL --altitude=4500 --vc=175
```

## Controls

Open **Help → Aircraft Help** or press **?**. Ground launches are cold with the parking brake set. Close both throttles and press **s** once to start both Jumos. Release the parking brake with **Shift+B** when ready. Hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **g / Shift+G** raises / lowers gear.

Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for yaw via the split drag rudders, and **Home / End** for nose-down / nose-up trim. **v / Shift+V** cycles views, including Instrument Panel View; **Ctrl+V** returns to the cockpit. The attitude and heading instruments run from the battery supply.

## Fidelity and limits

The 16.76 m finless wing, twin Jumo installation and large nosewheel represent a hypothetical completed V3. The [Smithsonian airframe](https://airandspace.si.edu/collection-objects/horten-h-ix-v3-ho-229/nasm_A19600324000) was unfinished and never flew. The powered V2 test history cannot validate V3 performance. Wing contours, the cockpit and drag-rudder response are approximate.

Verified in FlightGear 2020.3.18: cold start, initial climb, gear retraction, working gyros and powered air start. Landing and high-speed handling remain untested.

## Compare with FGAddon

The independent [FGAddon Horten Ho IX package](https://mirrors.ibiblio.org/flightgear/ftp/Aircraft-2024/Horten-Ho-IX.zip) is installed alongside this model in `Horten-Ho-IX`. Its aircraft ID is `ho-ix` and it uses YASim. Use the same runway and weather when comparing the two:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=ho-ix --airport=PHNL --runway=08R --wind=0@0
fgfs --fg-aircraft="$PWD" --aircraft=Horten-229 --airport=PHNL --runway=08R --wind=0@0
```

FGAddon 1.8 loaded in FlightGear 2020.3.18. Its contoured, period-style panel is fully visible in the default cockpit view. The local version's simplified cockpit can obscure some lower instruments. The add-on documents a running start with brakes set; the local JSBSim model starts cold. Both have their own in-app help.
