# de Havilland Sea Vixen FAW.2

**Status: carrier equipment and crew iteration (0.2.0).** Press **o** to toggle the animated centreline arrestor hook; the mesh follows the native YASim hook position. The pivot and travel are approximate, based on the [FAW.2 airframe description](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/30/02/1d/al38/scan1/ap101b-3002-1d-al38-scan1-0.pdf) and [walkaround photos](https://www.thunder-and-lightnings.co.uk/seavixen/walkaround.php). The pilot and observer now have separate loading entries. Cable capture and carrier landings are untested.

## Full-flight trial

FlightGear 2020.3.18, calm air, scripted pilot, Honolulu runway 08R. At 65% initial fuel, the Sea Vixen took off, climbed to about 80 ft above the runway, and landed straight ahead at 133 knots indicated with about 3.5 ft/s of sink. It stayed on the runway through rollout to below 3 knots groundspeed. An earlier trial touched down too far along the runway and overran.

A subsequent right-hand circuit returned to 08R at 138 knots indicated with 3.6 ft/s of sink and rolled below 3 knots groundspeed with about 5,900 ft of runway remaining.

On FlightGear’s stock moving Nimitz, a scripted approach at 65% initial fuel contacted the deck at 149 knots indicated and 5.9 ft/s of sink. With wheel brakes off and the hook down, the aircraft arrested; on the matched approach with the hook up, it ran off the deck. Adjusted approaches also arrested with a main wheel touching first at 149–150 knots indicated. In the final repeat, the aircraft slowed below 1 knot relative to the ship and remained on deck on all three wheels.

## To do

- [ ] Compare the canopy, observer hatch and boom profiles with [Navy Wings’ XP924](https://navywings.org.uk/portfolio/sea-vixen/).
- [x] Add the YASim arrestor hook and separate pilot and observer loading.
- [x] Verify arrestor hook engagement on a moving carrier.
- [ ] Add wing folds and gear doors; check deck clearance across pitch attitudes.
- [ ] Compare low-speed handling and the arrest approach with FAW.2 notes.
