# NASA Hyper III

**First cut (0.1.0).** Represents the 1969 remotely piloted glide configuration, with the small wing fixed in its deployed position, twin canted fins and landing skids. The simulator provides a forward view for convenience. The initial dimensions use NASA’s 32 ft length and 18 ft span figures; published accounts differ.

## Fly

From this aircraft directory, start near the model’s trimmed glide at 84 knots indicated:

```sh
fgfs --fg-aircraft="$PWD/.." --aircraft=NASA-Hyper-III \
     --lat=34.95 --lon=-117.93 --heading=240 --altitude=7500 \
     --vc=84 --glideslope=-15.5 --pitch=-11
```

Press **v** for exterior views. The model is unpowered and the skids are fixed. Use pitch trim to hold your chosen glide speed.

## Rebuild

From this directory: `python3 -B ../utils/build_lifting_bodies.py NASA-Hyper-III`.

## Landing trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. Hyper III glided from about 1,500 ft above the runway, touched down on the main skids at 58 knots indicated with about 7 ft/s of sink, and stayed on the runway to below 3 knots groundspeed.

In a separate scripted glide check, JSBSim's reported lift and drag gave L/D values of 3.7, 3.8, and 3.7 at 5°, 7.5°, and 10° angle of attack, respectively. This is consistent with a best L/D of about 4. The check does not establish the full glide polar or historical skid friction.

## Next steps

- [ ] Refine the wing, skid and fin geometry against [NASA’s photo record](https://www.nasa.gov/image-article/hyper-iii-remotely-piloted-research-vehicle-2/).
- [ ] Compare the full glide polar with flight data and refine the skid touchdown response.
- [ ] Add a ground pilot station view and a helicopter release scenario.
