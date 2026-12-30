# Northrop YB-49

FlightGear 2020.3 or later. Add the directory containing `Northrop-YB-49` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Northrop-YB-49 --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Northrop-YB-49 --airport=PHNL --altitude=4500 --vc=200
```

## Controls

Open **Help → Aircraft Help** or press **?**. Ground launches are cold with the parking brake set. Close the throttles and press **s** once to start all eight J35s. Release the parking brake with **Shift+B** when ready. Hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle; **g / Shift+G** raises / lowers gear.

Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for yaw via the split drag rudders, and **Home / End** for nose-down / nose-up trim. Use the main pilot view for approach. **v / Shift+V** cycles through views, including **Instrument Panel View** and the lower **Copilot View**. **Ctrl+V** returns to the main pilot view. The gyros run from the battery supply. The four dual-needle tachometers read N2 percent for all eight engines.

## Fidelity and limits

The lower, stepped instrument panel follows Fig. 1-34, p. 30, of the [28 February 1949 YB-49 Flight Operating Instructions](https://www.generalstaff.org/CDA/Air/B-49/YB-49_Flight_Operating_Instructions_28-FEB-1949.pdf#page=31). The [period cockpit photograph](https://aviadejavu.ru/Images6/AE/AE03-4/10-2.jpg) and [test pilot Robert Cardenas’s account](https://historynet.com/northrops-radical-flying-wing-bomber-of-the-1940s) show the raised pilot beneath the bubble canopy, the lower starboard copilot behind framed glazing, two control wheels and a shared throttle quadrant.

The [1948 parts-catalog three-view](https://commons.wikimedia.org/wiki/File:Northrop_YB-49_3-view_line_drawing.png) and [National Museum of the USAF photographs](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/858861/northrop-yb-49/) guide the crew nacelle, wing outline and fences, flush intakes, eight exhausts, and twin-wheel main gear. The model retains the 172 ft span, 53 ft 1 in length and eight 4,000 lbf Allison J35s.

The panel uses representative FlightGear instruments and simulated N2 and fuel readouts. The radio and approach indicators, wing slots and fuel management are simplified or omitted. Maximum speed, directional oscillation and landing performance have not been validated.

In FlightGear 2020.3.18, the pilot could see the threshold and centerline of PHNL runway 08R with the gear down at 155 KIAS and about 500 ft AGL. Compared with the old model on a similar approach, the panel sits well below the runway and the canopy framing clears the forward sightline. Also verified: all-eight-engine cold start, takeoff and initial climb, gear retraction and extension, working gyros, powered air start, and both additional interior views and Aircraft Help.

FGAddon also offers an independent [YB-49 package](https://mirrors.ibiblio.org/flightgear/ftp/Aircraft-2024/Northrop-yb49.zip).
