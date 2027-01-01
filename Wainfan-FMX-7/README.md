# Wainfan FMX-7 BatRay

FlightGear 2020.3 or later. Add the directory containing `Wainfan-Batray` to the launcher's aircraft search path, or run these commands from that directory:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Wainfan-Batray --airport=PHNL --runway=08R
fgfs --fg-aircraft="$PWD" --aircraft=Wainfan-Batray --airport=PHNL --altitude=4500 --vc=74
```

## Controls

Open **Help → Aircraft Help** or press **?**. Ground launches are cold with the parking brake set. Leave mixture rich, close the throttle and press **s** once. Release the parking brake with **Shift+B** when ready; hold **b** for wheel brakes. **Page Up / Page Down** adjusts throttle, and **m / Shift+M** enriches / leans mixture. The gear is fixed.

Use the joystick or arrow keys for pitch and roll, **Insert / Enter** for rudder, and **Home / End** for nose-down / nose-up trim. **v / Shift+V** cycles views, including **Instrument Panel View** and the side-by-side **Passenger View**; **Ctrl+V** returns to the pilot. The attitude and heading instruments run from the battery supply.

## Fidelity and limits

The BatRay is Barnaby Wainfan's side-by-side two-seater with a nose-mounted Jabiru 3300. [Wainfan's rendering](https://wainfan.co/media/batray.jpg) shows the flat windshield panes built into the faceted lifting body. Its matching left and right corners constrain the perspective and relative proportions. The [June 2024 frame photos](https://barnabywainfan.substack.com/p/batray-rivets-going-in) and [mated-frame photo](https://barnabywainfan.substack.com/p/welcome-to-the-new-home-of-the-facetmobile) show the tube junctions, broad, nearly flat underside, and breaks in the outer profile. The [final-tail wind-tunnel photo](https://barnabywainfan.substack.com/p/fmx-7-name-announcement) confirms the inverted V.

The mesh represents the covered aircraft, using a mirrored half-airframe with those features. The main rear deck starts at a narrow edge above the windshield, widens aft, and falls about **1 in 3** in a single plane. It ends at the inboard ends of the elevons, leaving the outer wing panels outside the deck as shown in the [wind-tunnel test photos](https://barnabywainfan.substack.com/p/major-update-on-fmx-7-project). The span is about **7.0 m (23 ft)** and the length about **6.9 m (23 ft)** from nose to tail. The tail has vertical uprights and a rear-view opening of about **87°**. These are model dimensions, not published dimensions. The [cockpit bulkhead](https://barnabywainfan.substack.com/p/batray-update-and-3d-printed-tooling) and [landing gear build](https://barnabywainfan.substack.com/p/batray-update-and-upcoming-eaa-webinar) guide the seat and gear placement. The actual belly contour, glazing tint, control hinges, cockpit fittings and precise scale are approximate.

In plan view the nose is flat across the engine face. From each corner the leading edge runs straight past the cabin to the first break, followed by two segments of increasing sweep. The main underside is flat, with separate nose and leading-edge ramps forward of it. These contours are estimates from the frame and wind-tunnel photos.

The flight model retains estimated aerodynamic coefficients, weights and balance. Verified in FlightGear 2020.3.18: cold start, takeoff and initial climb, working gyros, powered air start, and pilot, passenger and panel views. Landings and full-scale performance are unvalidated.
