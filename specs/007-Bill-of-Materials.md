# 007 — Bill of Materials

This document lists the parts that realize the mechanical architecture ([004](004-Mechanical-Architecture.md))
and electronics ([005](005-Electronics-and-Control.md)). It is a **derived artifact**: when the design
changes, regenerate this list. Parts are organized by subassembly; subassembly numbers match the assembly
steps in [008-Assembly.md](008-Assembly.md). Legacy Product Breakdown Structure (PBS) part numbers are
retained in the `PBS #` column for traceability to the source parts library.

Open design items are cross-referenced to
[009-Design-Completion.md](009-Design-Completion.md). Order fasteners and bearings in excess — the aggregate
totals below carry no slack, and several rows depend on [009](009-Design-Completion.md) items being finalized.

**To order or fabricate parts, use the derived lists rather than this document** —
[007.1](007.1-Parts-Catalog.md) for anything purchased or fabricated,
[007.2](007.2-Printed-Parts.md) for anything printed. Both are de-duplicated across the whole robot, where
this document counts a part once per subassembly that consumes it. This document is the by-subassembly view
and the source those two are generated from; each carries its own regeneration procedure.

## Subassembly summary

| # | Subassembly | PBS | Open item |
|---|---|---|---|
| [007.1](#0071-span-gauges) | Span gauges (tooling) | F | — |
| [007.2](#0072-base) | Base | A | — |
| [007.3](#0073-harmonic-drive-motors) | Harmonic Drive Motors (J1, J2) | D | — |
| [007.4](#0074-main-pivot) | Main Pivot (J2) | C | — |
| [007.5](#0075-arm-body) | Arm Body (L2) | B | — |
| [007.6](#0076-differential) | Differential (J4/J5) | H | — |
| [007.7](#0077-end-arm-hub) | End Arm Hub (L3) | E | — |
| [007.8](#0078-external-gear) | External Gear (J3 drive) | G | — |
| [007.9](#0079-external-gear-mount--differential-motors) | Ex Gear Mount + Diff Motors (J4/J5) | I | — |
| [007.10](#00710-wire-harness) | Wire Harness | J | [DC-7](009-Design-Completion.md#motor-control-pcb) |
| [007.11](#00711-tool-interface--gripper) | Tool Interface / Gripper | K–O | — |

## Strain-wave component set (applies to 007.3 and 007.8)

Each of the three 52:1 drives (J1, J2, J3) takes one component set
([004](004-Mechanical-Architecture.md#base-joints-j1j3-strain-wave-drive)), so **nine special-order parts**
are needed in all. Confirmed as three
**HanZhen `XB1-AS-C-32(14)-52`** sets, USD 120 each
([C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set)). **Order this first:** it carries the
longest lead time in the build (9–12 weeks).

---

## 007.1 Span Gauges
The span gauges are **tooling** — printed bars that set each tube's span before its sliding end is clamped
([008.1](008-Assembly.md#0081-tube-spans)). They add **nothing** to this bill: the tubes, collars and
screws of each span are the robot's own, counted in their own subassemblies below, and the gauges
themselves are printed parts listed in [007.2 § Tooling](007.2-Printed-Parts.md#tooling--span-gauges),
which also records the span each gauge sets.

## 007.2 Base
Realizes the bolted base ([004](004-Mechanical-Architecture.md#base-j1)).

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #100-001 | Base Clamp | 3D print | 1 | One clamp; seat and stack per [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate) |
| #100-002 | Base Code Disc | 3D print | 1 | |
| #100-003 | Pivot Skirt | 3D print | 1 | |
| #110-001 | Base Mount Bottom | 3D print | 1 | |
| #110-002 | Base Stator Holder | 3D print | 1 | |
| #110-003 | 133 × 12.6 × 3.2 mm CF strake | Fabricate | 3 | Cut from [C-501](007.1-Parts-Catalog.md#c-501--carbon-fibre-strip-125--500) — .125″ × .500″ stock |
| #110-004 | **Base Mounting Plate** | Machine (metal) | 1 | Material, thickness, footprint, and hole patterns per [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate). Cut from [`110-004_BaseMountingPlate.scad`](../Hardware/Models/100-Base/110-004_BaseMountingPlate.scad) |
| — | M6 bolt + 2 washers + nut (plate to work surface) | Off the shelf | 4 sets | Class 8.8 or better; length and the T-slot clamp alternative are in [004](004-Mechanical-Architecture.md#base-mounting-plate) |
| — | M6 × 18 mm socket head cap screw (Base Mount Bottom to plate) | Off the shelf | **8** | Driven from inside the base into the plate's tapped holes; head seats in the flange counterbore, so no washer is used |
| #120-001 | Base Long | 3D print | 1 | |
| #120-002 | 133 × 12.6 × 3.2 mm CF strake | Fabricate | 3 | Cut from [C-501](007.1-Parts-Catalog.md#c-501--carbon-fibre-strip-125--500) — .125″ × .500″ stock |
| — | M2 × 4 mm set screw (grub, cup point) | Off the shelf | 3 | The Long's strake pinches ([C-627](007.1-Parts-Catalog.md#6-fasteners); [008.2](008-Assembly.md#0082-base) step 3) |
| #660-001 | M2 nuts | Off the shelf | 3 | The pinches' thread |
| #120-003 | 105 mm M3 all-thread | Fabricate | 3 | |
| #620-006 | 6810 bearing | Off the shelf | 1 | The Base Long's lower bore ([008.4](008-Assembly.md#0084-main-pivot) step 9a). Its upper bore takes the Base Motor End Cap's bearing, counted in [007.3](#0073-harmonic-drive-motors) |
| #660-002 | M3 nuts | Off the shelf | **8** | 7, plus one for the clamp |
| #642-004 | M3 × 20 mm socket head screw | Off the shelf | 1 | The clamp bolt — see [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate) |
| #670-003 | #6 washers | Off the shelf | 3 | |

*(The previous version's #111-001 Foot ×6 and #111-002 aluminium strake ×6 do not appear in this design;
the Base Mounting Plate takes their place.)*

## 007.3 Harmonic Drive Motors
Builds the **base (J1)** and **pivot (J2)** motor assemblies — 2 of the 3 strain-wave drives (the 3rd is in
[007.8](#0078-external-gear)). Quantities are **per motor** (×2).

| PBS # | Part | Type | Qty (per motor) | Notes |
|---|---|---|---|---|
| #311-001 / #312-001 | Motor End Cap (Base / Pivot) | 3D print | 1 | |
| #610-001 | NEMA-17 stepper, 0.9°/step | Off the shelf | 1 | |
| #620-006 | 6810 bearing | Off the shelf | 1 | |
| #630-001 | **Flex Spline** | Special order | 1 | Part of the strain-wave component set — [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) |
| #630-002 | **Wave Generator** | Special order | 1 | Part of the strain-wave component set — [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) |
| #630-003 | **Stator Gear** | Special order | 1 | Part of the strain-wave component set — [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) |
| #630-004 | Wave Gen Coupler | 3D print | 1 | |
| #630-005 | Flex Spline Attach | 3D print | 1 | |
| #630-006 | Flex Spline Cap | 3D print | 1 | |
| #641-002 | M2 × 16 mm bolts | Off the shelf | 6 | Flex spline hub, through the Attach and the Cap |
| #641-003 | M2 × 20 mm bolts | Off the shelf | 4 | |
| #642-003 | M3 × 12 mm socket head screws | Off the shelf | 10 | 4 Attach, 6 circular spline |
| — | M2 × 4 mm set screw (grub, cup point) | Off the shelf | 1 | Wave Gen Coupler, on the shaft's flat ([C-627](007.1-Parts-Catalog.md#6-fasteners)). **Was M3 × 4**; M2 leaves 1 mm round the coupler's nut pocket |
| #660-001 | M2 nuts | Off the shelf | 11 | **Was 10.** 10, and 1 Wave Gen Coupler |
| #660-002 | M3 nuts | Off the shelf | 6 | **Was 7.** 6 circular spline, in the Stator Holder |
| #670-001 | M2 washers | Off the shelf | 4 | |
| #670-003 | #6 washers | Off the shelf | 4 | |

## 007.4 Main Pivot
J2 shoulder structure ([004](004-Mechanical-Architecture.md#main-pivot-j2-and-arm-body-j3-support--l2)).

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #300-001 | Main Pivot (printed body) | 3D print | 1 | |
| #300-002 | Pivot Code Disk | 3D print | 1 | |
| — | M2 × 25 mm countersunk screws | Off the shelf | 4 | **Were M2 × 12 socket head.** Pivot Code Disk to the Main Pivot, heads flush in its flat face ([008.4](008-Assembly.md#0084-main-pivot) step 5; [C-642](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 16 mm socket head screws | Off the shelf | 2 | J1's shroud `#821`, body to plate, in place of its nails ([008.4](008-Assembly.md#0084-main-pivot) step 19; [C-602](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | **6** | **Was 4.** 4 in the Main Pivot's +X face, for the code disk's screws; 2 in `#821`'s plate, for its body's screws |
| #300-003 | 126 × 8.3 × 3.2 mm CF strake | Fabricate | 2 | Cut from [C-510](007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325) — .125″ × .325″ stock. **Was cut from C-501 and chamfered**; the narrower strip clears the 6810 bores square ([DC-16](009-Design-Completion.md#main-pivot-placement)). Unchanged in length; the strakes set no link length. L1 is set by the base stack in [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate) |
| #300-006 | 81 × 8.3 × 3.2 mm CF strake | Fabricate | 2 | Cut from [C-510](007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325) — .125″ × .325″ stock. The J1 strakes in the two slots that stop short of the J2 strakes ([008.4](008-Assembly.md#0084-main-pivot) step 1) |
| #300-004 | 146 × 8.3 × 3.2 mm CF strake | Fabricate | 4 | Cut from [C-510](007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325) — .125″ × .325″ stock |
| #300-005 | Motor Band | 3D print | 2 | One round each motor, pressing its strakes onto the motor's flats |
| — | M3 × 16 mm socket head screws | Off the shelf | 8 | Four per Motor End Cap, into the Main Pivot ([C-620](007.1-Parts-Catalog.md#6-fasteners)) |
| #642-006 | M3 × 4 mm set screw (grub, cup point) | Off the shelf | 8 | Four per Motor Band ([C-618](007.1-Parts-Catalog.md#6-fasteners)) |
| #642-005 | M3 × 6 mm set screw (grub) | Off the shelf | 4 | The J1 drum's strake pinches ([C-606](007.1-Parts-Catalog.md#6-fasteners)) |
| #642-004 | M3 × 8 mm socket head screws | Off the shelf | **5** | **Was 3.** Pivot Skirt to the Main Pivot ×3 ([008.4](008-Assembly.md#0084-main-pivot) step 18), and J1's shroud `#821`'s plate to its −Y face ×2 (step 19) ([C-607](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | 25 | 5 in the side traps (3 for the Pivot Skirt, 2 for `#821`'s plate), 8 for the End Cap screws, 8 in the Motor Bands, 4 for the J1 pinches |

Also consumes the two motor assemblies from [007.3](#0073-harmonic-drive-motors), and the Base Long's 6810
bearing and the Base Code Disk / Base Stator Holder from [007.2](#0072-base) — see
[008.4](008-Assembly.md#0084-main-pivot).

## 007.5 Arm Body
L2 span (J2→J3) plus belt-director sub-unit. The L2 tube length is specific to this version.

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #200-001 | Arm Body (printed) | 3D print | 1 | Holds the L2 tube and the spacer ([004.1](004.1-Joints.md#links-l2-and-l3) rows 9 and 11) |
| #200-002 | Pivot Stator Holder | 3D print | 1 | |
| #200-003 | Stator Balancer | 3D print | 4 | |
| #200-005 | 1" CF square tube | Fabricate | 1 | **Cut length 263.0 mm.** This span is L2 ([C-504](007.1-Parts-Catalog.md#c-504--braided-carbon-fibre-square-tube-1)) |
| #200-006 | Calibration Arrows | 3D print | 2 | |
| #200-007 | L2 Tube Collar | 3D print | 1 | Clamps the L2 tube at the Arm Body ([008.1](008-Assembly.md#0081-tube-spans)) |
| #200-008 | Spacer Tube Collar | 3D print | **2** | **Was 1.** One clamps the spacer `#520-006` at the Arm Body ([008.1](008-Assembly.md#0081-tube-spans)); the second, turned to face it, holds the Ex Gear Mount on the spacer with its jacks, its hardware in [007.9](#0079-external-gear-mount--differential-motors) ([004.1](004.1-Joints.md#links-l2-and-l3) rows 11 and 12) |
| #620-006 | 6810 bearing | Off the shelf | 1 | |
| #210-001 | Belt Director Caps | 3D print | 3 | |
| #210-002 | Belt Director Pulley | 3D print | 1 | |
| #210-003 | Idler Plug | 3D print | 1 | |
| #210-004 | Small Belt Director | 3D print | 2 | |
| #210-005 | Large Belt Director | 3D print | 1 | |
| #210-006 | Idler Spacer | 3D print | **2** | One between each MR85's inner race and its plate ([008.5](008-Assembly.md#0085-arm-body) step 9) |
| #620-001 | MR85 bearing | Off the shelf | **2** | **Was 1.** One in each end of the Belt Director Pulley |
| #620-002 | MR128 bearing | Off the shelf | 6 | |
| #641-003 | M2 × 20 mm bolt | Off the shelf | **6** | Through the Tube Collars' flanges, 3 each ([C-603](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nut | Off the shelf | **8** | **Was 6.** 6 in the Arm Body's N2 pockets, for the collars' flange bolts; 2 in J2's reader cap `#822` B, for its screws |
| — | M2 × 14 mm socket head screws | Off the shelf | 2 | J2's reader cap `#822` B, down through the encoder flap ([008.5](008-Assembly.md#0085-arm-body) step 11; [C-643](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 10 mm bolts | Off the shelf | **3** | **Was 4.** Two across the L2 Tube Collar's slit, one across the Spacer Tube Collar's ([C-609](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | **3** | **Was 4.** In the collars' far ears |

The belt directors sit in the J4/J5 drive path and are **idlers**: `#210-002` measures as a **26T GT2**
toothed pulley (tip Ø 15.92, root Ø 14.61 — the same ≈0.13 mm under-standard tip as every other printed
pulley in the set), and [008.5](008-Assembly.md) mounts it on an *idler plug* rather than a shaft. It
engages the belt teeth to route the belt and **contributes no reduction**, because an idler in a single
belt path passes the same belt from driver to driven whatever its own count. The net 13.5:1 and the tooth
counts that realize it are specified in [004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5). Verify wrist
resolution empirically after build.

## 007.6 Differential
J4/J5 wrist ([004](004-Mechanical-Architecture.md#wrist-and-differential-j4j5)). This
parts list realizes the previous version's differential, built as a working substitute per
[004 § Wrist and differential](004-Mechanical-Architecture.md#wrist-and-differential-j4j5).

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #710-001 | Split Gear Top | 3D print | 1 | The dimensional datum for checking `#710-002` |
| #710-002 | Split Gear Bottom | 3D print | 1 | Former scale defect resolved — corrected STL and parametric source committed ([DC-11(f)](009-Design-Completion.md#procurement-data)) |
| #710-003 | Diff Keeper | 3D print | 1 | **Was 2.** The second, which joined the Front Panel, is withdrawn ([008.6](008-Assembly.md#0086-differential) step 21) |
| #710-004 | Rotate Code Disk | 3D print | 1 | |
| #710-005 | 25 × 5.6 × 2.5 mm CF strake | Fabricate | 3 | Cut from [C-502](007.1-Parts-Catalog.md#c-502--carbon-fibre-strip-092--220) — .092″ × .220″ stock |
| #710-006 | AXK0819 thrust bearing (1/4") | Off the shelf | 1 | |
| #710-007 | AS thrust races | Off the shelf | 2 | |
| #720-001 | Diff Gear Shaft | 3D print | 1 | Its band's hex key carries `#720-004` |
| #720-002 | Diff Gear Axle | 3D print | 1 | |
| #720-003 | Diff End Pulley | 3D print | 1 | **80T GT2** per [004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5) |
| #720-004 | Diff Shaft Pulley | 3D print | 1 | **80T GT2** — the Diff Gear Shaft's input ([DC-12](009-Design-Completion.md#wrist-pulley-rework)) |
| #720-006 | 91 × 8 × 6 mm CF rod | Fabricate | 1 | **Was 96.** Cut to the length that brings the Diff End Pulley's band onto the Internal Inner Pulley's ([DC-12](009-Design-Completion.md#wrist-pulley-rework)). Drilled for its pins at assembly in the Rod Drill Jig ([008.6](008-Assembly.md#0086-differential) step 16) |
| #720-008 | Diff Shaft Cap | 3D print | 1 | Holds Body B on the Diff Gear Shaft ([004.1](004.1-Joints.md#differential-j4-j5) row 28a) |
| #730-001 | Diff Body A | 3D print | 1 | Its spigot takes the L3 tube's far end, set off the L3 Body A Collar by four adjusters ([004.1](004.1-Joints.md#links-l2-and-l3) row 21) |
| #730-006 | Diff Body A Lower Plate | 3D print | 1 | **New.** Body A's base, bolted on so that C-301's loop can be fitted closed; it seats J4's rear 6703 ([004.1](004.1-Joints.md#differential-j4-j5) row 28e) |
| #730-007 | L3 Body A Collar | 3D print | 1 | **New.** Clamps the L3 tube's far end by two M3 × 10 across its slit, and sets L3's span and C-301's tension by four M2 × 12 adjusters into nuts in Body A ([004.1](004.1-Joints.md#links-l2-and-l3) row 21) |
| #730-002 | Diff Body B | 3D print | 1 | |
| #730-004 | Diff Cover | 3D print | 1 | **New.** Two halves, both printed, each screwed to Diff Body B by two M2 × 4 socket-head screws into nuts in Body B's barrel; the wires run in channels in half B, which half A closes; half B carries J5's reader, which replaces `#825` ([004.1](004.1-Joints.md#differential-j4-j5) row 28c) |
| #730-005 | Reader Cap | 3D print | 1 | **New.** Over J5's emitters at the Diff Cover's +X end, screwed to half B by two M2 × 4 socket-head screws into nuts in half B ([004.1](004.1-Joints.md#differential-j4-j5) row 28d) |
| #620-002 | MR128 bearing | Off the shelf | 4 | **Was 2.** Four Ø12 seats: both ends of `#720-001`, and one in each Split Gear half ([DC-11(e)](009-Design-Completion.md#procurement-data)) |
| #620-003 | 6703 bearing | Off the shelf | 6 | **Was 5.** Five Ø23 seats in this subassembly's own parts, and a sixth that [008.6](008-Assembly.md#0086-differential) step 2 presses into `#420-001` ([DC-11(e)](009-Design-Completion.md#procurement-data)) |
| #620-004 | 6705 bearing | Off the shelf | 1 | |
| #642-005 | M3 × 6 mm set screws | Off the shelf | 3 | |
| #660-002 | M3 nuts | Off the shelf | **9** | **Was 2.** 7 for the rod pins, 2 in the L3 Body A Collar's far ear |
| — | M3 × 4 mm set screws (grub, dog point) | Off the shelf | 7 | The rod pins: 3 in the Diff End Pulley, 4 in the Diff Gear Axle ([C-638](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 5 mm set screws (grub, cone point) | Off the shelf | 4 | The Split Gear's split lock and backlash wedge ([C-637](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 thin nuts | Off the shelf | 4 | The split lock's, trapped on the Split Gear Top's bore face ([C-624](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 4 mm set screws (grub, flat point) | Off the shelf | 3 | The Split Gear Top's strake pinches, through the Rotate Code Disk's tabs ([C-623](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 10 mm set screws (grub, cone point) | Off the shelf | 3 | The Diff Shaft Pulley's band lock ([C-633](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 8 mm socket head screw | Off the shelf | 1 | The Diff Keeper's ([C-634](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 4 mm socket-head screws | Off the shelf | 6 | Four hold the Diff Cover's halves to Diff Body B, two the Reader Cap to half B ([C-641](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 30 mm socket head screws | Off the shelf | 2 | **Were M2 × 10.** They hold the angle shroud `#824` on Diff Body A and run through it to the pad under its lower plate, holding the plate on ([C-644](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 12 mm socket head screws | Off the shelf | 4 | The L3 Body A Collar's adjusters ([C-601](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 10 mm socket head screws | Off the shelf | 2 | Across the L3 Body A Collar's slit ([C-609](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | **19** | **Was 5.** 3 strake pinches, 3 band lock, 1 Diff Keeper, 2 in the pad under Diff Body A's lower plate for `#824`, 4 in Diff Body B's barrel pockets for the Diff Cover, 2 in the Diff Cover's half B for the Reader Cap, 4 in Diff Body A and its lower plate for the L3 Body A Collar's adjusters |

`#720-005`, five 60 × 4.4 × 1.5 mm CF strakes, is **withdrawn**: no part in this subassembly carries a slot
that would take one, and no step places them ([DC-11(e)](009-Design-Completion.md#procurement-data)). The
four `#680-001` #19 finishing nails that locked the Split Gear's halves are **withdrawn**: the split lock's
set screws replace them ([004.1](004.1-Joints.md#differential-j4-j5) row 22).

Two collars are **withdrawn**, and neither number is reused: `#720-007`, the Diff Rod Collar, with its
M2 × 8 screw and heat-set insert, and `#730-003`, the L3 Lap Collar, with its two M3 × 10 screws and their
nuts. The joints that replace them are [004.1](004.1-Joints.md#differential-j4-j5) row 26 and
[004.1](004.1-Joints.md#links-l2-and-l3) row 21. The L3 clamp's two M3 × 30 through-bolts at Diff Body A,
their washers and their nuts are withdrawn with the brackets they ran between: the L3 Body A Collar
`#730-007` holds the tube there.

Consumables: low-strength threadlocker ([C-811](007.1-Parts-Catalog.md#8-consumables-and-tooling)) on the
band lock and on the split lock's screws unless they are nylon-patched; medium-strength
([C-804](007.1-Parts-Catalog.md#8-consumables-and-tooling)) on the rod pins
([008.6](008-Assembly.md#0086-differential) steps 7, 13, 16 and 19).

## 007.7 End Arm Hub
L3 span (J3→J4), axis intersection, internal/external pulleys. The L3 tube length is
specific to this version.

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #410-001 | Axis Intersection Half | 3D print | 2 | Halves A and B, bolted face to face ([004.1](004.1-Joints.md#arm-body-and-end-arm) row 14); they hold the L2 tube's far end ([row 10](004.1-Joints.md#links-l2-and-l3)) |
| #410-002 | New Belt Pulley | 3D print | 1 | |
| #410-003 | End Arm Code Disk | 3D print | 1 | |
| #410-004 | 45 × 5.6 × 2.5 mm CF strake | Fabricate | 2 | Cut from [C-502](007.1-Parts-Catalog.md#c-502--carbon-fibre-strip-092--220) — .092″ × .220″ stock. Dry dowels in the halves' blind block slots |
| #410-006 | M3 × 95.5 mm all-thread | Fabricate | 4 | **Was 107.** The tie rods, from their nuts in the Cap to a thin nut at the code disk ([008.7](008-Assembly.md#0087-end-arm-hub) steps 15 and 17) |
| #410-007 | Bearing Shim | 3D print | 3 | A set of 0.2, 0.3 and 0.4 mm; one, or two stacked, takes up the 6808 stack's end play ([008.7](008-Assembly.md#0087-end-arm-hub) step 6) |
| #410-008 | L2 Elbow Collar | 3D print | 1 | Clamps the L2 tube at the halves ([004.1](004.1-Joints.md#links-l2-and-l3) row 10) |
| #420-001 | End Arm Hub (printed) | 3D print | 1 | Holds the L3 tube on its spigot ([004.1](004.1-Joints.md#links-l2-and-l3) row 18) |
| #420-002 | End Arm Hub Cap | 3D print | 1 | |
| #420-003 | 0.75" CF square tube | Fabricate | 1 | **Cut length 237.4 mm**, and not drilled. This span is L3 ([C-505](007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075)) |
| #420-005 | L3 Hub Collar | 3D print | 1 | **New.** Clamps the L3 tube by two M3 × 10 across its slit, its flange screwed to the hub's front face by two M2 × 16 ([004.1](004.1-Joints.md#links-l2-and-l3) row 18) |
| #421-001 | Internal Outer Pulley | 3D print | 1 | **40T GT2** — unchanged; the count [004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5) holds fixed |
| #421-002 | Internal Inner Pulley | 3D print | 1 | **40T GT2** — unchanged. Its Ø17 6703 seat is the constraint that floors this count |
| #421-003 | 115.17 × 8 × 6 mm stainless steel rod | Fabricate | 1 | Cut from [C-507](007.1-Parts-Catalog.md#c-507--stainless-steel-tube-8-mm-od--6-mm-id) |
| #421-004 | 70.15 × 4.4 × 1.5 mm CF strake | Fabricate | 3 | Cut from [C-503](007.1-Parts-Catalog.md#c-503--carbon-fibre-strip-057--177) — .057″ × .177″ stock. Dry, trapped between the Internal and External Inner Pulleys' blind slot ends |
| #421-005 | 6 mm GT2 belt, welded endless loop | Off the shelf | 2 | Stage 2, 40T → 80T ([C-301](007.1-Parts-Catalog.md#3-belts-and-pulleys)), the two alike. Was 90 cm at 40T → 40T. Length in [007.1 § Cut lengths](007.1-Parts-Catalog.md#cut-lengths) |
| #421-006 | Pulley Spacer | 3D print | 2 | |
| #430-001 | External Outer Pulley | 3D print | 1 | **108T GT2** per [004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5) |
| #430-002 | External Inner Pulley | 3D print | 1 | **108T GT2**, as `#430-001` |
| #430-004 | 6 mm GT2 belt, welded endless loop | Off the shelf | 2 | Stage 1, 16T → 108T ([C-302](007.1-Parts-Catalog.md#3-belts-and-pulleys)), the two of different lengths. Was 112 cm at 16T → 90T. Lengths in [007.1 § Cut lengths](007.1-Parts-Catalog.md#cut-lengths) |
| #620-002 | MR128 bearing | Off the shelf | 3 | **Was 2.** The Cap, `#421-002` and `#430-002` |
| #620-003 | 6703 bearing | Off the shelf | 3 | |
| #620-005 | 6808 bearing | Off the shelf | 2 | **Was 6807.** J3's pair, in the Axis Intersection Halves ([C-402](007.1-Parts-Catalog.md#4-bearings)) |
| #642-005 | M3 × 6 mm set screws (cup point) | Off the shelf | 3 | The Internal Outer Pulley's three, on the stainless tube |
| #642-006 | M3 × 4 mm set screws (cup point) | Off the shelf | 3 | The External Outer Pulley's three, on the stainless tube, turned through its windows ([C-618](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 10 mm bolts | Off the shelf | **4** | **Was 2.** Across the L2 Elbow Collar's slit and the L3 Hub Collar's ([C-609](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M2 × 16 mm socket head screws | Off the shelf | 2 | The L3 Hub Collar's flange to the hub ([C-602](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | 2 | In the hub's side-slot traps, for the L3 Hub Collar's flange screws ([C-604](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 40 mm socket head screws | Off the shelf | **6** | **Was 4.** The halves' four face bolts, and the Cap's two corner bolts into the hub ([004.1](004.1-Joints.md#links-l2-and-l3) row 18a; [C-631](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | **20** | **Was 18.** 4 face bolts, 2 L2 Elbow Collar, 6 set screws, 4 tie rods in the Cap, 2 L3 Hub Collar, and 2 in the hub's top plate for the Cap's corner bolts |
| — | M3 thin nuts | Off the shelf | 4 | The tie rods' nuts at the code disk ([C-624](007.1-Parts-Catalog.md#6-fasteners)) |
| #670-002 | M3 washers | Off the shelf | 4 | **Was 8.** One under each tie rod's thin nut |

`#420-004`, the L3 Pinch Pad, is **withdrawn** and its number is not reused: the L3 tube is clamped by the
L3 Hub Collar `#420-005` ([004.1](004.1-Joints.md#links-l2-and-l3) row 18), not pinched by a set screw. The
L3 clamp's two M3 × 30 through-bolts at the hub, their washers and their nuts are withdrawn with the
brackets they ran between, the hub's and the Cap's.

`#410-005`, two 48 × 5.6 × 2.5 mm CF strakes in the halves' post slots, is **withdrawn**: the face bolts
stand where the post slots were ([004.1](004.1-Joints.md#arm-body-and-end-arm) row 14). The second Diff
Keeper `#710-003`, once bonded to the Front Panel, is withdrawn
([008.6](008-Assembly.md#0086-differential) step 21).

`#430-003`, the Front Panel, is **withdrawn** and its number is not reused, with its two MR128s, its two
M3 × 8 mm bolts and their nuts: the stainless tube ends at the External Outer Pulley
([004.1](004.1-Joints.md#arm-body-and-end-arm) row 19).

## 007.8 External Gear
Builds the **3rd strain-wave drive (J3 elbow)** plus the external gear housing.

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #510-001 | External Gear (printed) | 3D print | 1 | |
| #510-002 | 9 mm GT2 belt, cut and laced into a loop | Fabricate | 2 | J3, 100T ↔ 100T ([C-303](007.1-Parts-Catalog.md#3-belts-and-pulleys)). Was 132 cm as a welded loop. Cut length and laced link in [007.1 § Cut lengths](007.1-Parts-Catalog.md#cut-lengths) |
| #511-001 | Ex Gear Motor End Cap | 3D print | 1 | |
| #511-002 | Ex Gear Stator Holder | 3D print | 1 | |
| #511-003 | 73 × 8.3 × 3.2 mm CF strake | Fabricate | 3 | Cut from [C-510](007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325) — .125″ × .325″ stock. **Was cut from C-501 and chamfered on all four long edges**; the narrower strip clears the 6810 bores and the Flex Spline Attach's notch fillets square |
| #610-001 | NEMA-17 stepper | Off the shelf | 1 | |
| #620-006 | 6810 bearing | Off the shelf | 2 | |
| #630-001/2/3 | **Flex Spline / Wave Generator / Stator Gear** | Special order | 1 each | Part of the strain-wave component set — [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) |
| #630-004 | Wave Gen Coupler | 3D print | 1 | |
| #630-005 | Flex Spline Attach | 3D print | 1 | |
| #630-006 | Flex Spline Cap | 3D print | 1 | |
| #641-002 | M2 × 16 mm bolts | Off the shelf | 6 | Flex spline hub, through the Attach and the Cap |
| #641-003 | M2 × 20 mm bolts | Off the shelf | 4 | |
| — | M3 × 10 mm bolts | Off the shelf | 4 | Up through the Mount's floor into the End Cap's nuts ([008.8](008-Assembly.md#0088-external-gear) steps 1 and 8) |
| #642-003 | M3 × 12 mm socket head screws | Off the shelf | 10 | 4 Attach, 6 circular spline |
| — | M2 × 4 mm set screw (grub, cup point) | Off the shelf | 1 | Wave Gen Coupler, on the shaft's flat ([C-627](007.1-Parts-Catalog.md#6-fasteners)). **Was M3 × 4**, as in [7.3](#0073-harmonic-drive-motors) |
| — | M2 × 4 mm set screw (grub, flat point) | Off the shelf | 3 | The strakes' pinch in the End Cap's bridges ([C-623](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | 14 | **Was 10.** 10, one in each End Cap bridge, and 1 Wave Gen Coupler |
| #660-002 | M3 nuts | Off the shelf | 12 | **Was 13.** 4 End Cap, 2 all-thread, 6 circular spline |
| #670-001 | M2 washers | Off the shelf | 4 | |

Consumables: for the two J3 belts' laced links, thin Kevlar thread to bind their eyes, thick Kevlar cord to
lace them, and cyanoacrylate for their knots
([C-812, C-813 and C-802](007.1-Parts-Catalog.md#8-consumables-and-tooling)).

The four `#670-003` #6 washers are **withdrawn**: they went under the M3 × 12 screws that replaced the End
Cap's temporary bolts, a step that no longer exists.

## 007.9 External Gear Mount + Differential Motors
Mounts the two plain **J4/J5 (angle + rotate) steppers** that drive the differential.

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #520-001 | Ex Gear Mount (printed) | 3D print | 1 | Holds the spacer's far end ([004.1](004.1-Joints.md#links-l2-and-l3) row 12) |
| #520-002 | Ex Gear Mount Top | 3D print | 1 | |
| #520-003 | Nut Holder A | 3D print | 1 | |
| #520-004 | Nut Holder B | 3D print | 1 | |
| #520-005 | M3 × 46 mm all-thread | Fabricate | 2 | |
| #520-006 | 1" × 68 mm CF square tube | Fabricate | 1 | The spacer; its joints are [004.1](004.1-Joints.md#links-l2-and-l3) rows 11 and 12 |
| #520-007 | Ex Gear Tube Collar | 3D print | 0 | **Withdrawn.** The Mount's collar is a second Spacer Tube Collar `#200-008`, counted in [007.5](#0075-arm-body) ([004.1](004.1-Joints.md#links-l2-and-l3) row 12) |
| #620-006 | 6810 bearing | Off the shelf | 1 | The Ex Gear Mount Top's seat ([008.8](008-Assembly.md#0088-external-gear) step 13) |
| #642-003 | M3 × 12 mm socket head screws | Off the shelf | 4 | |
| #641-003 | M2 × 20 mm bolts | Off the shelf | 3 | The Mount's Spacer Tube Collar's flange screws, into the column ([C-603](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | 3 | In the column's flange-screw traps |
| — | M3 × 10 mm bolts | Off the shelf | **1** | **Was 2.** Across the Mount's Spacer Tube Collar's slit ([C-609](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 16 mm hex head screws, fully threaded | Off the shelf | 2 | The jacks, in the Mount's collar's lugs ([C-636](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | 9 | **Was 4.** 4, and for the Mount's Spacer Tube Collar 1 clamp nut, 2 jack nuts and 2 jam nuts |
| #670-003 | #6 washers | Off the shelf | 2 | |
| #610-001 | NEMA-17 stepper (angle + rotate) | Off the shelf | 2 | Plain steppers, no strain-wave drive |
| #642-004 | M3 × 8 mm bolts | Off the shelf | 8 | |
| #670-002 | M3 washers | Off the shelf | 8 | |
| #6A0-001 | 16T × 5 mm GT2 pulley (motor) | Off the shelf | 2 | Motor pulley, retained. It drives the 108T External pulleys at 6.75:1 ([004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5)) |

## 007.10 Wire Harness
Electronics and connectorization ([005](005-Electronics-and-Control.md)). Reuses the
previous version's Motor Control PCB ([DC-7](009-Design-Completion.md#motor-control-pcb)).

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #800-001/002 | Wire Entry Left / Right | 3D print | 1 each | No step in [008](008-Assembly.md) places these; whether they carry the power inlet is open ([DC-14](009-Design-Completion.md#power-inlet-mounting)) |
| #800-003/004 | Main Pivot Plug A / B | 3D print | 1 each | |
| #800-005 | Fan Bracket | 3D print | 1 | |
| #800-006 | PCB Bracket | 3D print | 2 | |
| #800-007 | PCB Spacer | 3D print | 4 | |
| #800-008 | End Effector Wire Set | Off the shelf | 1 m each | Black, Red, Blue, White, Green, Yellow, 28 AWG. Conductor assignments per [005](005-Electronics-and-Control.md#tool-interface-wiring) |
| #642-002 | M3 × 20 mm bolts | Off the shelf | 4 | |
| — | M3 × 5 mm set screws (grub, flat point) | Off the shelf | 2 | One per PCB Bracket, pinching the L2 tube ([C-629](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | 2 | In the PCB Brackets' arms, for the set screws |
| #651-001 | **Motor Control Board** | Fabricate | 1 | Board of record and its gerbers per [005 § Boards](005-Electronics-and-Control.md#boards) ([DC-7](009-Design-Completion.md#motor-control-pcb)) |
| #651-002 | **FPGA Board (MicroZed)** | Off the shelf | 1 | Confirm module P/N via wiki `MicroZed` |
| #651-003 | Optical Board | Fabricate | 5 | One per joint encoder; fabrication per [C-703](007.1-Parts-Catalog.md#7-electronics-and-wiring) |
| #652-001 | Fan | Off the shelf | 1 | |
| #643-001 | Fan screws, Ø5 × 10 mm self-tapping | Off the shelf | 4 | Through the Fan Bracket's corner pads into the fan's holes |
| — | M3 × 10 mm bolts | Off the shelf | 2 | Fan Bracket to the Motor Control Board: up through the board's holes into the bracket's boss pilots, which they tap ([C-609](007.1-Parts-Catalog.md#6-fasteners)) |
| #652-002 | LED | Off the shelf | 10 | Digikey LTE-4206 |
| #652-003 | Phototransistor | Off the shelf | 10 | Digikey LTR-4206E |
| #652-004 | 2-pin connector | Off the shelf | 1 | |
| #652-005 | 6-pin connector | Off the shelf | 10 | |
| #652-006 | EEIO connector | Off the shelf | 1 | |
| #652-007 | Square pins | Off the shelf | 6 | |
| #810-001/002 | 6-pin strain relief top / bottom | 3D print | as needed | |
| #821–824 | Photointerrupter shrouds (base/pivot/end/angle); #825 withdrawn, J5's reader is in #730-004 | 3D print | per joint | |
| #830-001/002 | Solder jigs (6-pin holder, LED rig) | 3D print | 2 / 1 | |
| #840-001 | Power inlet wires | Off the shelf | 244 cm | Red + black, **18 AWG** — gauge per [C-714](007.1-Parts-Catalog.md#7-electronics-and-wiring) |
| #840-002 | **Power inlet connector** | Off the shelf | 1 | KYCON `KPJX-PM-4S` snap-and-lock 4-pin panel receptacle ([C-715](007.1-Parts-Catalog.md#7-electronics-and-wiring)); mates the supply plug specified in [005 § Power](005-Electronics-and-Control.md#power) |
| #650-001 | **Power Supply** | Off the shelf | 1 | **36 V DC, ≥ 4 A** desktop brick, MEAN WELL `GST160A36-R7B` ([C-103](007.1-Parts-Catalog.md#c-103--power-supply-36-v-dc)). Rating and substitution limits per [005 § Power](005-Electronics-and-Control.md#power) |
| — | Mains line cord | Off the shelf | 1 | IEC C13 to local mains plug — the supply has a C14 inlet and ships without one ([C-718](007.1-Parts-Catalog.md#7-electronics-and-wiring)) |

The seven `#680-001` #19 finishing nails that pinned the photointerrupter shrouds are **withdrawn**: every
reader is held by screws, `#821`'s and `#822` B's counted in [007.4](#0074-main-pivot) and
[007.5](#0075-arm-body), `#824`'s in [007.6](#0076-differential).

## 007.11 Tool Interface / Gripper
2-axis roll + grip; cross-version compatible.

| PBS # | Part | Type | Qty | Notes |
|---|---|---|---|---|
| #900-001 | Tool Interface Body | 3D print | 1 | |
| #900-002 | 3-pin connector | Off the shelf | 1 | Made from a cut 6-pin connector |
| #610-002 | Dynamixel XL-320 servo | Off the shelf | 2 | Roll + span axes |
| #641-002 | M2 × 16 mm bolts | Off the shelf | 4 | |
| — | M3 × 10 mm bolts | Off the shelf | 3 | |
| #660-001 | M2 nuts | Off the shelf | 4 | |
| #660-002 | M3 nuts | Off the shelf | 3 | |
| #911-001 | Roll Body | 3D print | 1 | |
| #911-002 | Roll Driver | 3D print | 1 | |
| #620-003 | 6703 bearing | Off the shelf | 2 | |
| #641-001 | M2 × 12 mm bolts | Off the shelf | 2 | |
| #641-003 | M2 × 20 mm bolts | Off the shelf | 2 | Roll Body to the roll XL-320's tab (008.11 step 22) |
| — | M2 × 20 mm countersunk bolts | Off the shelf | 4 | The roll bolts ([C-622](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nuts | Off the shelf | 6 | |
| #670-001 | M2 washers | Off the shelf | 2 | |
| #912-001 | Span Mount | 3D print | 1 | |
| #912-002 | Span Driver | 3D print | 1 | |
| #912-003 | 28 × 5.6 × 2.5 mm CF strake | Fabricate | 1 | Cut from [C-502](007.1-Parts-Catalog.md#c-502--carbon-fibre-strip-092--220) — .092″ × .220″ stock |
| #912-004 | Strake Pad | 3D print | 1 | The strake's pinch, under the span XL-320 |
| — | M2 × 4 mm set screw (grub, flat point) | Off the shelf | 1 | Drives the Strake Pad ([C-623](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-001 | M2 nut | Off the shelf | 1 | The set screw's thread |
| #920-001 | Static Finger | 3D print | 1 | Parallel gripper ([DC-20](009-Design-Completion.md#gripper-design)) |
| #920-002 | Dynamic Finger | 3D print | 1 | Rack finger, in the Static Finger's T-slot |
| #920-005 | Pinion Gear | 3D print | 1 | |
| #920-006 | Pinion Bearing EXT | 3D print | 1 | |
| #920-004 | MR128 bearing | Off the shelf | 2 | On the Pinion Bearing EXT, in the Static Finger |
| — | M3 × 16 mm bolts | Off the shelf | 1 | Pinion Bearing EXT to Pinion Gear |
| — | M3 thin nut | Off the shelf | 1 | In the Pinion Gear ([C-624](007.1-Parts-Catalog.md#6-fasteners)) |
| — | Silicone grip tubing, 15 mm ID | Off the shelf | 2 × 30 mm | One per finger ([C-809](007.1-Parts-Catalog.md#8-consumables-and-tooling)) |

Optional alternate (baseline build qty 0): the **claw gripper**, in place of the parallel gripper's
parts from #920-001 down and its Span Driver, on the same tool interface, built with two fingers or with four
([DC-20](009-Design-Completion.md#gripper-design); built per
[008.11 § Claw gripper](008-Assembly.md#claw-gripper-alternate)):

| PBS # | Part | Type | 2-finger | 4-finger | Notes |
|---|---|---|---|---|---|
| #930-001 | Claw Finger | 3D print | 1 | 2 | The drive pivot's; with four, also the follower pivot's front finger |
| #930-002 | Claw Gear | 3D print | 1 | 1 | On the drive axle, in both builds |
| #930-003 | Claw Body | 3D print | 1 | 0 | |
| #930-004 | Claw Pinion | 3D print | 1 | 0 | On the span XL-320's spline, in the Span Driver's place |
| #930-005 | Claw Cap | 3D print | 1 | 1 | One model for both builds |
| #930-006 | Claw Axle | 3D print | 2 | 0 | One model for both pivots |
| #930-007 | Claw Follower Finger | 3D print | 1 | 2 | The follower pivot's; with four, also the drive pivot's front finger |
| #930-008 | Claw Finger Wall | 3D print | 1 | 0 | Closes the Claw Body's wall round the blades |
| #930-009 | Claw Body, 4-finger | 3D print | 0 | 1 | |
| #930-010 | Claw Finger Wall, 4-finger | 3D print | 0 | 1 | |
| #930-011 | Claw Axle, 4-finger | 3D print | 0 | 2 | One model for both pivots |
| #930-012 | Claw Pinion, 4-finger | 3D print | 0 | 1 | On the span XL-320's spline, in the Span Driver's place |
| #920-004 | MR128 bearing | Off the shelf | 5 | 5 | Two per axle, one for the pinion |
| — | M2.6 × 10 mm bolt | Off the shelf | 1 | 1 | Pinion to the spline, the Span Driver's (008.11 step 37) |
| — | M3 × 60 mm bolts | Off the shelf | 0 | 2 | Claw Cap to the body, upper pair ([C-626](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 30 mm bolts | Off the shelf | 2 | 2 | Claw Cap to the body: the 2-finger's upper pair, the 4-finger's lower ([C-625](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 16 mm bolts | Off the shelf | 2 | 0 | Claw Cap to the body, the 2-finger's lower pair ([C-620](007.1-Parts-Catalog.md#6-fasteners)) |
| #660-002 | M3 nuts | Off the shelf | 7 | 9 | Four for the cap bolts, one per set screw ([C-612](007.1-Parts-Catalog.md#6-fasteners)) |
| — | M3 × 16 mm set screws (grub, cup point) | Off the shelf | 3 | 5 | One per finger, one for the Claw Gear ([C-621](007.1-Parts-Catalog.md#6-fasteners)) |
| — | Silicone grip tubing, 7 mm ID | Off the shelf | 2 × 64 mm | 4 × 64 mm | One per finger ([C-810](007.1-Parts-Catalog.md#8-consumables-and-tooling)) |

Other optional alternates (baseline build qty 0): 3-Prong fingers, A6 Torque Link, skin/board
brackets, gripper wire cover.

Consumables: a small zip tie (008.11 step 34).

---

## Aggregate hardware quantities (whole robot)

Totals reflect the current design, including the Base Mounting Plate's robot-side hardware. No slack
included — order in excess.

These totals were **re-derived from the subassembly tables above** when
[007.1](007.1-Parts-Catalog.md) was generated; eight lines were corrected in the process, and the causes
are recorded in [007.1 § Corrections to 007](007.1-Parts-Catalog.md#corrections-to-007). The two most
common failure modes were forgetting that
[007.3 is quoted *per motor* and built twice](#0073-harmonic-drive-motors), and aggregating by `PBS #`
where one PBS number covers two different fastener sizes. Aggregate by **size**, not by PBS number.

| Part | Total | Catalog |
|---|---|---|
| M2 nuts | 88 | [C-604](007.1-Parts-Catalog.md#6-fasteners) |
| M3 nuts | 103 | [C-612](007.1-Parts-Catalog.md#6-fasteners) |
| M3 thin nuts | 9 | [C-624](007.1-Parts-Catalog.md#6-fasteners) |
| M2 washers | 14 | [C-605](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 8 mm bolts | 1 | [C-634](007.1-Parts-Catalog.md#6-fasteners) |
| M3 washers | 12 | [C-613](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 12 mm bolts | 6 | [C-601](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 14 mm bolts | 2 | [C-643](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 16 mm bolts | 26 | [C-602](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 20 mm bolts | 23 | [C-603](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 30 mm bolts | 2 | [C-644](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 20 mm countersunk bolts | 4 | [C-622](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 25 mm countersunk screws | 4 | [C-642](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 4 mm socket-head screws | 6 | [C-641](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 4 mm set screws, flat point | 7 | [C-623](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 4 mm set screws, cup point | 6 | [C-627](007.1-Parts-Catalog.md#6-fasteners) |
| M2 × 10 mm set screws, cone point | 3 | [C-633](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 4 mm set screws, cup point | 11 | [C-618](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 4 mm set screws, dog point | 7 | [C-638](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 5 mm set screws, flat point | 2 | [C-629](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 5 mm set screws, cone point | 4 | [C-637](007.1-Parts-Catalog.md#6-fasteners) |
| Fan screws, Ø5 × 10 mm self-tapping | 4 | [C-619](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 6 mm set screws | 10 | [C-606](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 8 mm bolts | 13 | [C-607](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 10 mm bolts | 19 | [C-609](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 12 mm socket head screws | 34 | [C-610](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 16 mm bolts | 9 | [C-620](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 16 mm hex head screws, fully threaded | 2 | [C-636](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 20 mm bolts | 5 | [C-611](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 30 mm bolts | 0 | [C-625](007.1-Parts-Catalog.md#6-fasteners) |
| M3 × 40 mm bolts | 6 | [C-631](007.1-Parts-Catalog.md#6-fasteners) |
| M6 × 18 mm bolts | 8 | [C-616](007.1-Parts-Catalog.md#6-fasteners) |
| M6 bolt + 2 washers + nut sets | 4 | [C-615](007.1-Parts-Catalog.md#6-fasteners) |
| #6 washers | 13 | [C-614](007.1-Parts-Catalog.md#6-fasteners) |
| 6703 bearing (17 × 23 × 4) | 11 | [C-404](007.1-Parts-Catalog.md#4-bearings) |
| 6705 bearing (25 × 32 × 4) | 1 | [C-403](007.1-Parts-Catalog.md#4-bearings) |
| 6808 bearing (40 × 52 × 7) | 2 | [C-402](007.1-Parts-Catalog.md#4-bearings) |
| 6810 bearing (50 × 65 × 7) | 7 | [C-401](007.1-Parts-Catalog.md#4-bearings) |
| MR85 bearing (5 × 8 × 2.5) | 2 | [C-406](007.1-Parts-Catalog.md#4-bearings) |
| MR128 bearing (8 × 12 × 3.5) | 15 | [C-405](007.1-Parts-Catalog.md#4-bearings) |
| AXK0819 thrust bearing + AS0819 races | 1 + 2 | [C-407/408](007.1-Parts-Catalog.md#4-bearings) |
| NEMA-17 stepper (0.9°/step) | 5 | [C-101](007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step) |
| Strain-wave component sets (flex spline / wave generator / stator gear) | 3 each | [C-201](007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) |
| Power supply, 36 V / ≥ 4 A DC brick | 1 | [C-103](007.1-Parts-Catalog.md#c-103--power-supply-36-v-dc) |
| Power inlet connector, 4-pin snap-and-lock | 1 | [C-715](007.1-Parts-Catalog.md#7-electronics-and-wiring) |
| Dynamixel XL-320 servo | 2 | [C-102](007.1-Parts-Catalog.md#c-102--dynamixel-xl-320-smart-servo) |
| Optical Board | 5 | [C-703](007.1-Parts-Catalog.md#7-electronics-and-wiring) |
| 6-pin connector | 10 | [C-708](007.1-Parts-Catalog.md#7-electronics-and-wiring) |
| 3D printed parts | 125 pieces / 83 distinct | [007.2](007.2-Printed-Parts.md#totals) |

## Sourcing notes

Full product specifications and supplier links for every item are in
[007.1-Parts-Catalog.md](007.1-Parts-Catalog.md). The notes below are the ones that change *what you order*,
not merely where from.

- **CF strakes/tubes** — the legacy `pID=###` DragonPlate references in earlier revisions are dead links.
  The four strip cross-sections are now resolved to current stock:
  **.125″ × .500″** ([C-501](007.1-Parts-Catalog.md#c-501--carbon-fibre-strip-125--500)),
  **.125″ × .325″** ([C-510](007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325)),
  **.092″ × .220″** ([C-502](007.1-Parts-Catalog.md#c-502--carbon-fibre-strip-092--220)), and
  **.057″ × .177″** ([C-503](007.1-Parts-Catalog.md#c-503--carbon-fibre-strip-057--177)).
  **The metric dimensions in the tables above are nominal descriptions of imperial pultrusions** — actual
  stock differs by up to 0.16 mm. Order by cross-section, not by the metric label. Cut the L2/L3 tubes to
  the lengths in [007.1 §5](007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock).
- **Bearings** — standard metric trade sizes (68xx/67xx/MRxxx); source by ID/OD/width from any supplier.
  Note that `#710-006` is an **8 mm bore** AXK0819, not the 1/4″ implied by its description in
  [007.6](#0076-differential) — see [C-407](007.1-Parts-Catalog.md#4-bearings).
- **NEMA-17 steppers** — "NEMA 17" is a frame size only. The **0.9°/step** angle is non-negotiable
  (`AxisCal` assumes 400 steps/rev) and a Ø5 mm shaft with a flat is required. Full requirements in
  [C-101](007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step).
- **Strain-wave sets** — the long-lead, high-risk item; start vendor contact before anything else on this
  list ([DC-1](009-Design-Completion.md#strain-wave-component-set)).
- **Motor Control / Opto PCBs** — fabricate from gerbers: the Motor Control PCB's are in
  `Hardware/Motor PCB/` (`09051-00135-A`); the opto board's are not in this repo, and
  [C-703](007.1-Parts-Catalog.md#7-electronics-and-wiring) says where they are and how to order it.
- **MicroZed** — the module is Avnet **`AES-Z7MB-7Z020-SOM-G`**: the Zynq **7020** commercial version,
  **not** the 7010 ([C-701](007.1-Parts-Catalog.md#7-electronics-and-wiring)). Powering a MicroZed with no
  SD card fitted destroys it.
- **Power supply** — MEAN WELL `GST160A36-R7B`, a 36 V / 4.44 A desktop brick; see
  [005 § Power](005-Electronics-and-Control.md#power) for what may and may not be substituted. It mates the
  robot through a 4-pin snap-and-lock inlet and needs an IEC C13 line cord it does not ship with.
- **Base Mounting Plate** — `#110-004`, machined to
  [004 § Base mounting plate](004-Mechanical-Architecture.md#base-mounting-plate); the drawing comes off
  [`110-004_BaseMountingPlate.scad`](../Hardware/Models/100-Base/110-004_BaseMountingPlate.scad).
- **Wrist driven pulleys** — printed, not purchased ([007.2](007.2-Printed-Parts.md#end-arm-hub-and-pulleys--0077)).
  Tooth counts are specified in [004 § Wrist](004-Mechanical-Architecture.md#wrist-and-differential-j4j5) and built by
  `config="revised"`.
- **3D printed parts** — model files are not held in this repository. Sources, print quantities, and the
  material of record are in [007.2](007.2-Printed-Parts.md#model-file-sources).
