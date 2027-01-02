# Gloster E.28/39 Whittle for FlightGear

Select **Gloster E.28/39 Whittle** (`--aircraft=whittle`). Add the parent
of `Gloster-Whittle` to the aircraft search path. Tested with FlightGear
2020.3.18. See **Help → Aircraft Checklists** for the four phase checklists.

This represents the early **Power Jets W.1**, rated at 850 lbf. The ASI
shows tens of mph; use the inner scale above 280 mph. Check fuel in
**Fuel and Payload**. The parking brake starts set. Press `s` once at idle,
wait 10 seconds for 4,000 rpm, then use `B` to release and `b` to brake.
`}` toggles engine power. Airborne starts have the engine running.

Use one third flap (`]` once), neutral trim and 16,500 rpm for takeoff.
Begin easing the nose up at 85 mph. On final aim for 100 mph (87 kt).
With full flap and a heavy aircraft, try 12,500 rpm and adjust for descent.
**Decide on a go-around early.** Hold speed as thrust builds; wait for
positive climb before raising the gear. Retract flaps in stages as speed
increases through 105–110 mph. Expect some loss of lift.

## Assessment and checks

The original model combined the early engine with 816 lb of fuel, no
separate pilot load and a tachometer driven by percentages. The revised
model carries 648 lb (81 imperial gallons at an assumed 8 lb/gal), a 170 lb
pilot and 2,886 lb empty weight, totalling 3,704 lb. YASim wing span is
8.84 m. Its revised wing, stall and elevator settings give an approach
elevator of −0.32 and CG at 33% MAC. The standalone solver finishes with a
possible convergence warning, also present in the upstream aircraft.

`Nasal/jet.nas` sequences starting, gates YASim thrust, powers the gyros
and estimates rpm and oil temperature. Use `engines/engine/jet-running`
to check cutoff: the generic YASim jet `running` flag stays true. The ASI
artwork now reads 10 at 100 mph. The attitude indicator uses gyro roll
and a limited pitch cue.

Scripted tests in calm air at PHNL 08R with full fuel gave liftoff at about
102 mph after 629 m. In a separate full-flap descent at approximately
3,200 ft, 12,570 rpm gave 101 mph and about 700 ft/min down. Applying
full power took about nine seconds to establish a sustained climb in that
test. A separate landing gave main-wheel contact at 68 kt (78 mph).
Also checked rollout, start and cutoff, gear and flaps, canopy, panel and
the checklist dialog. These speeds and procedures are simulator guidance.
The 294 KTAS cruise solve point at 10,000 ft is a calibration assumption;
maximum speed, endurance and stall behaviour have not been flight-tested
throughout the envelope.

## Sources

- Emmanuel Baranger's FGAddon `Gloster-Whittle`, revision 20251206.
  See `Read-Me.txt` for credits and `COPYING` for the licence.
- [Aviation History](https://www.aviation-history.com/gloster/e2839.html),
  [History of War](https://www.historyofwar.org/articles/weapons_gloster_e28_39.html)
  and [GlobalSecurity](https://www.globalsecurity.org/military/world/europe/history/gloster-g40-specs.htm)
  for configuration and performance context. Later engine fits had different ratings.
