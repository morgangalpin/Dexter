# 008 — Assembly

This document is the procedure that builds the parts in [007-Bill-of-Materials.md](007-Bill-of-Materials.md)
into the robot specified in [004-Mechanical-Architecture.md](004-Mechanical-Architecture.md). It is a
**derived artifact** — regenerate it when the mechanical design changes. Its step text descends from the
upstream [HD Build Notes](https://github.com/HaddingtonDynamics/Dexter/wiki/HD-Build-Notes), corrected
against the model set wherever the two disagree; that page also lists the parts each subassembly consumes,
which is a second witness to [007](007-Bill-of-Materials.md)'s quantities. Steps for subassemblies with an
open item (the bolted base, the differential, the revised link lengths) are the current procedure of
record; confirm the corresponding [009-Design-Completion.md](009-Design-Completion.md) item before
committing irreversible work (cutting CF, pressing strain-wave splines). A from-scratch build ends
with the firmware/calibration bring-up in [008.12](#00812-firmware-configuration-and-calibration).

## Assembly order

```mermaid
flowchart TD
    B[008.2 Base] --> D[008.4 Main Pivot]
    C[008.3 Harmonic Drive Motors] --> D
    D --> E[008.5 Arm Body]
    E --> F[008.6 Differential]
    F --> G[008.7 End Arm Hub]
    C --> H[008.8 External Gear]
    A[008.1 Tube Spans] -.->|step 1 before 008.5 closes the bore| E
    E --> A
    G -.->|steps 1–6 before 008.1 step 5| A
    H -.->|steps 16–19 in 008.1 step 5| A
    F -.->|Diff Body A before 008.1 step 8| A
    A --> I[008.9 Belts]
    G --> I
    H --> I
    E --> J[008.10 Wire Harness]
    I --> J
    J --> K[008.11 Tool Interface]
    K --> L[008.12 Firmware & Calibration]
```

## General tools and consumables
- Threadlocker, medium and low strength ([C-804 and C-811](007.1-Parts-Catalog.md#8-consumables-and-tooling)).
  No adhesive is used ([004.1 § Joint policy](004.1-Joints.md#joint-policy))
- Rubber mallet; a short aluminum strake as a bearing drift; bearing/arbor press (for strain-wave flex-spline
  pressing)
- Wave-generator depth-setting tool (a shop-made depth gauge; confirm form during 008.3)
- Cordless drill with small chuck (reaming; improvised reamer from cut pin stock), and a 2.1 mm jobber
  drill for the differential's CF rod ([008.6](#0086-differential) step 16)
- Soldering iron, solder, heat-shrink, wire strippers
- Phillips and small flathead screwdrivers (the flathead spins M2 nuts too small for a wrench)
- **Grounded anti-static wrist strap** whenever handling the FPGA board (present from 008.10 onward)
- WinSCP and PuTTY (or equivalent) for 008.12

**Conventions.** The tightening and torque conventions in
[004 § Materials and construction methods](004-Mechanical-Architecture.md#materials-and-construction-methods)
apply to every step below and are not repeated per step.

---

## 008.1 Tube Spans
Parts: [007.1](007-Bill-of-Materials.md#0071-span-gauges). Joins each carbon tube to the parts at
its two ends ([004.1](004.1-Joints.md) rows 9 to 12, 18 and 21). Nothing is bonded: each tube bottoms on a
datum at one end and slides at the other, where a span gauge sets the span before a clamp closes (at the
spacer and at L3's far end, the gauge sets the nominal span, and screws then set it against the belts'
tension). The gauges
and the span each one sets are listed in [007.2 § Tooling](007.2-Printed-Parts.md#tooling--span-gauges); each
part's header owns its screws and where they go. Every joint here comes apart for service, and a span can
be re-gauged on the finished arm.

1. Push an M2 nut into each of the Arm Body's six N2 pockets from its bore, out to the pocket's end, before
   [008.5](#0085-arm-body) closes the bore.
2. Slide the L2 tube (#200-005) into the Arm Body's +Y socket and the External Gear spacer (#520-006) into
   its -Y socket, each until it bottoms on the socket's floor.
3. Slide the L2 Tube Collar (#200-007) onto the L2 tube and the Spacer Tube Collar (#200-008) onto the
   spacer, flange first and clamp ears toward the Arm Body's top, until each flange sits on the box's
   face. Screw three M2 × 20 screws through each flange and the box's M1 holes into the N2 nuts, with a
   1.5 mm hex key.
4. Hold each tube on its floor and tighten the collar's M3 × 10 screws across its slit (two on the L2 Tube
   Collar, one on the Spacer Tube Collar), each into an M3 nut pressed into the far ear's trap.
5. Lay SpanGauge_L2 beside the L2 tube, level with its axis, its near end on the L2 Tube Collar's flange.
   Slide the Axis Intersection, built on the tube's end in [008.7](#0087-end-arm-hub) steps 1–6, along the
   tube until the halves' end face meets the gauge's far end, beside the L2 Elbow Collar's sleeve and clear
   of its ears; the collar's flange is trapped inside the halves, so the gauge reads their end face. Tighten
   the collar's two M3 × 10 screws (004.1 row 10). Set the External Gear Mount on the spacer as in
   [008.8](#0088-external-gear) steps 16–19 (row 12): SpanGauge_ExGear sets the nominal span there, and the
   jacks then set it against the belts' tension in [008.9](#0089-belts).
6. Push an M2 nut into each of the End Arm Hub's two side-slot traps above the spigot, from the belt
   channel beside it, past the crush ribs, until it seats. Press an M3 nut into each of the L3 Hub
   Collar's (#420-005) two far-ear traps and start its two M3 × 10 screws across the slit, loose. Slide the
   collar onto the L3 tube (#420-003), flange toward the tube's end and ears up.
7. Slide the tube over the End Arm Hub's spigot until it bottoms on the counterbore's floor, and the collar
   along it until its flange sits on the hub's front face. Drive an M2 × 16 socket-head screw through each
   of the flange's two holes into its nut with a 1.5 mm hex key. Holding the tube on its floor, tighten the
   two clamp screws with a 2.5 mm hex key ([004.1](004.1-Joints.md#links-l2-and-l3) row 18).
8. Push an M2 nut into each of the two adjuster traps in Diff Body A's side bosses, down its slot from
   Body A's top face, past the crush ribs, until it seats; the lower plate's two went in at
   [008.6](#0086-differential) step 13. Set an M2 × 12 socket-head screw into
   each of the L3 Body A Collar's (#730-007) four pockets from the flange's side, its head in the pocket
   and its shank out through the back wall's slot. Press an M3 nut into each of its two far-ear traps and
   start its two M3 × 10 screws, loose. Keeping the four screws in their pockets, slide the collar onto
   the tube's far end, flange toward Body A and ears up, until the tube's end bears on the back wall, and
   tighten the two clamp screws.
9. Slide Diff Body A's spigot into the tube through the back wall until the four screws' tips meet their
   nuts. Turn each in with a 1.5 mm hex key through the flange's front wall, a turn at a time round the
   four, drawing Body A on. Lay SpanGauge_L3 beside the tube, level with its axis, its flat end on the
   hub's front face, and turn the four screws alike until Body A's top plate meets the gauge's arc.
   Measure the gap between the flange's back face and Body A's step face beside each screw, set the four
   alike, and record the gap: [008.9](#0089-belts) step 8 sets L3's span from it
   ([004.1](004.1-Joints.md#links-l2-and-l3) row 21). This comes before 008.9.
10. To take the tube off, first take C-301's loops off ([008.9](#0089-belts) step 7's sub-steps 1 to 3
    in reverse), fit the lower plate again, then turn the four adjusters out together until each comes
    free of its nut, and draw Body A off the spigot; then loosen each collar's clamp screws, and take the
    hub collar's two M2 × 16 out.

## 008.2 Base
Parts: [007.2](007-Bill-of-Materials.md#0072-base).
1. Bolt the Base Mounting Plate to the Base Mount Bottom with the 8 × M6 × 18 mm screws, driven **from
   inside the base** — the heads seat in the flange counterbores, so the plate goes on before anything
   closes the base over them. Pattern and hole sizes:
   [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate).
2. Slide three 133 mm CF strakes into every other slot of the Base Mount Bottom until each bottoms on its
   slot floor. Slide an M2 nut up into each of the 3 pinch traps in the Base Long's bottom face, beside the
   slots the Mount's strakes do not take, until it clicks past the trap's ribs; then put three strakes
   into those slots of the Long — the two parts slide together and lock, and the face the Long stands on
   closes the traps. Nothing is bonded: the Base Clamp (step 5) holds the Mount's strakes down on their floors.
3. Set the Base Long's strakes protruding ~6 mm (1/4") above its top face, so the Base Code Disk has a
   surface to rest against. Drive an M2 × 4 mm set screw into each of the Long's 3 pinch nuts from outside
   its strake column and tighten it onto the strake. To lift the Long off its strakes later, back these
   screws off first.
4. Bolt the plate to the work surface through its 4 × Ø6.6 mm corner holes with M6 bolt, washers, and nut,
   or clamp the same four corners to a T-slot table. The plate must be fixed down, not left resting —
   [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate).
5. Assemble the Base Clamp: place an M3 nut in the hex pocket on one ear and thread in an M3 × 20 mm bolt
   from the counterbored ear. The clamp is installed later, in [008.4](#0084-main-pivot) step 17.

## 008.3 Harmonic Drive Motors
Parts: [007.3](007-Bill-of-Materials.md#0073-harmonic-drive-motors). Builds the base (J1) and pivot (J2)
motor assemblies (repeat for the J3 external-gear motor in [008.8](#0088-external-gear)). Before printing J3's
Flex Spline Attach, measure its motor's body length, set it as `MOTOR_LEN` in
[`exgear_assembly.scad`](../Hardware/Models/500-ExternalGear/exgear_assembly.scad), and print the Attach with the
`hub_drop` that file echoes as `j3_hub_drop` ([007.2](007.2-Printed-Parts.md#printed-parts)).

1. Assemble one drive at a time.
2. Keep each strain-wave drive's top and bottom halves paired — they are matched at manufacture and are not
   interchangeable between drives.
3. Remove first-layer print residue from the Flex Spline Attach.
4. Lubricate, then press the flex spline's hub onto the Flex Spline Attach with a press, its six holes over
   the nubs.
5. Separate them and inspect for print residue pushed into the attachment nubs during pressing; remove any.
6. Clamp the hub, before the Attach goes on the motor, because the screw heads sit in its underside:
   a. Refit the hub over the nubs.
   b. Press an M2 nut into each of the Flex Spline Cap's six traps. Set the Cap inside the cup, its land
      down on the hub and its holes over the nubs.
   c. Drive 6× M2 × 16 mm screws ([C-602](007.1-Parts-Catalog.md#6-fasteners)) up through the Attach's head pockets, the nubs and the hub into the nuts,
      cross-pattern, until snug.
7. Press an M2 nut ([C-604](007.1-Parts-Catalog.md#6-fasteners)) up the Wave Gen Coupler's nut pocket from its open end, and start an M2 × 4 mm grub
   screw ([C-627](007.1-Parts-Catalog.md#6-fasteners)) through the coupler's side hole into the nut, short of the bore.
8. Ream the Wave Gen Coupler's shaft bore and lubricate it.
9. Slide the coupler onto the motor shaft, stub outward, its grub screw over the shaft's flat. It goes on
   before the Flex Spline Attach: its grip is wider than the flex spline hub's bore
   ([DC-19](009-Design-Completion.md#strain-wave-drive-spacing)).
10. Use the depth-setting tool to set the coupler's depth on the shaft: its bottom face the height
    [`630-004_WaveGenCoupler.scad`](../Hardware/Models/600-StrainWave/630-004_WaveGenCoupler.scad) gives
    as `wgc_above_motor()` above the motor face, the same in every joint. Tighten the grub screw onto the
    flat until snug — do not over-tighten the printed coupler.
11. Secure the Flex Spline Attach to the motor over the coupler with 4× M3 × 12 mm socket-head screws
    ([C-610](007.1-Parts-Catalog.md#6-fasteners)). Slide the wave generator onto the coupler's stub,
    into the flex spline, with its hub's outer face the overall axial length
    [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) gives beyond the flex spline's
    mounting face, and tighten its two set screws on the stub. The coupler's grub screw stays reachable
    through the Attach's access hole.
12. Mount the drive's top half, its circular spline, in the joint's Stator Holder (`#110-002`, `#200-002` or
    `#511-002`, printed `config="revised"`):
    a. Press an M3 nut into each of the six hex pockets in the holder's back face and push it to the
       pocket's end.
    b. Seat the circular spline in the recess, stamped "52" outward, with its Ø38 step in the pilot bore
       and its six holes over the pockets.
    c. Drive 6× M3 × 12 mm socket-head screws through the spline into the nuts, cross-pattern, until snug.
       In the Base and Pivot holders the tips stand 1 mm proud of the back face, inside the drive's
       Ø50 circle.

## 008.4 Main Pivot
Parts: [007.4](007-Bill-of-Materials.md#0074-main-pivot). Consumes 2× motor assemblies from
[008.3](#0083-harmonic-drive-motors) and the Base from [008.2](#0082-base).

Nothing in this subassembly is bonded, so every step reverses. The joints are drawn in
[`300-001_MainPivot.scad`](../Hardware/Models/300-Pivot/300-001_MainPivot.scad) (FASTENING), the
cap screws in [`311-001_MotorEndCapBase.scad`](../Hardware/Models/300-Pivot/311-001_MotorEndCapBase.scad),
and the band in [`300-005_MotorBand.scad`](../Hardware/Models/300-Pivot/300-005_MotorBand.scad).

1. Slide the 146 mm CF strakes into the Main Pivot's long-end (J2) slots, then the J1 strakes into its
   short-end slots: the two 126 mm strakes into the slots on the J2 axis's plane, and the two 81 mm strakes
   into the shallow slots across it, which stop below the J2 strakes. Push each until it bottoms.
2. Confirm all eight strakes protrude by about the same distance once seated.
3. Load the Main Pivot's M3 nuts, each slid in until it clicks past its trap's ribs: one into each of the
   4 side-slot traps under the J1 end's holes and the 4 under the J2 end's, from the drum's face; and one
   into each of the J1 drum's 4 strake-pinch traps, up from the base face. Then slide an M2 nut into each of
   the 4 code-disk traps behind the +X body face until it clicks past the ribs, each along its side slot
   from the side face nearest it: two in from the +Y face and two from the −Y face.
4. Press the two Motor End Caps — Base `#311-001` and Pivot `#312-001` — onto two 6810 bearings.
5. Slide the two-sided Pivot Code Disk onto the Main Pivot, flat side facing away from the body, and turn
   it until its four pegs stand over the M2 nuts from step 3; the pegs set its turn. Drive an M2 × 25 mm
   countersunk screw ([C-642](007.1-Parts-Catalog.md#6-fasteners)) through each peg's countersink in the
   disk's flat face into its nut, then tighten the four in a cross pattern until each head sits flush in its
   countersink and the hub's and the pegs' tops are down on the body face. To take the disk off, remove
   the four screws.
6. Bolt each End Cap to its end of the Main Pivot, its notches over that end's strakes: 4 × M3 × 16 mm
   socket head cap screws up through the cap's counterbores into the nuts from step 3, tightened in a cross
   pattern. They clamp the 6810's inner race between the cap and the pivot's face. Orient the long-end
   cap's notch toward the motor-wire hole in the long end (short-end cap orientation is free — its wire
   hole is centered).
7. Slide a Motor Band `#300-005` onto each motor assembly's body to its middle, its nut slots toward the
   motor's rear. Drop an M3 nut into each of its 4 slots and start an M3 × 4 mm set screw in each, its tip
   short of the bore. Feed the two motor assemblies' wires through the side holes and pull them through.
8. Slide each motor into its End Cap between that end's strakes, the strakes under its band's pads, until
   its rear face bears on the cap's seat. Tighten the band's 4 set screws onto the strakes. On the J1 end,
   drive an M3 × 6 mm set screw into each of the drum's 4 strake-pinch nuts from outside and tighten it
   onto its strake. The J2 drum has no pinch: its wall outside the slots is too thin for a nut, so the band
   and the Arm Body's bearings hold J2's strakes.
9. Mount the Main Pivot onto the Base:
   a. From the Base Long's lower end, press a 6810 bearing into the lower bore until it stops on the bore's
      shoulder, whose depth [`120-001_BaseLong.scad`](../Hardware/Models/100-Base/120-001_BaseLong.scad)
      gives (mallet + aluminum drift if it resists). To take it out, drive its outer race down with the
      drift through the shoulder's three drift notches.
   b. Align the Base Code Disk with the 3 strakes and press to snap in.
   c. Push the Base Long, lower end up (wires up), onto the Main Pivot until the Base Motor End Cap's bearing
      bottoms in the Base Long's upper bore, flush with its top face.
   d. Remove the Flex Spline Attach socket-head screws one at a time, adding a #6 washer under each; the
      washers retain the lower bearing's inner race, which runs free on the Attach's land.
10. Mount the strain-wave top in the Base Stator Holder ([008.3](#0083-harmonic-drive-motors) step 12).
11. Slide the Base Stator Holder onto the Base Long strakes, pressing down while occasionally rotating the
    motor shaft.
12. Prepare 3× M3 × 105 mm all-thread: apply threadlocker, thread an M3 nut flush at one end.
13. Slide the Base Stator Holder fully onto the strakes.
14. Slide the 3 all-thread rods into every other hole of the Base Stator Holder from the flange's face, so
    each rod's nut seats in the flange's nut trap.
15. Set the Base Long onto the Base Mount, the Base Stator Holder's flange between them, and rotate until the
    Main Pivot notch lines up with the rods.
16. Add a #6 washer and M3 nut onto each rod and tighten (all 3), keeping the notch aligned.
17. Install the Base Clamp (from [008.2](#0082-base) step 5): remove the Base Long, slide the clamp onto the
    Base Mount until it seats on the shoulder, reinstall the Base Long with the Base Stator Holder's flange fully
    down on the Base Mount's top face, and tighten the clamp — see
    [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate). Measure the
    mounting-face-to-J2 height per
    [009.1 § 3.1](009.1-Performance-Characterization-Protocol.md#test-31-mounting-face-to-j2-axis).
18. Hang the Pivot Skirt `#100-003` from the Main Pivot: an M3 nut in each of the pivot's three lower side
    traps (180° and ±135°), and an M3 screw through each of the skirt's bosses into it.
19. Fit J1's photointerrupter shroud `#821` on the Main Pivot's −Y face, in the gap between the Pivot
    Skirt's round part and the J2 end. It reads the Base Code Disk, which must already be on the Base Long
    (step 9b): the body straddles the disk's edge
    ([`shroud_base.scad`](../Hardware/Models/800-Harness/shroud_base.scad), MOUNT, owns where both parts
    stand).
    a. Press an M3 nut into each of the pivot's two lower side traps on its −Y face.
    b. Slide an M2 nut into each of the plate's (`#821` B) two side-slot traps from its rabbet's face, past
       the ribs, until it seats.
    c. Set the plate on the −Y face, rabbet down toward the Base Long, its counterbored holes over the
       side holes, and drive an M3 × 8 mm socket-head screw through each into its nut with a 2.5 mm hex
       key. The heads sit below the plate's top face, where the body covers them.
    d. Press J1's four T-1 packages into the body's (`#821` A) two beam bores, one from each end of each
       bore, lens toward the disk's slot and flat on the bore's flat.
    e. Set the body on the plate, its slot over the disk's edge, and drive an M2 × 16 mm socket-head screw
       down through each of its two holes into the plate's nuts with a 1.5 mm hex key, to snug. No nails.
    To take the shroud off, back out the body's two screws, then the plate's; the nuts stay in their traps.

**Service.** Each step above reverses. The J1 band's set screws are reached through the Base Long's
windows: turn J1 until a screw faces a window. The J1 strake pinches are reached with the Pivot Skirt off
(step 18). An End Cap's screws are reached once its motor is out (step 8), since the motor's rear covers
their heads.

## 008.5 Arm Body
Parts: [007.5](007-Bill-of-Materials.md#0075-arm-body).

1. Press a 6810 bearing ~38 mm into the Arm Body.
2. Slide the Arm Body over the Pivot Motor and snap in.
3. Remove the M3 × 12 mm socket-head screws one at a time, adding a #6 washer under each, and retighten; the
   washers retain the bearing's inner race on the Flex Spline Attach's land.
4. Mount the strain-wave top in the Pivot Stator Holder ([008.3](#0083-harmonic-drive-motors) step 12).
5. Slide the Pivot Stator Holder onto the Arm Body, pressing while rotating the motor shaft.
6. Tap the 4 Stator Balancers into place with light mallet taps (they are fragile).
7. Assemble the Belt Directors:
   a. Press the 6 MR128 bearings **onto** the belt director shanks, two per body — the shank is the bearing
      bore, not a housing ([007.2](007.2-Printed-Parts.md#arm-body-and-belt-directors--0075)).
   b. Push the Large and Small Belt Directors through front to back.
   c. From the back, screw a Cap into each director's shank with a small flat screwdriver until its disc
      seats on the shank's end, and tighten it there: the disc clamps the two inner races against the
      head. No glue. To service, unscrew the Cap
      ([`belt_director.scad`](../Hardware/Models/200-ArmBody/belt_director.scad) owns the thread and why
      it holds).
8. Idler: press an MR85 into each end of the Belt Director Pulley until its outer race seats on the rib
   between the two seats.
9. Hold the pulley in the D column's gap with an Idler Spacer on each side of it, the upper one against
   the upper plate's inner face over its hole and the lower one over the lower plate's threaded hole, and
   push the Idler Plug in from under the lower plate, tube first: through the threaded hole, the lower
   spacer, both bearings and the upper spacer, into the upper plate's hole, until its thread meets the
   lower plate's. The spacers locate the bearings' inner races, so the pulley cannot drift along the plug
   and turns clear of both plates ([`210-006_IdlerSpacer.scad`](../Hardware/Models/200-ArmBody/210-006_IdlerSpacer.scad)
   owns the end play).
10. Screw the plug up into the lower plate with a small flat screwdriver in its head's slot, from below,
    until the head seats on the plate's underside, and tighten it there to the next click of its detent
    ([004.1](004.1-Joints.md#arm-body-and-end-arm) row 13a owns the joint). No glue. To service, unscrew
    the plug past the clicks and draw it out from below; the spacers and the pulley then come out of the
    gap.
11. Fit J2's reader cap `#822` B under the Arm Body's encoder flap, which is the reader's emitter side;
    `#822` A is not printed. The Pivot Code Disk is on the Main Pivot ([008.4](#0084-main-pivot) step 5)
    and runs in the reader's slot, between the flap and the cap
    ([`822_PhotointerrupterShroudPivot_B.scad`](../Hardware/Models/800-Harness/822_PhotointerrupterShroudPivot_B.scad),
    THE FLAP, owns the reader).
    a. Press J2's two T-1 emitters into the flap's two seats from its top face, lens first, until each
       flange seats, its flat on the seat's flat, and lead its legs out through the top face.
    b. Press the two T-1 detectors into the cap's seats from its outer face the same way, and slide an M2
       nut into each of its two side-slot traps from its outer edge, past the ribs, until it seats.
    c. Slide the cap in radially under the flap, its tongue outside the disk's rim and its detector jaw
       under the disk, until its screw holes stand under the flap's. Drive an M2 × 14 mm socket-head screw
       down through each of the flap's two holes, the flap and the tongue into its nut with a 1.5 mm hex
       key, to snug.
    To take the cap off, back both screws out and slide it out radially; the disk stays in place.

**Service.** The J2 Motor Band's set screws ([008.4](#0084-main-pivot) step 8) are reached through the Arm
Body's windows.

## 008.6 Differential
Parts: [007.6](007-Bill-of-Materials.md#0076-differential). Parametric source in
[`Hardware/Models/700-Differential/`](../Hardware/Models/700-Differential/).

**Before printing:** print `config="revised"`. It carries the 80T inputs and fits the `HDI-940` covers
([004 § Differential interface](004-Mechanical-Architecture.md#differential-interface)), and is unproven on
a physical build until the DC-9 checklist passes. `config="previous"` nets the previous version's 5.625:1
wrist, which does not match `AxisCal` ([DC-12](009-Design-Completion.md#wrist-pulley-rework)). The former `710-002` scale defect is resolved
([DC-11(f)](009-Design-Completion.md#procurement-data)).

1. Insert one 6705 bearing into Diff Body A and one 6703 into its lower plate (`#730-006`); press each to
   seat. Then fit J4's lower two T-1 packages, an emitter (C-704) and a detector (C-705), in Body A's two
   seats beside the arm, lens up: bend each package's legs out at a right angle where they leave its
   flange, toward the arm's side face, set it in through the pulley chamber from below, the lower plate
   being off, and push it up into its seat until the flange bottoms, its flat against the seat's flat and
   its legs lying along the chamber's ceiling. They go in before step 13 puts the pulley in the chamber,
   which then covers them; to change one, take Body B out first.
2. Insert one 6703 into the End Arm Hub; press to seat.
3. Insert 2× 6703 into Diff Body B (one each side); press to seat.
4. Insert 2× MR128 into the Diff Gear Shaft (one each end); press each to its seat's floor. The front seat
   runs on 2 mm past its MR128, through the thread at the shaft's front end.
5. Insert one 6703 and one MR128 into the Split Gear Top (fitted locations); press. The 6703 goes in the
   Ø23 pocket z 4.000–8.750 and is what the Split Gear Bottom's Ø17 stub then enters, so it must be in
   before step 8 — step 8 turns one half against the other on it.
6. Insert one 6703 and one MR128 into opposite sides of the Split Gear Bottom; press.
7. Push a thin M3 nut (DIN 439) into each of the Split Gear Top's four traps on its Ø28 bore face, past
   the trap's crush ribs. From outside, thread an M3 × 5 mm cone-point set screw (ISO 4027, nylon patch;
   or plain, with Loctite 222 on its thread) into each nut with a 1.5 mm hex key until its point is flush
   with the bore.
8. Press the Split Gear Top onto the Split Gear Bottom, the Bottom's Ø17 stub into the Top's 6703. Turn one
   half against the other until the four screws line up with the four conical seats in the Bottom's Ø27
   wall, then drive each screw in only until its point touches its seat. Each seat stands 0.35 mm off its
   screw, so driving further turns the halves apart; that is step 22, once the gear is meshed. The thrust
   preload (step 21) holds the halves together. To part the halves, back the screws out 2 mm.
9. *Removed (CR-3A21).* No brads and no glue: step 8's set screws lock the halves.
10. *Removed (CR-3A21),* with step 9.
11. Drop an M2 nut on edge down each of the Split Gear **Top**'s three empty strake slots and push it
    outward into the trap on the slot's outer face, past its crush ribs. Push a 25 mm CF strake into each
    slot to the slot's end. Slide the Rotate Code Disk (`#710-004`) onto the Top's Ø37 body from the base,
    plate first, until the plate stops on the Top's collar, its three tabs over the three screw holes beside
    the slots. With a 0.9 mm hex key drive an M2 × 4 mm set screw (ISO 4026) through each tab's pilot,
    cutting its thread there, and on through the Top into the nut, until the strake cannot be pulled out.
    The three screws pinch the strakes and clock and hold the disk. No glue. The three slots are cut from
    that part's base at 90°, 210° and 330° and run up to z 8.000. The Split Gear Bottom carries no slot
    ([DC-11(e)](009-Design-Completion.md#procurement-data)). To take the disk off, unscrew the three
    screws right out through the tabs.
12. First fit the Diff Cover's four M2 nuts (step 24) in Diff Body B, while its bore is still open. Two
    windows open in the wall of the bevel relief, the Ø22 groove inside the barrel level with the column,
    113° round from the column either side. Each window serves the two nuts either side of it. With
    tweezers, set a nut in a window, its axis radial and its flats along the bore, and push it out into
    the wall until it stops. Then slide it round the barrel, away from the window, past the pocket's pair
    of crush ribs, until it stops over its screw hole. Slide the second nut the other way. The barrel's
    skin stands behind each seated nut.
    Then press the Diff Gear Shaft into Diff Body B. Through Body B's open −X end, screw the Diff Shaft Cap
    (`#720-008`), land first, onto the thread at the shaft's front end, and snug it on the front 6703's
    inner race with the tips of a pair of needle-nose pliers in its two notches. The cap holds Body B on
    the shaft, which Body B hangs from. To take the shaft out, unscrew the cap first.
13. Push an M2 nut into each of the three side-slot traps in one end face of the Diff Shaft Pulley
    (`#720-004`), past the slots' crush ribs, until it seats. Set the pulley, either end up, in Diff Body
    A's pulley chamber through the +X window, centred on the 6705. Press Diff Body B into Diff Body A
    (tight, fully seated), turning the Diff Gear Shaft or the pulley until the shaft's hex key enters the
    pulley's hex bore. Any of the six angles puts each lock screw over a dimple in a flat of the key. Then,
    for each of the three screws: turn the shaft until the screw's opening in the pulley's teeth faces the
    window; put a small drop of low-strength threadlocker (Loctite 222) on the thread of an M2 × 10 mm
    cone-point set screw (ISO 4027), keeping it off the print; feed the screw through the opening on a
    0.9 mm hex key, thread it through the nut, and drive it until its point seats in the dimple. The first
    draws the pulley to its place on the key. Snug each; do not force it, because the cones, not the
    screws' tension, hold the pulley. The belt may go on before or after ([008.9](#0089-belts)): with it
    fitted, turn the input to bring each opening to the window. To take the pulley off, back each screw
    out 2.5 mm (or all the way, through its opening), then separate Diff Body B from Diff Body A; the
    pulley lifts out through the window.

    **The lower plate.** Then fit Diff Body A's lower plate (`#730-006`). First push an M2 nut into each
    of the two adjuster traps in its wings, down its slot from the plate's top face, past the crush ribs,
    until it seats; Body A's underside closes them. Lower the plate onto Body A's underside, its 6703
    onto the Diff Gear Shaft's rear journal, turned so that the web's foot enters the pocket in its top
    face and each post's lap enters its rebate in the rim, the lap's V-notch over the rebate's knob, and
    press it home until the faces meet. Nothing holds it yet: step 23's screws draw it on
    ([004.1](004.1-Joints.md#differential-j4-j5) row 28e), and [008.1](#0081-tube-spans) step 9's adjusters
    thread into its wings. It comes off to fit C-301's loops ([008.9](#0089-belts) step 7).
14. Feed all 6 tool wires through Diff Body B: Red/White/Blue through the top entrance and out one side of the
    shaft; Black/Green/Yellow through the bottom and out the other side (only 3 fit per channel). Confirm the
    wires slide freely before continuing.
15. Feed the shaft wires through the assembled Split Gear and slide it down to meet Diff Body B.
16. Drill the 91 mm CF rod for its pins in the Rod Drill Jig
    ([007.2](007.2-Printed-Parts.md#tooling--rod-drill-jig)), with a Ø2.1 mm drill through each guide and
    the rod's near wall only. Push one end into the jig's four-guide bore until it bottoms and drill four
    holes: that is the axle's end. Push the other end into the three-guide bore until it bottoms and drill
    three holes: that is the pulley's end. Every hole is drilled once and is round. Deburr every hole,
    inside the rod's bore too, where the tool wires run. Thread an M3 × 4 mm dog-point set screw (ISO 4028)
    into each of seven M3 nuts with a 1.5 mm hex key until its dog is flush with the nut's face. Slide three
    of the pairs, dog toward the bore, into the Diff End Pulley's (`#720-003`) traps from its bottom face,
    and the other four into the Diff Gear Axle's (`#720-002`) traps from its flat back, past the traps'
    crush ribs. Pin the End Pulley on the bench. Slide it onto the pulley's end, its bottom face toward the
    tip, until that face is about 8 mm from the tip. Put a small drop of medium-strength threadlocker
    (Loctite 243) on each of its three screws' threads through its window, keeping it off the print. Turn
    one screw in through its window with a 1.5 mm L-key, the short arm in the screw and the long arm out
    through the pulley's bottom face, about two turns, until its dog meets the rod. Turn and slide the
    pulley on the rod until the dog drops into a hole, and snug the screw. Snug the other two the same way;
    their holes now line up, and the pulley's bottom face stands 8 mm from the tip.
17. Confirm the bearings are seated: the shaft's 6703s and MR128s on their shoulders and floors, and the
    cap snug.
18. Feed the rod, its axle's end first and the End Pulley last, through the Diff Gear Shaft from Diff
    Body A's side.
19. Slide the Diff Gear Axle onto the rod's end in Diff Body B, turning it to mesh with the Split Gear,
    until its boss stops on the shaft's front MR128. Nothing else goes in that bore
    ([DC-11(e)](009-Design-Completion.md#procurement-data)). Pin the axle. Down each screw's slot from the
    flat back, put a small drop of Loctite 243 on the screw's thread where it stands out of its nut,
    keeping it off the print. Turn input A until one screw's opening between the teeth faces away from the
    Split Gear, put a straight 1.5 mm hex key through the opening into the screw, and turn it in about two
    turns, until its dog meets the rod. Holding the axle's boss on the MR128, turn and slide the rod by the
    End Pulley until the dog drops into a hole, and snug the screw. Snug the other three the same way;
    their holes now line up, and the rod's end is flush with the axle's flat back. The pins carry the
    rod's torque at both ends. The axle's boss on the front MR128 is the rod's only stop along its axis, as
    it was when the parts were glued; the End Pulley hangs clear below the shaft's rear MR128.

    In service the pulley's screws are reached from robot-up with the L3 skin off; the belt may stay on.
    To take the axle off, back its four screws out 2.5 turns each (they stay in their traps) and slide it
    off the rod's end, out of mesh. To take the pulley off, take its belt off, back its three screws out
    2.5 turns each, and slide it off the rod's tip.
20. Hand-turn the Split Gear to confirm free rotation.
21. Slide one AS thrust race over the wires and Diff Body B's Ø8 tube, then the AXK0819, then the second
    race. Push an M2 nut into the Diff Keeper's (`#710-003`) hex trough, and put an M2 × 8 mm socket-head
    screw through the seat opposite and across the slit into it, a turn or two. Feed the wires through the
    keeper, slide it down the tube onto the stack, and hold it there until the stack has no play but the
    Split Gear still turns freely. Tighten the screw only until the keeper no longer slides: the tube's
    wall is thin. **The keeper does not butt the Split Gear** — the stack stands between them, on the tube,
    bearing on the Split Gear Top's base face. Expect about 0.9 mm of tube still proud of the keeper. The
    elbow has no Diff Keeper: the stainless tube ends in the External Outer Pulley, which clamps it
    ([008.7](#0087-end-arm-hub) step 20).
22. Set the Split Gear's backlash, before the gear cover goes on. Hold both inputs and rock the Split Gear
    to feel its backlash; turn it a full revolution and find where the backlash is least. There, turn J5
    until each of step 8's four screws faces you in turn (above, or to either side; not toward Body A)
    and drive it ⅛ turn with a 1.5 mm hex key, going round the four, until the backlash just disappears.
    Each turn of one screw closes about 0.7 mm of backlash at the teeth; the seats stop the spread at
    0.48 mm. Turn the gear a full revolution: it must not bind anywhere. Do not preload the teeth. After a
    run-in at working load, check again and re-snug if the backlash has come back
    ([DC-22](009-Design-Completion.md#fastened-joints)).
23. Fit J4's angle shroud (`#824`). Press an M2 nut into each of the two traps in the face of the pad under
    Diff Body A's lower plate, beside the arm, past the trap's crush ribs, until it seats.
    Press J4's upper two T-1 packages into the shroud's bores, lens down, their flats on the bores' flats.
    Set the shroud over Body B's rim, its foot on the pad on Body A's top face and its two pegs in that
    pad's slots and Body A's pin holes, and drive an M2 × 30 mm socket-head screw down through each of its
    two bosses and the whole of Body A into its nut with a 1.5 mm hex key, from above, until snug. The
    two screws also hold the lower plate on ([004.1](004.1-Joints.md#differential-j4-j5) rows 28b and
    28e). No nails. To take the shroud off, back both screws out; the nuts stay in their traps.
24. Fit the Diff Cover (`#730-004`) and its Reader Cap (`#730-005`), after step 22 and before the Tool
    Interface ([008.11](#00811-tool-interface--gripper)). Each half of the cover is screwed to Diff Body
    B's barrel by two radial socket-head screws into the nuts fitted in step 12, so the cover turns with
    J4. Its half B carries J5's reader, which replaces the rotate shroud `#825`, and every wire the cover
    routes, all inside its shell; the Reader Cap closes over the emitters on half B's +X end
    ([004.1](004.1-Joints.md#differential-j4-j5) rows 28c and 28d). The wires come up the CF rod's bore
    into the gallery over the axle's back. Then:
    1. Check that the four nuts are in their seats: each shows at the bottom of its screw hole in the
       barrel's side. Push an M2 nut into each of the two side slots in the bosses inside half B's +X
       end, one each side of the reader, past the slot's crush ribs, until it seats under its pad's hole.
    2. Fit J5's two detectors (C-705) into half B. Cut each one's legs to 2.5 mm below its base and
       solder and sleeve a lead on each leg. From the half's inside, set the detector on its beam behind
       its bore, lens toward the code disk's gap, and push it along the beam, leads trailing, until its
       flange seats, its flat on the bore's flat. Lay its leads up through the slot behind the reader,
       round the channel about J5 and along the channel on the top to the gallery.
    3. Fit J5's two emitters (C-704) into the bores in half B's +X end face, lens first, until each
       flange seats, flat on flat. Bend the legs over flat against the end face toward the top, solder
       and sleeve a lead on each, and feed the leads into the tunnel's mouth at the top of the end face,
       back through the reader to the slot, then on with the detectors' leads to the gallery.
    4. Set half B on from +Y, the Rotate Code Disk's rim into the reader's gap, its stem round Body B's
       barrel and down on the barrel's shoulder, the gallery's floor sliding over the wires where they
       leave the rod, through its slot. Feed the sensor leads' ends down the rod's bore beside the tool
       wires. Lay the tool wires from the rod back over the gallery and down the channel in the keel, and
       in through Body B's Ø8 wire hole.
    5. Set half A on from −Y the same way, its tongue into half B's groove along the top and down the +X
       end. The halves close on each other and on the channels.
    6. Drive an M2 × 4 mm socket-head screw (C-641) through each of the four holes in the stems into its
       nut with a 1.5 mm hex key, until its head seats in its counterbore, to snug. Turn J5 a full
       revolution: the disk must run free in the gap.
    7. Set the Reader Cap over the emitters' legs, its ears down into half B's two pads, and drive an
       M2 × 4 mm socket-head screw (C-641) through each ear into its nut, to snug. Turn J5 a full
       revolution again: nothing may touch the cap.

    To reach the emitters, back the cap's two screws out and lift it off; the nuts stay in their slots.
    To take the cover off, take the Tool Interface off, back the four cover screws out, and lift half A
    away from the barrel along −Y: the wires stay in half B, and Body B's wire hole is open from the
    split. To take half B off too, lift it along +Y with its cap; the wires leave the gallery's floor
    through its slot. The nuts stay in Body B's pockets.

## 008.7 End Arm Hub
Parts: [007.7](007-Bill-of-Materials.md#0077-end-arm-hub). Nothing is bonded: the Axis Intersection halves
are bolted face to face, every strake goes in dry and is trapped, and every captive nut stands in a trap
([004.1](004.1-Joints.md) rows 10, 14 to 17 and 18a). Each part's header owns its screws and where they go.
Steps 1 to 6 build the Axis Intersection on the L2 tube's end; [008.1](#0081-tube-spans) step 5 then slides it
to its span and clamps the collar.

1. Press an M3 nut into each of Axis Intersection half B's four face-bolt traps from its outer face, past the
   crush ribs, until it stops on the trap's floor.
2. Press a 6808 into half B's pocket. Lay a 0.3 mm Bearing Shim (#410-007) on half A's pocket floor and
   press the other 6808 onto it.
3. Press the two 45 mm strakes (#410-004) into half A's blind block slots until they bottom.
4. Set the New Belt Pulley's journal into half A's 6808. Slide the L2 Elbow Collar (#410-008) onto the L2
   tube's end, flange toward the end, with an M3 nut pressed into each of its far ear's traps and its two
   M3 × 10 screws started, loose. Lay the tube in half A's channel with the collar's flange in the groove.
5. Lower half B over the pulley, the strakes and the tube onto half A. Fit 4 × M3 × 40 socket-head screws
   through half A's counterbores into half B's nuts, and tighten them cross-pattern until the faces meet.
6. Spin the New Belt Pulley. If it binds, take half B off and change the shim for the 0.2 mm; if it has end
   play, for the 0.4 mm, or two stacked; then refit half B. The thickest shim that still lets the pulley
   turn freely stays.
7. Press 2 6703 into one side of the New Belt Pulley and 1 into the other; seat fully.
8. Align the End Arm Hub's 4 back holes with the 4 pegs on the New Belt Pulley and push together.
9. Press an M3 nut into each of the Internal Outer Pulley's three traps from its top face, past the crush
   ribs, and start an M3 × 6 cup-point set screw into each from the rim, short of the bore. Slide the pulley
   onto the stainless tube (#421-003), traps toward the tube's long end, and lock it 3.1 mm from the
   end; tighten the set screws incrementally and evenly.
10. Press one MR128 into the Internal Inner Pulley's pocket and another into the End Arm Hub Cap. Both
    pockets are closed off later: the pulley's by step 11, the Cap's by step 17
    ([DC-17](009-Design-Completion.md#end-arm-bearing-order)).
11. Slide a Pulley Spacer onto the tube against the Internal Outer Pulley, then the Internal Inner Pulley,
    its MR128 onto the tube, against the spacer.
12. Push the three strakes (#421-004) into the Internal Inner Pulley's slots from its journal's end until
    each stops on its slot's blind end; about 3.85 mm of each stands past the journal's end.
13. Feed the tube and pulleys through the End Arm Hub into the 6703s as far as they go.
14. Place the End Arm Code Disk on the New Belt Pulley's end, raised side in.
15. Press an M3 nut into each of the End Arm Hub Cap's four traps from its plain face, past the crush ribs,
    until it stops on the trap's floor. Run a 95.5 mm M3 all-thread rod (#410-006) into each nut from the
    Cap's pocket face, with removable threadlocker, until its end is flush with the plain face.
16. Press an M3 nut into each of the External Outer Pulley's three traps from the web's underside, past the
    crush ribs. Its rim is whole, so each M3 × 4 cup-point set screw goes in from the bore: push the short
    leg of a 1.5 mm hex L-key (ISO 2936 or DIN 911, its short leg within the bound the part's
    [ACCESS](../Hardware/Models/400-EndArm/430-001_ExternalOuterPulley.scad) note sets) from the window
    down the set-screw hole into the bore, fit the screw's socket on its tip there, point toward the axis,
    and turn the key anticlockwise while drawing it back, so that the screw threads out into the nut, until
    its point is just clear of the bore.
17. Offer the Cap to the hub's open end, its flat to the opening's, feeding the four rods up through the
    hub's rod holes, the pulley and the code disk. Add an M3 washer and a thin M3 nut on each rod at the code
    disk, and tighten them evenly until the Cap seats on the hub. The External Inner Pulley turns 1.90 mm
    over each thin nut. Then fit the two corner bolts beside the L3 spigot: slide an M3 nut into each of the
    two side slots in the hub's top plate from the hub's side faces, and drive an M3 × 40 mm socket-head
    screw up through each of the Cap's two corner holes from its plain face into its nut with a 2.5 mm hex
    key, tightening the two in turn ([004.1](004.1-Joints.md#links-l2-and-l3) row 18a).
18. Press an MR128 into the External Inner Pulley's pocket from its hub face until it stops on the floor.
    Slide the pulley onto the tube, its slots over the strakes' ends, until it stops on the Internal Inner
    Pulley's journal. Its blind slots now trap the strakes against the Internal Inner Pulley's, with
    0.4 mm of end play.
19. Add the second Pulley Spacer, then the External Outer Pulley.
20. Tighten the External Outer Pulley's 3 set screws with the same key through the web's windows, its short
    leg down each hole and its long arm out past the web's underside, pressing the pulley toward the spacer
    while tightening evenly. The tube's end stands just past the pulley's far face, and nothing goes
    outside it.

**Service.** Every step comes undone in reverse order with a hex key; nothing is cut or bonded. The
strakes and the shim lift out once the parts that trap them are off. The External Outer Pulley's set
screws are reached through any of its three windows; a turn back frees the tube, and a screw comes out only
into the bore, driven clockwise, once the pulley is off the tube. Loosening the collar's two screws frees
the L2 tube; [008.1](#0081-tube-spans) step 5 sets the span again.

## 008.8 External Gear
Parts: [007.8](007-Bill-of-Materials.md#0078-external-gear) and
[007.9](007-Bill-of-Materials.md#0079-external-gear-mount--differential-motors). Builds the 3rd strain-wave
drive (J3) — follow [008.3](#0083-harmonic-drive-motors) steps 1–11 for the drive, then the steps below.
Nothing is bonded: the motor, its strakes and the Mount's place on the spacer are held by screws, and come
apart for service (below). [009.1 § 3.3](009.1-Performance-Characterization-Protocol.md#test-33-j3-drive-stack)
is taken between steps 9 and 13, while the drive is open. Each part's header owns its screws and where they
go; the joints are rows 12, 12a and 20 of [004.1](004.1-Joints.md).

1. Press an M3 nut into each of the four traps in the Ex Gear Motor End Cap's seat. The motor's rear closes
   them.
2. Slide an M2 nut into each of the End Cap's three strake bridges through the slot in the lugs' end face,
   and start an M2 × 4 flat-point set screw in each from the bridge's outer face, short of the notch.
3. Feed the motor wires through the End Cap's wire notch, and set the motor on the seat between the lugs,
   its wires toward that notch.
4. Slide a strake (#511-003) along the motor's flat in each of the other three notches, between the two
   cheeks under its bridge, which key it on the notch's centre line, and up into the Flex Spline Attach's notch, until its lower end stands 6.0 mm past the End Cap's
   mounting face (the face that goes on the Mount's bosses).
5. Hold each strake on its flat and tighten its set screw. The three strakes now hold the motor in the cap
   and key it there; this is the last time the set screws can be reached until the gear comes off.
6. Press a 6810's inner race onto the End Cap's land from the mounting face until it stops on the ring.
7. Place M3 nuts into Nut Holder A/B, slide them into the Ex Gear Mount (curvature sets orientation), seated
   to accept the all-thread.
8. Feed the motor wires through the Ex Gear Mount's hole and set the stack on the Mount's floor: the End Cap
   on the four bosses, the 6810 on their tops, the strakes' ends in the floor's three slots. Fit 4 × M3 × 10
   socket-head screws up through the floor into the End Cap's nuts and tighten them cross-pattern.
9. Press the second 6810 into the External Gear's top seat. Lower the gear over the stack: the upper 6810's
   inner race slides onto the Attach's land, where it runs free, and the gear's lower seat presses onto the
   lower 6810's outer race, which the bosses back.
10. Mount the strain-wave top in the Ex Gear Stator Holder ([008.3](#0083-harmonic-drive-motors) step 12).
    This holder has no recess: the spline's flange stands on its boss, centred by the step in the pilot.
11. Slide the Ex Gear Stator Holder onto the External Gear, its eight keys in the gear's slots, pressing while
    rotating the shaft until the keys bottom in the slots.
12. Thread 2 M3 nuts onto one end of an M3 × 46 mm all-thread, tightened together.
13. Press a 6810 into the Ex Gear Mount Top's bearing seat from the underside until it stops on the seat's
    shoulder. Fit the Mount Top over the External Gear, insert the all-thread, and tighten.
14. Install the angle and rotate motors: feed each shaft back to front through the mount, wires toward the arm
    shaft.
15. Place M3 washers on 4× M3 × 8 mm bolts, insert through the mount front, tighten cross-pattern until each
    motor seats fully (no aluminum body exposed) — do not over-tighten the aluminum receivers.

**On the spacer.** The spacer (#520-006) bottoms in the Arm Body and is clamped there by a Spacer Tube
Collar ([008.1](#0081-tube-spans) steps 2–4). A second Spacer Tube Collar (#200-008), turned to face the
first, holds the Mount: its flange is bolted flush on the Mount's column, and two jack screws in its lugs
bear on the first collar's lugs. The jacks set where the Mount stands along the spacer, which is the four
belts' centre distance, and carry the belts' pull ([004.1](004.1-Joints.md#links-l2-and-l3) row 12); the
collar's clamp only holds its place on the tube. `200-008_SpacerTubeCollar.scad`'s header owns the jacks
and their travel.

16. From inside the Mount's K1 channel, slide an M2 nut into each of the three flange-screw traps in the
    column's back through its side slot until it stops; the spacer closes the slots.
17. On the bench, push an M3 nut into each of the Mount's collar's two lug traps from the lug's outer side,
    past the crush ribs, and press an M3 nut into each of its far clamp ear's two traps. Run an M3 jam nut
    onto each of two M3 × 16 hex-head jack screws, and thread each jack into its lug from the lug's front
    face (the face away from the flange) through the captured nut, until its head's top stands about 8 mm
    off that face.
18. Slide the collar onto the spacer, flange last, clamp ears up and jacks toward the Arm Body. Slide the
    Mount's K1 over the spacer's end until the column's back face meets the flange, and fit 3 × M2 × 20
    socket-head screws through the flange into the column's nuts with a 1.5 mm hex key. Lay SpanGauge_ExGear
    under the spacer between the two collars' flanges, and slide the Mount until both flanges meet its ends:
    the nominal span.
19. Holding the Mount on the gauge, turn both jacks until their heads meet the Arm Body's collar's lugs.
    Lock each jam nut on its lug's face with a 5.5 mm spanner, holding the jack's head with another, then
    tighten the collar's M3 × 10 screw across its slit into its nut, and take the gauge out.

**Service: J3 motor replacement.** The spacer joint is not touched and nothing is cut.
1. Loosen the two locknut pairs and lift the Mount Top off; lift the Stator Holder and circular spline off
   the gear's keys.
2. Lift the gear straight up. Its lower seat leaves the lower 6810, which stays on the End Cap's land, and
   its upper 6810 slides off the Attach's land; the gear's bore clears the strake bridges.
3. Take the 4 × M3 × 10 out from under the floor and lift the stack off the Mount; the strakes leave the
   floor's slots.
4. On the bench, take out the 4 Attach screws, loosen the 3 set screws, and slide the strakes and the motor
   out. Build back from step 3.

## 008.9 Belts
Parts: GT2 belts and pulleys from [007.7](007-Bill-of-Materials.md#0077-end-arm-hub),
[007.8](007-Bill-of-Materials.md#0078-external-gear) and
[007.9](007-Bill-of-Materials.md#0079-external-gear-mount--differential-motors): C-301's and C-302's
welded loops, and C-303 cut and laced with the [loop joint](007.1-Parts-Catalog.md#the-loop-joint), each
to the length in [007.1 § Cut lengths](007.1-Parts-Catalog.md#cut-lengths). The driven pulleys are printed
from `config="revised"` ([DC-12](009-Design-Completion.md#wrist-pulley-rework)). The method is the original
build's ([Dexter HD — Belts (Part 9/11)](https://www.youtube.com/watch?v=864rJwj5mkg)).

⚠️ **Count the pulley teeth before fitting the belts** and check them against the specified train in
[004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5). Parts carrying the previous
version's counts — what `config="previous"` builds — scale every commanded wrist angle by 2.4. Verify J4/J5 resolution empirically after
calibration regardless.

The jacks under the Ex Gear Mount tension C-302's loops, which nothing else adjusts, so they go on first;
C-303's lacing then takes up whatever centre distance the jacks leave. C-301's two loops, on L3, are
tensioned by the L3 Body A Collar's four adjusters, apart from the others (steps 7 and 8)
([007.1 § Where the joint runs](007.1-Parts-Catalog.md#where-the-joint-runs) owns the tension and the
link's place).

1. **Slack.** Loosen the two jam nuts on the Mount's collar's lugs ([008.8](#0088-external-gear) step 19)
   and the collar's M3 × 10 clamp screw; its flange stays bolted to the column. Turn both jacks in
   equally and push the Mount toward the Arm Body until the two collars' ends are 6 mm apart, the inner
   end of the jacks' travel.
2. **The upper loop (517T)**, on the External Outer Pulley, director B and the motor on column B's side:
   1. Unscrew director B's Cap and draw the director out ([008.5](#0085-arm-body) step 7c in reverse).
   2. Lower the loop over the stainless tube's free end at J3 onto the External Outer Pulley's band.
   3. Lay it along the arm in the upper lane, its back to where B's shank stands, and push director B
      back through inside the loop; screw its Cap back on.
   4. A 16T pulley cannot be slid onto its motor's shaft in place: the shaft's tip stands closer under the
      Mount's top plate than the pulley is long
      ([`exgear_assembly.scad`](../Hardware/Models/500-ExternalGear/exgear_assembly.scad) places both).
      So take out the motor's four M3 × 8 bolts ([008.8](#0088-external-gear) step 15) and lower it out of
      its pocket. Wrap the loop's free end, teeth in, round a 16T pulley's band, hold the pulley between
      the Mount's plates over the shaft hole, hub down, and feed the motor's shaft back up through the
      lower plate into its bore. Bolt the motor back as in 008.8 step 15.
3. **The lower loop (550T)**, on the External Inner Pulley, directors A and C, D's idler and the motor on
   column A's side. It goes on as the upper does, past the External Outer Pulley onto the Inner's band,
   with A and C drawn out, D's pulley taken out with its plug (008.5 step 10's service), and its motor out.
   Its strand from C to D runs through the columns' belt slot, which is open outboard, so slip the strand
   into the slot from its open side (+Y in the Arm Body's frame), without bending the loop, before C and D
   go back ([`200-001_ArmBody.scad`](../Hardware/Models/200-ArmBody/200-001_ArmBody.scad) owns the slot).
4. **Align the motor pulleys.** Slide each pulley along its shaft until its belt runs straight onto it
   from the director above it, B for the upper and A for the lower, then turn it until one set screw is
   over the shaft's flat, and tighten that screw, then the other.
5. **Tension C-302.** Turn both jacks out equally, a quarter turn each in turn, until both loops are taut:
   a little flex, but neither strand can be pressed onto the other, and not so tight that it bends the
   stainless tube at J3. Keep the two collars' ends between 6 and 10 mm apart: the jacks' travel. Lock each
   jam nut on its lug's face, holding the jack's head with a second 5.5 mm spanner, then tighten the
   collar's two clamp screws. The lower loop takes up its slack first; if either loop is slack or
   over-tight where the other is right, record it against
   [DC-22](009-Design-Completion.md#fastened-joints) and do not move the Mount for it.
6. **Lace the two C-303 belts**, each this way:
   1. Cut the belt to its length ([007.1 § Cut lengths](007.1-Parts-Catalog.md#cut-lengths)).
   2. Press its teeth into the New Belt Pulley's band and turn the End Arm so that the belt goes under the
      strakes and out the other side. Hold the belt's end tightly and turn the End Arm back, letting the
      teeth skip over the pulley, until the End Arm stands straight and the belt's middle lies between the
      pulley and the External Gear. Lay the belt round the External Gear's band, its strands through the
      Arm Body's windows past the pillars and between the differential motors' bodies.
   3. Set J3 at the centre of its travel and slide the belt round until its ends meet at the link's mark
      on the chosen strand ([007.1 § Where the joint runs](007.1-Parts-Catalog.md#where-the-joint-runs)):
      the same strand for both J3 belts.
   4. Fold each end back on the belt's back into an eye, 6 teeth showing on the back. If the gap between
      the two eyes' tips is under 20 mm, trim one end by the shortfall, in whole teeth, and fold it again.
   5. Bind each eye at its throat with thin Kevlar (C-812): tie a loop tight there, wrap each tail about
      three times round, and tie it off. Put a drop of cyanoacrylate (C-802) on the knot, keeping it off
      the belt and out of the eye, and cut the tails.
   6. Lace the eyes with thick Kevlar (C-813): pass it through both eyes three times, ending on the same
      side of the belt as it began, and pull the two ends away from each other until squeezing the two J3
      belts toward the L2 tube meets clear resistance. Tie a surgeon's (suture) knot, put a drop of
      cyanoacrylate on the knot alone, and cut the ends.
7. **The two C-301 loops (368T)**, each from a 40T Internal pulley in the End Arm Hub's bore to an 80T
   input at J4: the Internal Outer Pulley's to the Diff Shaft Pulley (`#720-004`) in Diff Body A's
   chamber, and the Internal Inner Pulley's to the Diff End Pulley (`#720-003`). Each loop closes round
   the hub's front block, between the belt channels, and the Diff Shaft Pulley's also round Body A's arm
   ([004.1](004.1-Joints.md) rows 18a and 28e), so both ends are opened:
   1. Take the End Arm Hub's Cap off downward with its four rods ([008.7](#0087-end-arm-hub) step 17 in
      reverse).
   2. Take Diff Body A's lower plate off. Turn the L3 Body A Collar's four adjusters in alike until the
      gap beside each is 2 mm, so that any loop already fitted goes slack. Back out `#824`'s two screws
      ([008.6](#0086-differential) step 23) and take the Diff End Pulley off the rod (008.6 step 19's
      service). Lift the plate off the Diff Gear Shaft's rear journal: the two upper adjusters' holes and
      traps are open toward Body A, so the plate comes away past them and leaves their nuts on the
      screws. The collar, the adjusters and Body A stay where they are.
   3. Lay each loop round its Internal pulley's band in the hub's bore, out through both belt channels
      either side of the front block, and along the L3 tube. Lay the Diff Shaft Pulley's loop round that
      pulley in Body A's chamber, its strands either side of the arm.
   4. Turn each upper adjuster's nut on its screw until two opposite flats lie along its wing's slot,
      parallel to the slot's sides, a corner pointing away from Body A, and fit the plate again (008.6
      step 13), its two wings' slots over the screws and their nuts, then `#824`'s two
      screws (step 23). The gap stays 2 mm, the inner end of the adjusters' travel.
   5. Hold the Diff End Pulley's loop round that pulley's band, slide the pulley back onto the rod's tip and
      pin it as in 008.6 step 16.
   6. Fit the Cap again (008.7 step 17).
8. **Tension C-301.** Turn the four adjusters out alike, a turn each in turn (0.4 mm a turn), until both
   loops are taut by step 5's test. Keep the gap the same beside all four, and between 2 and 6 mm, the
   adjusters' travel; leave the collar's clamp closed, since Body A slides on its spigot inside the tube.
   Record the gap: L3's span is
   [003 § Link lengths](003-Kinematics.md#link-lengths)' L3 plus the amount by which the gap has grown
   since 008.1 step 9, and [008.12](#00812-firmware-configuration-and-calibration) step 1 writes it into
   `LinkLengths`.

**Service.** A belt comes off by cutting its lacing; the bindings come off with their eyes, and nothing
holds the belt itself. A C-303 belt is re-laced on its old eyes while they are sound (step 6.6), and
otherwise rebuilt from a new cut length (step 6). A C-302 loop comes off as it went on, from step 1, and a
C-301 loop from step 7. Both L3 collars' clamp screws lie within the Diff End Pulley's loop's height: to
reach one, take that loop off or push it aside.

## 008.10 Wire Harness
Parts: [007.10](007-Bill-of-Materials.md#00710-wire-harness). Uses the previous version's Motor Control Board
([DC-7](009-Design-Completion.md#motor-control-pcb)).

1. Snip the M2 connection on the back of the Motor Control Board to break it.
2. Place the FPGA (MicroZed) board on the Motor Control Board and snap in.
3. Slide the microSD into the FPGA board until it locks (press again to release).
4. Align the PCB spacers with the bolt holes; feed 4× M3 × 20 mm bolts through the FPGA board, spacers, and
   out the back of the Motor Control Board.
5. **Fan.** Press the fan into the Fan Bracket's square aperture from the plate's face away from the
   bosses, until its frame stops on the four corner pads. The fan blows onto the board: its outlet face,
   the one whose struts carry the motor and toward which the airflow arrow on its frame points, goes on
   the pads, toward the board. Drive a fan screw down through each pad's countersunk hole, from the
   bosses' side, into the fan's hole until its flat head sits flush in the countersink; the screw cuts its
   own thread in the fan.
6. **Fan Bracket.** Stand the Fan Bracket's two bosses on the Motor Control Board's MicroZed face, on the
   row of holes nearest the board's driver end, with the fan reaching up the board toward the MicroZed.
   From the board's back, drive an M3 × 10 mm socket head screw up through each hole into the boss under
   it. The screw cuts its own thread in the boss's pilot: stop when its head seats on the board, and do
   not over-tighten. Fit these screws now, because the board's back faces the L2 tube once step 8 mounts
   it there, and the heads cannot then be reached.
7. Slide an M3 nut into the bottom PCB bracket's arm trap and start an M3 × 5 flat-point set screw in it.
   Lay SpanGauge_L2 on the L2 tube as in [008.1](#0081-tube-spans), on the side away from the board,
   slide the bracket onto the tube through its open side until it meets the gauge's tab, 72.0 mm up from the
   Arm Body joint, and tighten the set screw. This sets the top bracket position too, and centres the Motor
   Control Board on the L2 tube's exposed span, between the Arm Body's box face and the Axis Intersection
   halves' end face. The board's driver end faces J2.
8. Hold the Motor Control Board with the brackets on the opposite side of the 1" CF tube and screw in the
   M3 × 20 mm bolts without over-tightening (an M3 nut can back up a stripped hole).
9. Fit exactly one opto-supply jumper — `W1` or `W2` — before any opto board is connected
   ([005 § Boards](005-Electronics-and-Control.md#boards)).
10. Land each stepper and each opto board on the header its **joint name** selects, not its connector
    number — the two orders differ, and the map is in
    [005 § Boards](005-Electronics-and-Control.md#boards).
11. **Power inlet.** Land the 18 AWG pair on the `KPJX-PM-4S` receptacle: red to pins 1 and 4, black to
    pins 2 and 3 — both pins of each polarity, per [005 § Power](005-Electronics-and-Control.md#power).
    Mount the receptacle in its cut-out — which part carries that cut-out is open
    ([DC-14](009-Design-Completion.md#power-inlet-mounting)) — then connect the other end to `J24`: black to
    negative (−), red to positive (+).
12. **Tool-interface wiring:** land all six conductors as
    [005 § Tool interface wiring](005-Electronics-and-Control.md#tool-interface-wiring) specifies. Confirm
    the White wire on `J24` pin 2 before first power-on — the cross-version hazard it guards against is
    specified there.

## 008.11 Tool Interface / Gripper
Parts: [007.11](007-Bill-of-Materials.md#00711-tool-interface--gripper).

1. Drop an M2 nut down the Span Mount's strake slot, flats facing the slot's ends, and slide it into the
   pocket at the slot's upright-plate side, mid-column. Thread an M2 × 4 mm set screw (DIN 913) a few turns
   into it through the hole in the upright plate's outer face, so that it draws the nut into the hex trap
   behind the pocket past the trap's crush ribs, then back the screw out until its tip clears the pocket.
2. Drop the Strake Pad (#912-004) down the slot after the nut and slide it into the pocket, its long side
   upright. Push the 25 mm CF strake into the slot until its top is flush with the Span Mount notch, then
   turn the set screw in until it presses the pad onto the strake and the strake cannot be pulled out. No
   glue: the screw stays under the plate's face, which the span motor covers from step 25. To take the
   strake out, take the span motor off (step 46 in reverse) and back the screw off.
3. Push 3 M3 nuts up into the Tool Interface Body's outer nut slots from the underside, past each slot's
   crush ribs, until each seats at its bolt hole. Check each with an M3 × 10 mm bolt and take the bolt out
   again. No glue: the ribs hold the nuts, and the arm's tool socket closes the slots' mouths.
4. Press 2 6703 bearings into the Roll Body, one into each side.
5. *Removed (CR-3A21).* The Roll Driver takes no satin pins: its drive bosses are solid, and
   [DC-22](009-Design-Completion.md#fastened-joints) checks their crash torque on the bench.
6. *Removed (CR-3A21),* with step 5.
7. Thread the 4 M2 × 20 mm countersunk bolts (ISO 14581 or ISO 7046) into the Roll Driver from its flange
   side, each head into its countersink, leaving 2 diagonally-opposite bolts ~2 mm proud to engage the Span
   Mount holes. A socket head's counterbore would leave the shaft's wall under its bearing too thin.
8. Push the Roll Driver's flat side into the non-flat side of the Roll Body until its shoulder seats on the
   near 6703's inner race. The shaft's fit only locates it; step 17's bolts clamp both inner races.
9. Identify the two servos (labeled 1 and 3); move the connector from motor 1 into motor 3.
10. Press the connectors into the groove on each motor's top edge and slide each motor into the Tool
    Interface Body until it snaps.
11. Mark the 3-pin connector with a sharpie: blue = data (left), red = power (middle), black = ground
    (right), viewed from the front (M3 × 10 mm bolt facing you); the opposite-side connector is mirrored.
12. Cut the 3 wires mid-connector on the right side (removing the top connector portion), feed them through
    the motor's middle hole toward the top of the body, and tin the ends.
13. Trim each wire to ~13 mm and strip ~6 mm.
14. From the front, the topmost servo wire is ground → black pin; middle is power → red; bottom is data →
    blue. The opposite side is mirrored.
15. Heat-shrink each connection as you solder it.
16. Feed 4× 25 cm lengths of 28 AWG (black, red, blue, green) through the Roll Driver center hole and press
    into the Span Mount groove.
17. Drop an M2 nut into each of the Span Mount's four nut pockets and press it past the crush ribs into the
    hex trap at the pocket's floor. Set the Span Mount on the Roll Driver's 2 proud bolts, keeping the
    wires seated, and tighten all 4 bolts into the nuts from the Roll Driver's side. The Span Mount's ring
    then clamps both 6703 inner races against the Roll Driver's shoulder.
18. Check that each bolt's end stands past its nut, and that the Roll Driver and Span Mount turn freely
    together in the Roll Body. No washers.
19. Remove the motor-cap bolt **without turning the motor** (turning misaligns zero and forces a reset).
20. Feed the Roll Body wires into the motor's center hole without turning the motor; pull through until the
    Roll Driver nearly contacts the motor, matching the drive nubs near zero (Span Mount nubs on top at
    zero; the Span Mount Eye reads 90° when the Roll Body is pushed on).
21. Gently push the Roll Driver into the motor, rocking the Span Mount to confirm engagement.
22. Drive 2 M2 × 20 mm bolts through the Roll Body's end holes and the roll motor's tab into M2 nuts
    (leave the center empty). An M2 × 12 mm ends short of the tab.
23. Press an M2 nut into each of the Tool Interface Body's four M1 traps in its flange plate, past the
    trap's crush ribs: the side pair in through the plate's flat sides, the lower pair from behind the
    plate. Then drive 4 M2 × 16 mm socket head bolts ([C-602](007.1-Parts-Catalog.md#6-fasteners)) down
    through the four holes in the Roll Body's ring, between its windows, into the nuts, until the ring's
    four seats bear on the plate. No washers: the Span Mount turns over the heads
    ([004.1](004.1-Joints.md) row 32b).
24. On the Span Motor (#1), remove the center screw and its plastic driver.
25. Align the motor driver with the Span Mount hole and push into the 2 nubs at the Span Mount base.
26. Fasten for now with 2 M2 × 12 mm bolts (right of the Span Mount), M2 washers, and M2 nuts. Step 46, or the
    claw's step 3, takes them out and drives them through the gripper's base.
27. Solder the Roll Motor's remaining connector with the same color scheme, then feed the 3 wires through the
    right servo hole toward the top of the body.
28. Trim to ~13 mm, strip ~6 mm; map top-to-bottom ground/power/data, this side mapping to blue/red/black
    directly.
29. Slip 1/4" heat-shrink over the black, red, blue wires exiting the body.
30. Solder matching colors, slide heat-shrink over each joint, and shrink.
31. Plug the cut-off connector into the back of the Span Motor; trim and solder the remaining wires.
32. Solder the original first connector's end to the Span Motor feed wires before connecting the Roll Motor;
    pull the joint taut away from the Span Motor first.
33. Repeat solder/heat-shrink for the remaining pairs.
34. Gather the wires leaving the Tool Interface Body's channel through its bore slot into one bundle and
    sleeve it in heat-shrink. Lay it against the slot's side wall that carries the tie anchor's two windows,
    pass a small zip tie in at one window, behind the bridge between them and out at the other, and cinch it
    round the bundle so Span Mount rotation cannot pull or snag it. No glue: cut the tie to service.
35. Power the motors briefly to confirm they turn and their LEDs light.
36. Align the notch inside the Span Driver's bore with the motor's driver key.
37. Push the Span Driver into place and secure with an M2.6 × 10 mm bolt, snug (over-tightening strips the
    mount).
38. *Removed (CR-3A21).* The Pinion Gear takes no satin pins: the Pinion Bearing EXT's key carries the
    torque.
39. *Removed (CR-3A21),* with step 38.
40. Press an M3 thin nut (DIN 439, 1.8 mm) into the Pinion Gear's hex trap, past its crush ribs, which hold
    it while step 43's bolt goes in. A full-height nut leaves the M3 × 16 short of its far face, and an
    M3 × 18 would reach the Span Driver's bolt head.
41. Press the remaining 2 MR128 bearings into both sides of the Static Finger.
42. Slide the Pinion Gear into the Static Finger, horseshoe cutout toward the opening.
43. Align the Pinion Bearing EXT with the short hash mark on the Pinion Gear (fits one way) and secure with an
    M3 × 16 mm bolt, loose enough to still turn freely.
44. Turn the Span Driver until its flat faces forward, horseshoe toward you — the gripper's open position.
45. Turn the Pinion Gear until the Pinion Bearing EXT hash aligns with the long hash on the Static Finger.
46. If the wires of step 31 are in the way at the motor's tab end, unplug that connector from the back of the
    Span Motor first. Take out the 2 bolts of step 26 with their washers and nuts, keeping the Span Motor on
    its nubs. Push the Static Finger onto the Span Mount so the 25 mm strake seats into its Span Mount hole.
    Drive the 2 bolts back in through the two long bores in the Static Finger's front face, through the Span
    Mount and the motor's tab, holding each washer and nut against the back of the tab from the motor's tab
    end, with tweezers and a flathead as in step 18. Plug the connector back in if it was unplugged, and
    repeat step 35's check.
47. Slide the Dynamic Finger into the Static Finger and close fully.
48. Cut a length of the parallel gripper's silicone grip tubing for each finger
    ([`grip_tube.scad`](../Hardware/Models/920-ParallelGripper/grip_tube.scad) owns its size, its length
    and the grooves). Pull one over each finger from its tip, like a tight glove, until its end is flush
    with the tip and the tube covers both of the finger's grooves; a wipe of isopropyl alcohol inside the
    tube lets it slide, and evaporates. To replace a tube, pull it off.

### Claw gripper (alternate)
Parts: [007.11](007-Bill-of-Materials.md#00711-tool-interface--gripper), the claw table. These steps replace
steps 36–48; steps 1–35 are unchanged. The 4-finger claw takes its own body, wall, axles and pinion from that
table, and its differences are in *italics*.

1. Turn the span motor's output until the key on its spline points 35° below the line from the span axis
   toward the roll axis, the claw's closed position, and leave it there: it cannot be reached once the body
   is on.
2. Press an MR128 bearing into each of the two seats in the Claw Body's upper plate, and one into each of the
   Claw Cap's three seats, both from the inside. Then fit the cap bolts' 4 M3 nuts: press one into each of
   the two hex traps in the upper plate's rear face, past the crush ribs, and from inside the body push
   one down each of the two slots in the lower pillars' bosses until it seats over the bolt hole.
3. As step 46 does for the Static Finger, unplug the connector if its wires are in the way, take out the 2
   bolts of step 26 with their washers and nuts, and push the Claw Body onto the Span Mount. Drive the 2 bolts
   back in from inside the body, through its lower plate, the Span Mount and the motor's tab, into the washers
   and nuts, held as in step 46, then plug the connector back in and check the motor as step 46 does.
4. Push an M3 nut into the nut slot across each of the Claw Axle's cross holes that this pivot uses, past the
   slot's crush ribs, until it is centred on the hole. Slide a Claw Finger onto the axle's hex seat, its
   blade's flush face to the rear, which closes the slot, and line its screw hole up with the seat's cross
   hole. Drive an M3 × 16 mm set screw in from the hub's far side, through the hub and into the nut, until
   its end stands 0.5 mm under the hub's surface; the hub's holes pass it, and the nut is its thread. Slide the Claw Gear onto the seat in front of the finger, its
   sector on the side away from the blade and the longer run of its teeth past the screw hole on the same side
   as the hub's teeth, and pin it the same way, in from its web's side. This is the drive pivot. *The
   4-finger's axle has three cross holes: the finger takes the end hole farther from the middle one, and the
   gear the middle one.*
5. Pin a Claw Follower Finger onto the second axle the same way, with the axle turned so that the cross hole
   lines up. This is the follower pivot, and the cross hole the gear would take stays empty.
6. *Hold the two axles with their hubs' teeth meshed and their tips meeting, and slide the wall on over the
   rear blades, from the front. Slide a front finger onto each axle, each pivot taking the other pivot's
   part, its hub's flush face forward and its blade in the wall's front slot, and pin it as in step 4.*
7. Hold the two pivots with their hubs' teeth meshed and their tips meeting, and slide them in from the
   body's open front, the blades out through the opening in its wall and each axle's rear journal into its
   MR128. *The wall goes in with them, its lips in the grooves at the opening's ends and behind it.*
8. Slide the Claw Finger Wall in from the front along the opening, its lips in the grooves at the opening's
   ends and behind it. *The 4-finger's is already in.*
9. Holding the tips together, align the notch inside the Claw Pinion's bore with the key and push the pinion in
   from the front through the tunnel in the body's lower plate onto the spline, its teeth meshing with the Claw
   Gear's. Secure it with an M2.6 × 10 mm bolt dropped through the pinion's bore from its front end, snug, as
   step 37.
10. Fit the Claw Cap onto the body's front face, its MR128s over the two axles' and the pinion's front
    journals, the rim and the wall's front lip in its groove. Bolt it with 2 M3 × 30 mm bolts through the
    upper holes and 2 M3 × 16 mm through the lower, each into its nut from step 2. *The 4-finger's are
    M3 × 60 mm and M3 × 30 mm.*
11. Cut a length of the claw's silicone grip tubing for each finger
    ([`grip_tube.scad`](../Hardware/Models/920-ParallelGripper/grip_tube.scad) owns its size and length),
    and pull it on over the tip's round, round the arc and down the shank, until its leading end is just
    over the housing and its trailing end stands where the tip's round begins, over both of the finger's
    grooves, as step 48.

## 008.12 Firmware Configuration and Calibration
Config: [006-Firmware-and-Calibration.md](006-Firmware-and-Calibration.md). Required before first use on a
from-scratch build.

1. Set `Defaults.make_ins` per [006](006-Firmware-and-Calibration.md#firmware-defaults-defaultsmake_ins) —
   the `AxisCal`/`Interpolation` values (already the active defaults) and the correct `LinkLengths` for the
   physical build, L3 as [008.9](#0089-belts) step 8 recorded it.
2. Determine whether this build needs calibration, per the policy in
   [006 § Calibration model](006-Firmware-and-Calibration.md#calibration-model). A **from-scratch build**
   runs the full [factory calibration procedure](006-Firmware-and-Calibration.md#factory-calibration-procedure);
   a build reusing an already-calibrated unit's electronics does not. This is the one step hardest to
   recover from if done wrong — read that section before starting.
3. Configure `RunDexRun` per [006](006-Firmware-and-Calibration.md#factory-calibration-procedure) step 3.10
   so the robot finds home and starts PhUI on boot.
4. Power-cycle and confirm the boot sequence completes as specified in
   [006 § Boot and PhUI](006-Firmware-and-Calibration.md#boot-and-phui).
