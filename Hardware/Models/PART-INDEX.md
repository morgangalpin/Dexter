# Printed-part index

Every part in [007.2](../../specs/007.2-Printed-Parts.md#printed-parts), grouped the way the files are laid
out on disk. Generated — see [README.md](README.md#regenerating).

Files are named `<PBS>_<PartName>.<ext>`, so a row's file is findable from its part number alone. Where a
part has more than one format, the stem is shared: `920-001_StaticFinger.step` and `.f3d` are the same part.
A note's `revised` is the configuration a `.scad` opens in ([007.2](../../specs/007.2-Printed-Parts.md#printed-parts)).

**A row means a model file plausibly matching that part exists here. It is not a verified identity.** The
upstream archives did not name parts the way [007](../../specs/007-Bill-of-Materials.md) does; several
matches rest on naming convention alone. Check the geometry before committing filament to a flagged part.

## 100-Base — Base

[007.2 §](../../specs/007.2-Printed-Parts.md#base--0072)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #100-001 | Base Clamp | 1 | `100-001_BaseClamp.scad` | print fits on the bolt in `revised` |
| #100-002 | Base Code Disc | 1 | `100-002_BaseCodeDisc.scad` | print fit on the bore in `revised` |
| #100-003 | Pivot Skirt | 1 | `100-003_PivotSkirt.scad` | ⚠️; print fits on the screw holes in `revised` |
| #110-001 | Base Mount Bottom | 1 | `110-001_BaseMountBottom.scad` | ⚠️; print fits on the mounting holes in `revised` |
| #110-002 | Base Stator Holder | 1 | `110-002_BaseStatorHolder.scad` | seats the C-201 spline, with the flange 2.7 nearer the floor (DC-19), in `revised` |
| #110-004 | Base Mounting Plate | 1 | `110-004_BaseMountingPlate.scad` | machined, not printed |
| #120-001 | Base Long | 1 | `120-001_BaseLong.scad` | print fits on the bearing bores in `revised` |

## 200-ArmBody — Arm body and belt directors

[007.2 §](../../specs/007.2-Printed-Parts.md#arm-body-and-belt-directors--0075)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #200-001 | Arm Body | 1 | `200-001_ArmBody.scad` | `revised` fillets C onto the +Y box as D is, and the -Y ear onto its box as the +Y ear is, opens A and takes D through, widens D's gap to 8.6 for the idler's two bearings, relieves the ±X pillars off the J3 belts with K1 moved out behind them, lowers the webs' belt slot's floor off the lower stage-1 belt, and draws its print fits, the upper 6810's press bore from L2 up among them (the flap holes wait) |
| #200-002 | Pivot Stator Holder | 1 | `200-002_PivotStatorHolder.scad` | seats the C-201 spline in `revised`, its floor 0.3 deeper, where J2's drive closes on it (DC-19), and its body at the slip fit to the Arm Body's Ø65.1 bore; its ear slots move out with the Arm Body's K1 |
| #200-003 | Stator Balancer | 4 | `200-003_StatorBalancer.scad` | draws no fits of its own; the Arm Body's K1 and the holder's ear slot carry them |
| #200-006 | Calibration Arrows | 2 | `200-006_CalibrationArrows.scad` | fits wait for the arm body's assembly |
| #200-007 | L2 Tube Collar | 1 | `200-007_L2TubeCollar.scad` | `revised` only; `tube_collar.scad` owns the collar it and #200-008 share |
| #200-008 | Spacer Tube Collar | 2 | `200-008_SpacerTubeCollar.scad` | `revised` only; as #200-007, shorter, with the jack lugs: one on the Arm Body, one on the Ex Gear Mount carrying the jacks |
| #210-001 | Belt Director Caps | 3 | `210-001_BeltDirectorCap.scad` | `revised` only: no reference mesh exists; Ø9.5 x 2.0 disc, 5.0 mm plug |
| #210-002 | Belt Director Pulley | 1 | `210-002_BeltDirectorPulley.scad` | `revised` seats an MR85 in each end, Ø8.1, either side of a Ø7.0 rib |
| #210-003 | Idler Plug | 1 | `210-003_IdlerPlug.scad` | `revised` is the tube the D column's through hole takes, 14.9 long under a Ø11 x 2.0 head, held at both ends by its bolt; its reference mesh is `210-001_IdlerPlug.stl` |
| #210-004 | Small Belt Director | 2 | `210-004_SmallBeltDirector.scad` | `revised`: Ø9.5 x 2.0 head, shank 16.7 at the press clearance |
| #210-005 | Large Belt Director | 1 | `210-005_LargeBeltDirector.scad` | `revised`: Ø9.5 x 2.0 head, shank 26.0 at the press clearance |
| #210-006 | Idler Spacer | 2 | `210-006_IdlerSpacer.scad` | `revised` only: no reference mesh exists; Ø6.1 x 1.054 ring on the Idler Plug, its 0.45 wall an approved exception |

## 300-Pivot — Main pivot and motor end caps

[007.2 §](../../specs/007.2-Printed-Parts.md#main-pivot-and-motor-end-caps--0073-0074)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #300-001 | Main Pivot | 1 | `300-001_MainPivot.scad` | clears the code disc and the skirt's collar, and traps the end caps' nuts and pinches J1's strakes, in `revised` |
| #300-002 | Pivot Code Disk | 1 | `300-002_PivotCodeDisk.scad` | `revised` opens the bore by the slip clearance on the J2 drum |
| #300-005 | Motor Band | 2 | `300-005_MotorBand.scad` | `revised` only: no reference mesh exists; a ring whose set screws press the strakes onto the motor's flats |
| #311-001 | Motor End Cap (Base) | 1 | `311-001_MotorEndCapBase.scad` | press fits on the 6810 and the motor, the seat raised 1.0 (DC-19), and the cap screws' counterbores, in `revised` |
| #312-001 | Motor End Cap (Pivot) | 1 | `312-001_MotorEndCapPivot.scad` | `include`s #311-001's source with its own outline and counterbores; press fits on the 6810 and the motor in `revised` |

## 400-EndArm — End arm hub and pulleys

[007.2 §](../../specs/007.2-Printed-Parts.md#end-arm-hub-and-pulleys--0077)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #410-001 | Axis Intersection Half | 2 | `410-001_AxisIntersectionHalf.scad` (half A) and `410-001_AxisIntersectionHalf_B.scad` (half B) | `revised` draws the bolted pair: it presses the 6808 pockets and the two block strakes' blind slots, opens the channel's mouth and groove for the L2 Elbow Collar, and slips the four face bolts, their heads in A and their nuts in B's crush-rib traps |
| #410-002 | New Belt Pulley | 1 | `410-002_NewBeltPulley.scad` | `revised` presses the journals, on 6808s, and the 6703 pockets and slips the pegs and the rod holes; its rod holes follow #420-001's rods out |
| #410-003 | End Arm Code Disk | 1 | `410-003_EndArmCodeDisk.scad` | `revised` slips the rod holes on the M3 all-thread, which follow #420-001's rods out, and grows the hub to the 6808's inner race, taller so the disk clears #410-001 half B |
| #410-007 | Bearing Shim | 3 | `410-007_BearingShim.scad` | `revised` only; `layer="set"` draws the 0.2, 0.3 and 0.4 mm rings |
| #410-008 | L2 Elbow Collar | 1 | `410-008_L2ElbowCollar.scad` | `revised` only; `flanged_tube_clamp` on `tube_collar.scad`'s section, its flange trapped in the halves' groove |
| #420-001 | End Arm Hub | 1 | `420-001_EndArmHub.scad` | ⚠️ `revised` presses the 6703 seat, the spigot and the tube's counterbore, slips its foot in #420-002's slot (the Cap takes the bottom plate, its THE CAP'S BAND) and the tie rods' holes, fills the spigot solid and traps the nuts of #420-005's two flange screws in its front block (`l3_clamp.scad` owns the collar and its cuts); it owns the tie rods' radius, moved out from the reference's (its THE RODS) |
| #420-002 | End Arm Hub Cap | 1 | `420-002_EndArmHubCap.scad` | `revised` presses the MR128 pocket, slips the rod holes, carries the hub's bottom plate with the slot round #420-001's foot, and traps the tie rods' M3 nuts in crush-rib traps in its plain face, the holes, traps and bosses following #420-001's rods out; its MR128 pocket and the face under #421-001 stand lower by that pulley's drop |
| #420-005 | L3 Hub Collar | 1 | `420-005_L3HubCollar.scad` | `revised` only; `l3_clamp.scad`'s `l3_hub_collar()`, `flanged_tube_clamp` on C-505's section, its flange flush on #420-001's front face on two M2 × 16 |
| #421-001 | Internal Outer Pulley | 1 | `421-001_InternalOuterPulley.scad` | 40T in both configs; `revised` presses the bore on the tube, slips the set-screw holes and raises them 1.1 over the band, and takes the set screws' nuts in side-slot crush-rib traps; its slotted hub runs further up, dropping its band onto the Diff Shaft Pulley's |
| #421-002 | Internal Inner Pulley | 1 | `421-002_InternalInnerPulley.scad` | 40T in both configs; `revised` presses the journal, the MR128 pocket and the strake slots, the slots moved in to r 6.293 and blind short of the MR128 (walls ≥ 1 mm); the bore already clears the tube |
| #421-006 | Pulley Spacer | 2 | `421-006_PulleySpacer.scad` | `revised` is `previous`: the bore already stands the press clearance off the tube |
| #430-001 | External Outer Pulley | 1 | `430-001_ExternalOuterPulley.scad` | 108T in `revised`, which takes the set screws' nuts in side-slot crush-rib traps and turns the set screws through the windows, the teeth whole; `previous` is a parametric recreation of the 90T mesh |
| #430-002 | External Inner Pulley | 1 | `430-002_ExternalInnerPulley.scad` | 108T in `revised`, which presses the strake slots and the MR128 seat, the slots moved in to r 6.293 and blind over the MR128 (walls ≥ 1 mm); `previous` is a parametric recreation of the 90T mesh |

## 500-ExternalGear — External gear and mount

[007.2 §](../../specs/007.2-Printed-Parts.md#external-gear-and-mount--0078-0079)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #510-001 | External Gear | 1 | `510-001_ExternalGear.scad` | `revised` presses both 6810s into their seats |
| #511-001 | Ex Gear Motor End Cap | 1 | `511-001_ExGearMotorEndCap.scad` | seat and nut traps deepened in `revised`, and the three strake notches bridged, each with the M2 set screw that pinches its strake |
| #511-002 | Ex Gear Stator Holder | 1 | `511-002_ExGearStatorHolder.scad` | seats the C-201 spline on a boss in `revised`, where J3's stack closes; spigot's end counterbored over the Attach |
| #520-001 | Ex Gear Mount | 1 | `520-001_ExGearMount.scad` | `revised`: slip fits on the screws, the all-threads and the Nut Holder slots; press fits on the angle and rotate motors' bodies in P1, K1 and S1; G2's upper parts slip on the motor bolts' washers; the Spacer Tube Collar's flange-screw holes and nut traps in the column |
| #520-002 | Ex Gear Mount Top | 1 | `520-002_ExGearMountTop.scad` | `revised` presses the 6810 into its seat and slips the all-threads |
| #520-003 | Nut Holder A | 1 | `520-003_ExGearNutHold.scad` | `holder="A"`; `revised` draws slip fits on the all-thread and the nut |
| #520-004 | Nut Holder B | 1 | `520-003_ExGearNutHold.scad` | `holder="B"`, A's mirror image; `revised` draws slip fits on the all-thread and the nut |

## 600-StrainWave — Strain-wave drive adapters

[007.2 §](../../specs/007.2-Printed-Parts.md#strain-wave-drive-adapters--0073-0078)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #630-004 | Wave Gen Coupler | 3 | `630-004_WaveGenCoupler.scad` | one round piece in `revised`: a grub-screw grip on the shaft's flat and a Ø6 stub up C-201's wave generator bore (DC-19), with its fits |
| #630-005 | Flex Spline Attach | 3 | `630-005_FlexSplineAttach.scad` | flare and ridge removed, hub face raised for the Wave Gen Coupler (DC-19) and C-201 hub seated in `revised`; J3 sets `hub_drop` |
| #630-006 | Flex Spline Cap | 3 | `630-006_FlexSplineCap.scad` | C-201 hub clamped and the bore opened over the Wave Gen Coupler in `revised` |

## 700-Differential — Differential

[007.2 §](../../specs/007.2-Printed-Parts.md#differential--0076)

This is the one group whose files are `.scad`, not `.stl`: the source of record is parametric and the
printable mesh is rendered from it by [`render.rs --verify`](render.rs) into
`700-Differential/out/`, which is not tracked. Each part's original mesh is kept as what the render is
measured against, under [`Reference/meshes/700-Differential/`](Reference/meshes/700-Differential/) on the
shared stem.

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #710-001 | Split Gear Top | 1 | `710-001_SplitGearTop.scad` | rendered; `dist`-gated |
| #710-002 | Split Gear Bottom | 1 | `710-002_SplitGearBottom.scad` | rendered; `dist`-gated |
| #710-003 | Diff Keeper | 1 | `710-003_DiffKeeper.scad` | rendered; `dist`-gated; `revised` is a slit collar |
| #710-004 | Rotate Code Disk | 1 | `710-004_RotateCodeDisk.scad` | rendered; `dist`-gated |
| #720-001 | Diff Gear Shaft | 1 | `720-001_DiffGearShaft.scad` | rendered; `compare`-gated (blunted tips) |
| #720-002 | Diff Gear Axle | 1 | `720-002_DiffGearAxle.scad` | rendered; `compare`-gated (reference sheet) |
| #720-003 | Diff End Pulley | 1 | `720-003_DiffEndPulley.scad` | rendered; `dist`- and `outline`-gated |
| #720-004 | Diff Shaft Pulley | 1 | `720-004_DiffShaftPulley.scad` | rendered, `revised` only |
| #720-007 | Diff Rod Collar | 0 | — | withdrawn (CR-3A21), number not reused; the End Pulley's pins fix it on the rod |
| #720-008 | Diff Shaft Cap | 1 | `720-008_DiffShaftCap.scad` | rendered, `revised` only; holds Body B on the Diff Gear Shaft |
| #730-001 | Diff Body A | 1 | `730-001_DiffBodyA.scad` | rendered; `dist`- and `outline`-gated; `revised` seats J4's lower T-1s, runs #824's screws through to nuts in the pad under #730-006, fills the web, fills and lengthens its spigot for the L3 tube, traps two of #730-007's adjusters' nuts in its side bosses, and splits off its base as #730-006 (its THE LOWER PLATE) |
| #730-002 | Diff Body B | 1 | `730-002_DiffBodyB.scad` | rendered; `compare`-gated (not yet a faithful recreation) |
| #730-003 | L3 Lap Collar | 0 | — | withdrawn (CR-3A21), number not reused; #730-007 holds the L3 tube on #730-001's spigot |
| #730-004 | Diff Cover | 1 | `730-004_DiffCover.scad` | `revised` only; two halves joined by a tongue and groove, each screwed to Body B's barrel by 2 × M2 × 4 socket-head screws, seated in the flush skin, into nuts in the barrel's wall; half B (`730-004_DiffCover_B.scad`) carries J5's T-1 reader at press fits, the wires' gallery floor and internal channels (a keel down the back, closed by a lip on half A; a tunnel through the reader) and the Reader Cap's nut slots |
| #730-005 | Reader Cap | 1 | `730-005_ReaderCap.scad` | `revised` only; a cap over J5's emitters on the Diff Cover's +X end, held to half B by 2 × M2 × 4 socket-head screws into nuts in the half |
| #730-006 | Diff Body A Lower Plate | 1 | `730-006_DiffBodyALowerPlate.scad` | `revised` only; #730-001's base, drawn from that file's THE LOWER PLATE in Body A's frame: the 6703 seat, the key's pocket, the posts' rebates and knobs, #824's nut traps and two of #730-007's adjusters' nut traps |
| #730-007 | L3 Body A Collar | 1 | `730-007_L3BodyACollar.scad` | `revised` only; `l3_clamp.scad`'s `l3_body_a_collar()`: #420-005's sleeve, its flange closed over the tube's end, holding the heads of four M2 × 12 adjusters into nuts in #730-001 and #730-006 |

## 800-Harness — Wire harness

[007.2 §](../../specs/007.2-Printed-Parts.md#wire-harness--00710)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #800-001 | Wire Entry Left | 1 | `800-001_WireEntryLeft.scad` |  |
| #800-002 | Wire Entry Right | 1 | `800-002_WireEntryRight.scad` | `include`s #800-001's source and draws its mirror image |
| #800-003 | Main Pivot Plug A | 1 | `800-003_MainPivotPlugA.scad` | slip fit in the Main Pivot's H1 bore in `revised` |
| #800-004 | Main Pivot Plug B | 1 | `800-004_MainPivotPlugB.scad` | `include`s #800-003's source and selects B, with the wire channel; slip fit as A's |
| #800-005 | Fan Bracket | 1 | `800-005_FanBracket.scad` | press fit on the fan, and flush corner pads, countersunk for its four screws, in `revised`; `fan_hardware.scad` draws the fan and screws as stand-ins |
| #800-006 | PCB Bracket | 2 | `800-006_PCBBracket.scad` | `revised` opens the ring to the 28.75 tube at slip and pinches it with a set screw |
| #800-007 | PCB Spacer | 4 | `800-007_PCBSpacer.scad` |  |
| #810-001 | 6-pin strain relief, top | 10 | `810-001_6PinStrainReliefTop.scad` | comb shared with #810-002 (`strain_relief_comb.scad`) |
| #810-002 | 6-pin strain relief, bottom | 10 | `810-002_6PinStrainReliefBottom.scad` | comb shared with #810-001 |
| #821 | Photointerrupter shroud — base | 1 | `821_PhotointerrupterShroudBase_A.scad` | ⚠️ |
| #822 | Photointerrupter shroud — pivot | 1 | `822_PhotointerrupterShroudPivot_A.scad` | ⚠️; press fits on the T-1 packages in `revised` |
| #823 | Photointerrupter shroud — end arm | 1 | `823_PhotointerrupterShroudEndArm.scad` | measured against its mesh as repaired in place ([README § Known defects](README.md#known-defects)) |
| #824 | Photointerrupter shroud — angle | 1 | `824_PhotointerrupterShroudAngle.scad` | press fits on the T-1 packages in `revised`, held by two M2 × 30 screws through Body A in place of the nails, its foot on the pad on #730-001's top face |
| #825 | Photointerrupter shroud — rotate | 0 | — | withdrawn (CR-3A21); J5's reader is in #730-004's half B |

## 900-ToolInterface — Tool interface

[007.2 §](../../specs/007.2-Printed-Parts.md#tool-interface-and-gripper--00711)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #900-001 | Tool Interface Body | 1 | `900-001_ToolInterfaceBody.scad` | ⚠️ `revised` opens the M3 and M2 bolt holes and nut traps to slip, seats the M3 nuts' side-slot traps on their bolt holes, ribs the traps, presses the servo pocket, and cuts the wire bundle's tie anchor (A1) |
| #911-001 | Roll Body | 1 | `911-001_RollBody.scad` | `revised` presses the 6703s' seats and the roll XL-320's rim, and opens the bolt holes and counterbores to slip |
| #911-002 | Roll Driver | 1 | `911-002_RollDriver.scad` | `revised` presses the shaft into the two 6703s, where it only locates, cuts the countersunk roll bolts' countersinks (C2), and sizes the horn's drive bosses at press, solid with no pins |
| #912-001 | Span Mount | 1 | `912-001_SpanMount.scad` | `revised` opens the strake slot to the strip's press fit and cuts the strake's pinch (P1), opens the bolt holes to slip with ribbed M2 nut traps in place of the washer pockets, widens the ring's foot to clamp the 6703's inner race, sizes the span XL-320's nubs at press, and fills the servo bolts' counterbores |
| #912-002 | Span Driver | 1 | `912-002_SpanDriver.scad` | `revised` presses the spline bore and key slot onto the XL-320's output and opens the M2.6 bolt hole and counterbore to slip |
| #912-004 | Strake Pad | 1 | `912-004_StrakePad.scad` | Designed, `revised` only: the pad the M2 set screw drives onto the Span Mount's strake |

## 920-ParallelGripper — Parallel gripper (baseline)

[007.2 §](../../specs/007.2-Printed-Parts.md#tool-interface-and-gripper--00711)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #920-001 | Static Finger | 1 | `920-001_StaticFinger.scad` | ⚠️ `revised` presses the MR128 seats and the strake slot, opens the column socket and plate slot to slip, stands the plate slot off the span XL-320 at press, takes the span XL-320's two bolts through its squared base, guards the Pinion Gear's teeth, and cuts the grip tube's two grooves |
| #920-002 | Dynamic Finger | 1 | `920-002_DynamicFinger.scad` | ⚠️ `revised` opens the rail's bearing faces in the T-slot to slip, gives the rack teeth slip backlash, and cuts the grip tube's two grooves |
| #920-005 | Pinion Gear | 1 | `920-005_PinionGear.scad` | ⚠️ `revised` opens the drive slot, nut trap, bolt hole and key recess to slip, moves the spacer collar onto the EXT, and chamfers the teeth's top corner |
| #920-006 | Pinion Bearing EXT | 1 | `920-006_PinionBearingExt.scad` | ⚠️ `revised` presses the journal into the two MR128s and opens the bolt bore and keyed nose to slip, and carries the spacer collar from the Pinion Gear |

## 930-ClawGripper — Claw gripper (alternate, quantity 0)

[007.2 §](../../specs/007.2-Printed-Parts.md#not-in-the-build-list)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #930-001 | Claw Finger | 0 | `930-001_ClawFinger.scad` | Designed, `revised` only: opens the hex bore to slip on a Claw Axle's seat, thins the hub's teeth by slip backlash, opens the set-screw hole to slip, and cuts the grip tube's two grooves |
| #930-002 | Claw Gear | 0 | `930-002_ClawGear.scad` | Designed, `revised` only: opens the hex bore to slip on a Claw Axle's seat, thins the sector's teeth by slip backlash, and opens the set-screw hole to slip |
| #930-003 | Claw Body | 0 | `930-003_ClawBody.scad` | Designed, `revised` only: presses the MR128 seats, takes the Static Finger's fits on the Span Mount, traps the cap bolts' nuts, stands its grooves and rim at slip, and runs the moving parts clear |
| #930-004 | Claw Pinion | 0 | `930-004_ClawPinion.scad` | Designed, `revised` only: the Span Driver's spline end and its fits, the teeth thinned by slip backlash, and the journal pressed into the cap's MR128 |
| #930-005 | Claw Cap | 0 | `930-005_ClawCap.scad` | Designed, `revised` only: presses the three MR128 seats, stands its groove at slip, and opens the bolt holes to slip |
| #930-006 | Claw Axle | 0 | `930-006_ClawAxle.scad` | Designed, `revised` only: presses the journals into the MR128s, opens the cross holes to slip, and traps a set screw's nut in each |
| #930-007 | Claw Follower Finger | 0 | `930-007_ClawFollowerFinger.scad` | `930-001_ClawFinger.scad` with `SIDE = "follow"`: the drive finger mirrored, its hub's teeth moved half a pitch |
| #930-008 | Claw Finger Wall | 0 | `930-008_ClawFingerWall.scad` | Designed, `revised` only: stands its lips at slip in the grooves, and the blades at running clearance |
| #930-009 | Claw Body, 4-finger | 0 | `930-009_Claw4Body.scad` | `930-003_ClawBody.scad` with `$claw_fingers = 4` |
| #930-010 | Claw Finger Wall, 4-finger | 0 | `930-010_Claw4FingerWall.scad` | `930-008_ClawFingerWall.scad` with `$claw_fingers = 4` |
| #930-011 | Claw Axle, 4-finger | 0 | `930-011_Claw4Axle.scad` | `930-006_ClawAxle.scad` with `$claw_fingers = 4` |
| #930-012 | Claw Pinion, 4-finger | 0 | `930-012_Claw4Pinion.scad` | `930-004_ClawPinion.scad` with `$claw_fingers = 4` |

Quantities for the 2-finger and the 4-finger claw are
[007.11](../../specs/007-Bill-of-Materials.md#00711-tool-interface--gripper)'s; `claw_params.scad` holds the
dimensions the parts share, and `claw_gears.scad` draws their teeth and the housing's outline.

## 950-Tooling — Tooling

[007.2 §](../../specs/007.2-Printed-Parts.md#tooling--solder-jigs)

| PBS # | Part | Qty | File | |
|---|---|---|---|---|
| #830-001 | Solder jig — 6-pin holder | 2 | `830-001_SolderJig6PinHolder.scad` | `revised` is `previous`: the lead grooves rest a bought header, with no fit; shares `lead_groove.scad` with #830-002 |
| #830-002 | Solder jig — LED rig | 1 | `830-002_SolderJigLEDRig.scad` | `revised` is `previous`; shares `lead_groove.scad` with #830-001 |

## One geometry, two part numbers

One file satisfies two BOM lines. It is stored once, under the lower number:

| File | Also serves | Status |
|---|---|---|
| `500-ExternalGear/520-003_ExGearNutHold.scad` | #520-004 Nut Holder B | The source draws both holders, B as A's mirror image, chosen by `holder` |

## Parts shipped as an A/B pair

[007.2](../../specs/007.2-Printed-Parts.md) counts one photointerrupter shroud per joint, but two of them,
and the Diff Cover, ship as two halves. **Both halves must be printed.** They are stored as `_A` and `_B`:

- `800-Harness/821_PhotointerrupterShroudBase_A.scad` + `_B.scad` (body and the plate it stands on)
- `800-Harness/822_PhotointerrupterShroudPivot_A.scad` + `_B.scad` (the halves either side of the code disk)
- `700-Differential/730-004_DiffCover.scad` + `_B.scad` (half A, and half B with J5's reader)

## Flagged rows

- **#100-003 Pivot Skirt** — The only source was the Dropbox in-work folder; it appears in neither
  Thingiverse set.
- **#110-001 Base Mount Bottom** — The file was the un-bolted predecessor until 2026-09-07, and it carried
  no robot-side mounting holes at all. Replaced by the bolted part the design of record calls for; see
  [README § Known defects](README.md#known-defects) for the evidence, and
  [004 § Base mounting plate](../../specs/004-Mechanical-Architecture.md#base-mounting-plate) for the hole
  pattern it now carries.
- **#200-001 Arm Body** — The file was the wrong part until 2026-09-05: it held
  `ArmBodyFrontStrakeMED.stl`, not `ArmBodyWEncode.stl`. Corrected in place from
  [thing:3781990](https://www.thingiverse.com/thing:3781990); see
  [README § Known defects](README.md#known-defects) for the evidence and what it implies for the rest of
  the mirror.
- **#420-001 End Arm Hub** — `EndArmHubJoined` was selected. `EndAxisHubXLSolidDeCant` was the other
  candidate and has been discarded; recover it from
  [thing:3781990](https://www.thingiverse.com/thing:3781990) if the hub does not fit.
- **#900-001 Tool Interface Body** — No mesh was ever published, but the `.scad` renders it. Its
  reference mesh is its STEP, tessellated; the [header](900-ToolInterface/900-001_ToolInterfaceBody.scad)
  gives how.
- **#920-001 Static Finger** — No mesh was ever published, but the `.scad` renders it. Its reference
  mesh is exported from the glTF body; the [header](920-ParallelGripper/920-001_StaticFinger.scad) gives how.
- **#920-002 Dynamic Finger, #920-005 Pinion Gear and #920-006 Pinion Bearing EXT** — No mesh was ever
  published; each reference mesh is its STEP, tessellated.
- **#930-001 to #930-012, the claw** — Designed, with no reference mesh. The legacy claw finger and Finger
  Cap they replace, published as `920-002_DynamicFinger.stl` and `920-003_FingerCap.stl`, are retired to
  `Reference/superseded/` under their published numbers; see
  [009 § The claw](../../specs/009-Design-Completion.md#the-claw).

## Span gauges and retired rigs

The HD sets shipped eight jig bodies for bonding the CF spans. The tubes are clamped now (CR-3A21), so the
six span rigs are retired: `GlueRig_ArmBodyToEndArmHub_A/B/C`, `GlueRig_ArmBodyToExGear` and
`GlueRig_EndArmHubToDiff_A/B`. Their meshes are in `Reference/superseded/`, and their `.scad` sources and
the `l2_rig_joint.scad` and `l3_rig_joint.scad` they shared are in git history. The L3 rig's mesh there is
the part corrected by [CR-3A17](../../CHANGES.md#cr-3a17-dc-11-resolved-to-a-coupon-print), 2.000 mm
shorter than the shipped body, which is kept beside it as `GlueRig_EndArmHubToDiff_B_span309500.stl`.

The epoxy cartridge tools, `GlueRig_EpoxyHolder` and `GlueRig_EpoxyPlunger`, are retired too, since
nothing in the robot is bonded; their meshes are in `Reference/superseded/` and their sources in git
history. `950-Tooling/` holds the three span gauges that
replace the rigs, `SpanGauge_L2`, `SpanGauge_ExGear` and `SpanGauge_L3`, with `span_gauge.scad`. They are
listed with the span each one sets in
[007.2's tooling section](../../specs/007.2-Printed-Parts.md#tooling--span-gauges). `950-Tooling/RodDrillJig`
drills the differential's CF rod for its pins ([007.2](../../specs/007.2-Printed-Parts.md#tooling--rod-drill-jig)).

## Print-fit coupon

`950-Tooling/fit_coupon.scad` is the coupon a machine is qualified on before the part set is printed. It
carries no PBS number, because it is not a robot part. It is
[007.2 § Print fits](../../specs/007.2-Printed-Parts.md#print-fits)'s, and it draws its fits from
`print_fit.scad` exactly as the parts do.
