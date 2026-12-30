# Folland Gnat T.1 — XR977

**0.3.0 — Red 3, RAF Kemble.** The tandem cockpit and enlarged wing identify the trainer. The model follows the [RAF Museum history of XR977](https://www.rafmuseum.org.uk/documents/collections/85-A-146-HS-Gnat-T-1-XR977.pdf) and [photograph of the preserved aircraft](https://www.flugzeuginfo.net/galleryphoto_en.php?photoid=6698), with the long nose probe and slipper tanks removed. [Period profiles](https://www.thunder-and-lightnings.co.uk/gnat/profiles.php) helped place the markings.

## Flying the model

From the directory containing `Folland-Gnat`, start cold on an installed runway:

```sh
fgfs --fg-aircraft="$PWD" --aircraft=Folland-Gnat --airport=PHNL --runway=08R \
     --prop:bool:/sim/gnat/cold-start=true
```

Omit the last option for the usual running start. Air starts with `--vc` of 200 kt or more initialise gear up and estimate clean trim from the starting speed. Retrim for the actual load and power. Press **v** to cycle through the views, including the instructor’s seat and a closer view of the front panel. Both stations use the same flight controls.

- Close the throttle and tap **s**. Keep it closed for the 17-second start. Check for about 36% RPM and allow the gyros to settle. **Shift+B** releases the parking brake.
- **[ / ]** move the flaps in 10° steps. Take off with 0° or 20°. Raise the nose gently at 100 kt, aim to lift off near 135 kt, select **g** above 145 kt and raise the flaps before 200 kt. Retrim as speed builds.
- With gear up, **Ctrl+B** toggles the intermediate airbrake position (three reds). **G** selects full extension (three greens). Allow seven seconds for full travel. Retraction from down is inhibited below 140 kt.
- **o** toggles display smoke; **Shift+O** cycles white, red and blue. Each start of the simulation gives about 210 seconds of white and 40 seconds each of red and blue. The model times the supplies separately and allows one colour at a time.
- With 50° flap, maintain 150 kt on approach, slowing to **140 kt at the threshold**. Aim for 130–135 kt at touchdown. Lower the nose gently before braking. The narrow track makes abrupt braking risky.

## Airframe and systems

The [general arrangement and leading particulars](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/1a/ap101b-1801-1a-s0.pdf) give 24 ft span, 10 ft 6 in height and 37 ft 10 in overall length including the pressure head. The model spans 7.32 m and is 9.68 m long without the probe. Its uncompressed height is 3.24 m. The new mesh follows the high wing, rounded tips, low tailplane, swept fin, stepped seating, curved hood, side ducts and recessed jet pipe. It carries the nose flash, RAF lettering, roundels, fin colours, flag and serial. Small badges and stencils are omitted.

| Quantity | 0.2.0 | 0.3.0 | T.1 reference |
| --- | ---: | ---: | ---: |
| YASim wing area | 10.84 m² | 16.26 m² | 175 ft² |
| Dihedral / incidence | +1.72° / +1.6° | −5° / 0° | −5° / 0° |
| Tailplane area | 5.30 m² | 3.45 m² | 37.1 ft² |
| Main wheel track | 2.10 m | 1.55 m | 5 ft 1 in |
| Basic weight | 5,560 lb | 5,900 lb | approx. 5,900 lb |
| Maximum takeoff weight | 8,700 lb | 9,700 lb | 9,700 lb display limit |
| Internal engine fuel | 2,100 lb | 1,888 lb | 1,888 lb Avtur, smoke installation |

The straight wing and tailplane reference edges give 40° and 46° sweep at quarter chord. YASim uses mid-chord sweep. The [loading tables](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/1a/ap101b-1801-1a-s2-c3a.pdf) place the pilots at 97 and 144 in and the combined fuel load at 195.77 in. Two 180 lb crew and full Avtur give 8,148 lb, with the simulated CG 5.015 m aft of the nose. The [display modifications](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-appa.pdf) isolate the No. 2 tanks for smoke. Diesel and dye mass, fuel transfer and the change in CG with tank sequencing are omitted. The normal landing limit is 8,100 lb.

The [undercarriage drawings and rigging instructions](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/1a/ap101b-1801-1a-s3-c5.pdf) specify airbrake stops 55° from up for the nose unit and 30° for the mains. The model moves the actual YASim gear to these stops, with additional drag for the fairings. The twin nose wheels retain simulated steering in place of free castoring. The [powered controls](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p1-c5.pdf) are approximated by speed-dependent stick gearing, a 3.5° tailplane datum shift beyond the airbrake stop and 28°/16° aileron limits. The display aircraft changes limits at 190 kt with gear locked down, 140 kt otherwise.

## FlightGear checks

FlightGear 2020.3.18, calm air at Honolulu, runway 08R or nearby air starts, two crew. Scripted inputs controlled pitch, roll and power. Distances are approximate integrals of ground speed. The earlier 120–121 kt touchdowns and right-hand circuit were flown in 0.2.0.

| Test | Reference | Observed in 0.3.0 |
| --- | --- | --- |
| Clean takeoff, full fuel | About 135 kt; 2,275 ft ground run and 3,550 ft to 35 ft at sea level, 15°C | 137 kt, 1,805 ft and roughly 3,000 ft respectively. Acceleration is high; the display fit is lighter than the standard 8,400 lb trainer. |
| 20° takeoff, 70% fuel | About 135 kt | 135 kt after 1,660 ft |
| Full-flap descent at threshold speed | 140 kt at all weights without slipper tanks | At 35% and 90% initial fuel, 141.0 and 138.6 kt respectively, about 730 ft/min down, normalised elevator trim −0.088 and −0.160. |
| Straight-ahead landing, 69% initial fuel | 130–135 kt; 3,200 ft dry ground run at 7,850 lb with maximum braking, no chute | 132.5 kt, upright to 1.9 kt in about 3,200 ft. This run was lighter (about 7,530 lb) and used 68% braking. An earlier hard touchdown at 137 kt caused a brief wing drop. |
| Clean full-power level flight | [525 kt at sea level](https://www.thunder-and-lightnings.co.uk/gnat/history.php) | 516 kt indicated near 535 ft after 70 seconds, still accelerating slightly. The solve target is 525 kt. |
| Full aileron | About 210°/s at Mach 0.8 | About 215°/s at Mach 0.78 after roll acceleration, down from over 330°/s in the first revised-wing trial. |

The original jet left both gyro instruments unpowered. On cold start, **s** brought the Orpheus to idle and both attitude and heading gyro spin values rose from zero to above 0.99. The [alternator](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p1-c1.pdf) is represented by 5 inHg equivalent suction above 30% RPM for the stock instruments. YASim’s jet still idles internally during the simulated start; the throttle, RPM display and engine sound are gated. The start sequence omits the ground air supply and individual switches.

Keyboard tests covered the flap stops, gear interlock and airborne **Ctrl+B → G → g** sequence. Measured extension fractions were 0.573 / 0.278 / 0.278 at the airbrake stop, then all 1 and all 0. All three smoke colours were visible. The [cockpit layouts](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p6-c1.pdf) are simplified, with common FlightGear instruments. The display selector, hydraulic system and gear motion are approximations. The brake parachute housing is visual only.

YASim completes the solve with the existing “possible convergence problem” warning. Further checks should cover the short takeoff run, landing damping, glide, sustained climb, high-Mach handling and a full circuit in this version.

**Operating references:** AP 101B-1801-15 [starting and takeoff](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p3-c1.pdf), [handling](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p3-c2.pdf), [landing](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p3-c3.pdf), [operating data](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p5-c1.pdf), [undercarriage and airbrakes](https://scottbouch.com/rtfm/uk/codified/ap-ad-dap/101/b/18/01/15/ap101b-1801-15-p1-c6.pdf) and [flight reference cards](https://hang-out.co.uk/uploads/Gnat-T-Mk-1-FRCs.pdf).
