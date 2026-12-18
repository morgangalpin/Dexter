# Dexter — Change History

The design history of the Dexter specification, one section per revision, newest first. Each section
records what changed in that revision and why, so the file read top to bottom is the history of the design
and read bottom to top is how the current machine came to be.

- **What a version and a revision are**, how each is branched and tagged, and the procedure for authoring
  the next one: [specs/010-Versioning.md](specs/010-Versioning.md).
- **What is planned but not yet opened as a revision**: [specs/011-Roadmap.md](specs/011-Roadmap.md).
- **What is still open on the current revision**: [specs/009-Design-Completion.md](specs/009-Design-Completion.md).

Each change is a `CR-<version><revision-letter><n>` entry in the format defined in
[010 §5](specs/010-Versioning.md#5-change-record-format). Change IDs are permanent: once published they are
not renumbered or reused, so a superseded change is amended by a later entry rather than edited away.
Statuses carry the meaning defined in [specs/README.md](specs/README.md#design-status) and are recorded as
of the revision's release.

---

## Version 3, revision A — baseline

**Status:** current design of record · **Tag:** `version-3-rev-a`, to be applied when this revision is
released ([010 §3](specs/010-Versioning.md#3-branch-model))

Revision A is the first issue of version 3's design of record and has no predecessor *revision* to delta
against — it establishes the baseline that later revisions delta against. It does have a predecessor
*version*: the changes below are the deliberate departures from version 2, recorded here because they are
the design decisions that define this revision and the reason version 2 is the inherited baseline for
anything version 3 does not independently specify
([010 §1](specs/010-Versioning.md#1-version-lineage)).

### CR-3A1: Belt-reduced wrist (J4/J5)

- **Affects:** [004 §Wrist](specs/004-Mechanical-Architecture.md), [006 §Drive constants](specs/006-Firmware-and-Calibration.md#drive-constants-axiscal)
- **Was:** Version 2 obtained wrist resolution by oscillating the motor across microsteps in firmware
  (`Interpolation` 16× on J4/J5), over a 5.625:1 (16T→90T) belt.
- **Now:** The wrist is resolved through a physical pulley reduction netting **13.5:1**, with
  `Interpolation` = 1 on all joints.
- **Driver:** Wrist resolution and repeatability without firmware microstep oscillation.
- **Status:** `[Specified]` for the net 13.5:1 ratio and the firmware constants;
  `[Provisional]` for the tooth-count realization, which remains open in
  [009](specs/009-Design-Completion.md).
- **Re-derive:** 006 (drive constants), 007 (pulley part numbers), 008 (wrist assembly).
- **Note:** Version 2's driven pulley set is not compatible with the new `AxisCal`; see
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework) before reusing wrist pulleys.

### CR-3A2: Bolted base and doubled base clamp

- **Affects:** [004 §Base (J1)](specs/004-Mechanical-Architecture.md#base-j1)
- **Was:** Version 2 stood free on a 6-leg strake base with a single base clamp at the base-to-pivot joint.
- **Now:** The robot mounts to a rigid surface via a bolted metal base plate, and the base-to-pivot joint
  uses a doubled (stacked) base clamp.
- **Driver:** React the arm's full dynamic load through the mounting surface (REQ-ENV-5); stiffen the
  base-to-pivot joint.
- **Status:** `[Provisional]` — base plate design of record established, CAD hole transfer and the double
  clamp detail open in [009](specs/009-Design-Completion.md#base-plate).
- **Re-derive:** 007 (base plate, fasteners), 008 (base assembly and mounting).

### CR-3A3: Factory-recorded calibration

- **Affects:** [006 §Calibration model](specs/006-Firmware-and-Calibration.md#calibration-model)
- **Was:** Version 2 units were calibrated in the field.
- **Now:** Optical-encoder centers and index mapping are calibrated once and recorded onto the
  specific robot; a fielded unit is not re-calibrated. From-scratch builds run the full factory procedure
  once before first use.
- **Driver:** Remove field calibration as a routine operation and make each unit's kinematics traceable to
  a recorded factory measurement.
- **Status:** `[Specified]`.
- **Re-derive:** 008 (bring-up steps reference the recorded calibration rather than a field procedure).

### CR-3A4: Revised link geometry

- **Affects:** [003 §Link lengths](specs/003-Kinematics.md#link-lengths), [004](specs/004-Mechanical-Architecture.md), [007](specs/007-Bill-of-Materials.md)
- **Was:** Link lengths L1–L5 = 228.60 / 320.68 / 330.20 / 50.80 / 82.55 mm. *(This entry originally
  attributed them to version 2; they are **version 1**'s — see
  [CR-3A10](#cr-3a10-l2l3-cut-lengths-corrected-the-comparison-link-set-identified-as-version-1).)*
- **Now:** Link lengths L1–L5 = 235.20 / 339.09 / 307.50 / 59.50 / 82.44 mm (deltas +6.60, +18.42,
  −22.70, +8.70, −0.11 mm). L5 is unchanged within tolerance, consistent with the cross-version tool
  interface.
- **Driver:** Revised arm geometry.
- **Status:** `[Specified]` for the link lengths themselves (source: `Firmware/Defaults.make_ins`). The
  tube cut lengths this entry derived from the deltas above are superseded by
  [CR-3A10](#cr-3a10-l2l3-cut-lengths-corrected-the-comparison-link-set-identified-as-version-1).
- **Re-derive:** 007 (tube cut lengths), 008 (link assembly).

### CR-3A5: Specification restructured as the design of record

- **Affects:** the whole spec set, [specs/README.md](specs/README.md)
- **Was:** Build information was distributed across upstream wiki pages, spreadsheets, video build notes,
  and firmware files, describing what had been observed of the machine.
- **Now:** `specs/` is the authoritative design of record: requirements → kinematics → mechanics →
  electronics/control (002–005), with firmware configuration, bill of materials, and assembly (006–008) as
  derived artifacts. Every item carries a `[Specified]` / `[Provisional]` / `[TBD]` status and a source of
  record, and the decisions still owed on this revision are collected in
  [009](specs/009-Design-Completion.md).
- **Driver:** Make the design buildable from one traceable source, and make the open decisions explicit
  rather than implicit in what the sources did not cover.
- **Status:** `[Specified]`.
- **Re-derive:** n/a — this change defines the derivation order rather than following from it.

### CR-3A6: Parts catalog and printed-parts list added; BOM made orderable

- **Affects:** [007](specs/007-Bill-of-Materials.md), new [007.1](specs/007.1-Parts-Catalog.md) and
  [007.2](specs/007.2-Printed-Parts.md), [009](specs/009-Design-Completion.md),
  [specs/README.md](specs/README.md)
- **Was:** [007](specs/007-Bill-of-Materials.md) listed parts by subassembly with generic descriptions
  ("NEMA-17 stepper", "6810 bearing") and no supplier links. Carbon fiber referenced dead DragonPlate
  `pID=###` identifiers that could not be resolved to any current product. Parts recurring across
  subassemblies had to be summed by hand, and the aggregate table's totals disagreed with the sum of its own
  rows in eight places.
- **Now:** Two derived documents make the design orderable.
  [007.1](specs/007.1-Parts-Catalog.md) is the de-duplicated purchase list for one robot — every bought or
  fabricated item once, with the full specification needed to order correctly and at least one supplier link
  (Canadian first, then US, then elsewhere). [007.2](specs/007.2-Printed-Parts.md) is the de-duplicated
  print list — 109 pieces across 70 distinct parts — with model-file sources. Both carry a regeneration
  procedure. The three carbon fiber cross-sections are resolved to current DragonPlate stock
  (**.125″ × .500″**, **.092″ × .220″**, **.057″ × .177″**), and the metric dimensions in
  [007](specs/007-Bill-of-Materials.md) are recorded as nominal descriptions of imperial pultrusions rather
  than independent specifications. The MicroZed is pinned to `AES-Z7MB-7Z020-SOM-G`, and the AXK0819 thrust
  bearing's conflicting "1/4″" descriptor is corrected to its true 8 mm bore.
- **Driver:** A bill of materials that cannot be ordered from is not a buildable design. Generic part
  descriptions admit wrong parts — "NEMA 17" alone matches over a hundred motors, most of them 1.8°, which
  would silently halve every joint's resolution.
- **Status:** `[Specified]` for the catalog structure and the resolved carbon fiber, MicroZed, and bearing
  identities; `[Provisional]` for five part identities that could not be pinned from the design record,
  collected as [DC-11](specs/009-Design-Completion.md#procurement-data).
- **Re-derive:** 007.1 and 007.2 whenever 007 changes; both documents state the procedure.
- **Note:** Eight aggregate quantities in [007](specs/007-Bill-of-Materials.md) were corrected against the
  sum of its own subassembly rows — most caused by
  [007.3](specs/007-Bill-of-Materials.md#0073-harmonic-drive-motors) being quoted per motor and built twice.
  Anyone who ordered against the previous aggregate table should re-check
  [Corrections to 007](specs/007.1-Parts-Catalog.md#corrections-to-007).

### CR-3A7: Differential detail design authored as parametric OpenSCAD

- **Affects:** [004 §Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [007.2 §Differential](specs/007.2-Printed-Parts.md#differential--0076),
  [008.6](specs/008-Assembly.md#0086-differential),
  [009 DC-2/DC-5/DC-6/DC-9/DC-11](specs/009-Design-Completion.md),
  new source in [`Hardware/Models/700-Differential/`](Hardware/Models/700-Differential/)
- **Was:** The differential's internal geometry existed only as the previous version's nine mesh STLs — one
  of them ~1000× oversize, all of them CAD *assembly* exports — with no editable source. DC-2 was the
  largest open item in [009](specs/009-Design-Completion.md); 004 carried the differential detail as
  `[Provisional]`, to be authored rather than recovered; L4 was a 59.50 mm firmware figure the wrist had yet
  to realize; and J4 was credited with a 115-slot code disk.
- **Now:** Every differential part has parametric OpenSCAD source beside its mesh (BOSL2). One `.scad` per
  part, shared dimensions in `diff_params.scad`, the bevel crown in `diff_bevel.scad`, the bought items in
  `diff_hardware.scad`, and `diff_assembly.scad` standing all nine parts and their hardware up as a machine.
  Two parameter sets: `config="previous"` reproduces the built differential; `config="revised"` meets
  [004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface) — Diff Body A
  trimmed 80.98 → 77.8 mm for the HDI-940 cover envelope, and the Split Gear's two halves drilled on one
  brad axis. `render-all.rs` renders and checks every part in both configurations; `render-meshes.rs` caches
  the nine as binary STL for the assembly to import, ~54× faster to load than ASCII and carrying more digits
  than the ASCII writer emits. The oversize `710-002` STL is corrected in place (exact 1/1000,
  mate-verified — DC-11(f) closed).
  - **All nine parts are recreations of their references, measured rather than inferred.** Each body is a
    revolve of its **measured meridional profile** (`scadmesh profile`) rather than a stack of inferred
    diameters and face heights, each renders as one closed solid, and each is held to its reference by the
    harness — the two housings included, where an authored functional redesign verified by interface checks
    alone was the earlier plan and is withdrawn. Diff Body A meets the **±0.15 mm** surface gate at
    **0.016 mm** Hausdorff with no sample out of tolerance; Diff Body B is rebuilt from measurement to
    **0.377 mm** candidate→reference and **0.332 mm** reference→candidate, p95 0.136 mm inside tolerance
    both ways, and is not yet gated — what holds it is the chimney base's four unfilleted junctions, which
    are now the worst point in both directions. The
    per-part measurements, the verification contract, and its three exception classes are in
    [DC-2](specs/009-Design-Completion.md#differential-detail-design); the recovered dimensions for each
    part are in the part's own `.scad` header and profile comments, which *are* the dimension tables.
  - **The three bevels are one gear, authored once.** Sections of Split Gear Top and Diff Gear Axle taken
    15.4484 mm apart agree to **0.0001 mm over 4088 points**, already clocked alike, and Split Gear Bottom
    supplies exactly the material inside the 45° parting cone that the Top lacks. The crown is therefore
    defined once in `diff_bevel.scad` — four measured cones and a cubic-Bézier flank, stated about the
    gear's own apex — and each part intersects it with its own envelope, contributing only where that apex
    sits on its axis. Straight bevel teeth are **ruled through the apex**, so one section drawn with
    `linear_extrude(scale=)` is the exact surface and no loft is needed. Diff Gear Shaft's reference carries
    the **previous revision of that gear** (the v1 STEP states one `CONICAL_SURFACE`, slope 1.1834163, in
    all four of its bevels; the shared gear's face cone is 1.14792, in none of them). It is cut to the
    shared crown for a matched set of four, at the cost of the one decided tooth-form exception in DC-2.
  - **The assembly places each part by a feature it already carries**, never by an offset typed a second
    time, so meshing follows from placement: three 20T crowns at 90° mesh when their pitch apexes coincide.
    Checked rather than asserted — the CGAL intersection of the Split Gear against each side bevel is
    **empty**, as it is for whole 20T crowns substituted for both, and the Split Gear's own halves enclose
    **0.000 mm³** between them, meeting face to face on the Ø23 seat floor and the parting cone.
  - **The verification contract is surface-based.** `scadmesh compare` — every reference diameter and face
    position reappearing in the candidate — is a set of one-dimensional histograms, and a solid can satisfy
    all of them and still be the wrong body: it reported 0.006–0.131 mm agreement on parts deviating by up
    to 3.8 mm, and it reported nothing at all on a housing rendering **2.43× the reference's material in an
    identical bounding box**. Parts are gated on two-sided `scadmesh dist`, on `scadmesh segment` for one
    closed solid, and on previewing as well as rendering; `compare` is retained only to name which dimension
    moved once `dist` has failed a part, with each comparison's tolerance set from its own reference's noise
    floor. **A part with no shape contract is not a part that needs less verification; it is a part whose
    verification silently does nothing.**
- **Driver:** DC-2's definition of done — an authored design with source geometry committed, replacing
  mesh-only geometry that could not be edited or checked. An incorrect flex/pivot geometry risks binding the
  joint that also carries the tool wiring through its bore.
- **Status:** `[Specified]` for the authored design and its geometric verification; the physical-build
  checks (binding, wiring survival, code-disk reads) are
  [DC-9](specs/009-Design-Completion.md#performance-characterization)'s first-build checklist.
- **Re-derive:** run `Hardware/Models/700-Differential/render-all.rs` after any `.scad` change and
  `render-meshes.rs` before opening the assembly; regenerate `PART-INDEX.md`/`MANIFEST.csv` after renders
  change committed meshes.
- **Note — five findings the authoring and the assembly produced, the first two of them requirements on
  something outside the differential:**
  1. **L4 as built is 37.53 mm**, not the firmware's 59.50. The wrist axes intersect at the differential
     centre, so L4 is an offset **along the J4 axis** — from where L3 lands on it (Diff Body A's arm
     centreline, z = 11.000) up to the centre (48.5335, fixed by three seats in Body A that agree exactly).
     That sits within 2.0 mm of the CAD frames (39.50) and of HDI-007010's DH `d` term (39.30), while the
     firmware's figure is 22 mm from all three. An earlier split of L4 into a differential contribution plus
     an End Arm Hub standoff is withdrawn: the End Arm Hub is at the **elbow**, a whole L3 from the
     differential, as its own glue rigs show. `diff_assembly.scad` asserts the geometric cluster rather than
     a decomposition; [DC-6](specs/009-Design-Completion.md#link-length-discrepancy-l4) carries the state.
  2. **J4 has no code disk.** Counting slots on every code-disk model gives J1 = 200, J2 = 180, J3 = 157 and
     J5 = 100, each matching [003](specs/003-Kinematics.md#joint-definitions) exactly, and no *disk*
     anywhere carries J4's 115. The track exists: 115 radial slots cut clean through Diff Body B's Ø58.985
     mating rim, on an exact 360/115 pitch, r 24.500–28.800, 0.800 mm wide, read across the pivot from Diff
     Body A. The BOM is not short a row
     ([DC-11(e)](specs/009-Design-Completion.md#the-j4-code-disk-is-missing)).
  3. **The two references put the Split Gear's brad holes 0.5 mm apart** on a Ø1.5 hole, and neither half
     can move to absorb it — the halves are located twice over, by their coincident faces and by the gear.
     `config="revised"` drills both at **z = 12.750**, stated once as `BRAD_Z`: the height both parts have
     material for, and the blind, glued half's own value. Proved by sweeping a Ø1.45 probe along the axis
     and intersecting it with both halves — empty under `revised`, not empty under `previous`.
  4. **Three bought parts have no seat** — the needle thrust stack, the MR85, and the fifth 6703 — found by
     drawing every bought item into the seat it occupies. And the five `#720-005` 60 mm CF strakes listed in
     [007.6](specs/007-Bill-of-Materials.md#0076-differential) are placed by no assembly step and fit no
     slot in the measured geometry. All recorded under
     [DC-11(e)](specs/009-Design-Completion.md#procurement-data).
  5. **The reference meshes are assembly exports and carry features a clean model must not copy** —
     zero-thickness internal shells, and unmerged solids whose file volume double-counts where they
     interpenetrate and whose buried surfaces have no counterpart to measure against. Run `scadmesh segment`
     on a reference before measuring it. One feature read as an artifact is not one: the Diff Gear Shaft's
     twelve Ø0.2 × 60.6 mm through-holes are real voids and the mesh is sound, but at 303:1 they are past
     drilling and far past printing, so they sit behind a `wall_holes` flag.
- **Open:** Diff Body B does not yet meet the ±0.15 mm contract and is absent from `DIST_GATES`. What
  holds it is measured and located: the chimney base's four unfilleted junctions, now the worst point in
  both directions. Two unmodelled R1 edge breaks on the z = 34 clip have been cut along the way, taking
  the candidate side 0.414 → 0.397 → 0.377 mm; neither touches the 0.276 mm interference with the axle
  bevel's toe cone, which is on a different surface and is answered under
  [CR-3A19](#cr-3a19-l1-specified-from-the-base-stack-the-doubled-clamp-withdrawn-6810s-allocated-to-their-seats). Whether the built
  shaft should carry the Ø0.2 wall holes at all is open under DC-11(k).

### CR-3A8: Wrist tooth-count decomposition; design status consolidated into 009

- **Affects:** [004 §Wrist](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [006 §Drive constants](specs/006-Firmware-and-Calibration.md#drive-constants-axiscal),
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys),
  [007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub),
  [007.2](specs/007.2-Printed-Parts.md#end-arm-hub-and-pulleys--0077);
  [specs/README.md](specs/README.md#document-ownership) and every document in the set.
- **Amends:** [CR-3A1](#cr-3a1-belt-reduced-wrist-j4j5) (closes
  [DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio)).
- **Was:** The 13.5:1 wrist ratio was undecomposed, with no surviving record of the intended tooth split.
  Design status was also duplicated across 201 markers in 002-009, some stale — e.g. 002 still called the
  wrist reduction `[Provisional]` after this same change closed DC-3.
- **Now:**
  - Decomposed to **16T motor → 108T External** (6.75:1) → elbow 1:1 → **40T Internal → 80T differential
    input** (2.0:1) = **13.5:1** net, chosen over 90/96 and 120/72 for margin on both elbow torque and the
    differential's envelope against its cover. Belts: 1176 mm (588T) and 896 mm (448T) × 6 mm GT2 (was
    1120/900 mm) — both superseded by
    [CR-3A10](#cr-3a10-l2l3-cut-lengths-corrected-the-comparison-link-set-identified-as-version-1), which
    re-solves them at unchanged centre distances. Corrects an earlier 004 reading of the differential as
    driven directly off the motor pulley.
  - The HD model set still carries version 2's counts (90T/40T/40T) — five parts need re-cutting, tracked
    as [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework).
  - Design status now owned solely by **009** ([README §Document
    ownership](specs/README.md#document-ownership)): status markers removed from 002-008, 010 and 011;
    004's and 005's status tables became open-item indexes; other stale duplicated prose (L4 splits, BOM
    mismatches, supply substitution limits, the strain-wave component list, stepper requirements, the stale
    `AxisCal.txt` note, version identity, derived-document scopes) corrected to match 009.
- **Driver:** DC-3 required the tooth split be chosen (originator out of business); a value written down
  twice eventually disagrees with itself, with nothing left to say which copy is the design.
- **Re-derive:** 007.1/007.2/007.7 done; 008.5/008.7 pending DC-12's re-cuts. No design value changed by
  the status consolidation.
- **Status:** `[Specified]` for the ratio and tooth counts; belt lengths `[Provisional]` — confirm against
  the measured centre distance before ordering. `[Specified]`/`[Provisional]`/`[TBD]` remain defined in
  [README](specs/README.md#design-status) and are applied in 009 only going forward; prior CR entries keep
  the markers they were written with.

### CR-3A9: Base mounting plate specified; two link datums withdrawn; two model mirrors replaced

- **Affects:** [004 §Base (J1)](specs/004-Mechanical-Architecture.md#base-j1),
  [007.2](specs/007-Bill-of-Materials.md#0072-base),
  [007.1 §C-509](specs/007.1-Parts-Catalog.md#c-509--base-mounting-plate-stock) and
  [§6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [008.2](specs/008-Assembly.md#0082-base), [008.4](specs/008-Assembly.md#0084-main-pivot),
  [009](specs/009-Design-Completion.md); `Hardware/Models/100-Base/`, `Hardware/Models/700-Differential/`.
- **Amends:** [CR-3A2](#cr-3a2-bolted-base-and-doubled-base-clamp) (closes
  [DC-4](specs/009-Design-Completion.md#base-plate)),
  [CR-3A4](#cr-3a4-revised-link-geometry) (DC-5 seat depths, DC-6's L4 reading),
  [CR-3A7](#cr-3a7-differential-detail-design-authored-as-parametric-openscad) (reverts the Diff Body A
  trim recorded there).
- **Was:** The base plate's robot-side pattern was owed as a transfer out of CAD, with bolt size and count
  open and the doubled clamp's stacking "to be confirmed on build"; the doubled clamp was credited with
  L1's +6.6 mm growth over version 2. The adopted L2/L3 cut lengths rested on an unverified assumption
  that socket seat depth was unchanged. L4 was read as 37.53 mm off Diff Body A, and `config="revised"`
  trimmed that body 80.98 → 77.8 mm to clear the HDI-940 cover. Two mirror files held the wrong part.
- **Now:**
  - **Base plate specified and drawn.** The robot-side pattern is **8 × Ø6.000 mm** through the mount's
    150 × 150 × 10 mm flange, in pairs on its four edges at (±12.500, ±62.500) and (±62.500, ±12.500) —
    not a bolt circle, and unchanged by a 90° rotation of the robot on its plate. Each opens into a
    Ø10.000 counterbore driven from inside the base. The bolt is **M6 × 18 mm, 8 off**; as printed the
    flange is under size for it on both diameters, so the eight holes are opened on assembly to **Ø6.6
    through with a Ø11.0 counterbore**. The work-surface side is **4 × Ø6.6 mm at (±85.000, ±85.000)**,
    taking M6 bolt, washer, and nut with length set by the work surface, or a T-slot clamp on the same
    four corners; the Base Clamps carry no part of this load path. The plate is
    **`#110-004`**, authored as parametric OpenSCAD (the first part outside the differential to have
    source), emitting its own machining DXF; `check.rs` asserts its eight tapped centres against the
    mount's mesh rather than against this document, and fails on a 0.1 mm move.
  - **Doubled clamp resolved from geometry, not deferred to a build.** The clamps stack face to face on
    the mount's 97.000 mm shoulder, and because the Base Long bottoms on nothing the second clamp raises
    J2 by its full **15.000 mm**. The +6.6 mm attribution is therefore **withdrawn**: 15.000 mm is
    neither that, nor the 4.000 mm by which the CAD model falls short of firmware L1. That disagreement
    is raised as [DC-13](specs/009-Design-Completion.md#base-height-and-l1) and belongs to L1.
  - **L2/L3 seat depths validated.** Seat depth is unchanged across versions (L3 exactly, L2 by 0.011 mm).
    L3 is a **spigot, not a socket** — the hub plugs into the tube — and the 0.75″ tube's OD is **22.0 mm,
    wall ≈.038″**, not the .050″ previously assumed. The cut lengths this entry read off those seats
    (282.4 / 214.3 mm) are superseded by
    [CR-3A10](#cr-3a10-l2l3-cut-lengths-corrected-the-comparison-link-set-identified-as-version-1).
  - **L4 = 37.53 mm withdrawn.** Diff Body A's 81 mm arm is the **tool** arm, perpendicular to the L3 tube
    and in the other half of the wrist, so it cannot be where L3 lands. L4 now rests on two geometric
    readings that agree (glTF 39.5 mm, measured DH 39.3 mm) and disagree with firmware's 59.50 mm.
    **`BODY_A_LEN` reverts to 81.0 mm** in both configurations, since the envelope conflict that motivated
    the trim does not exist; `COVER_ENVELOPE` is dropped with the asserts that read it.
  - **Two model mirrors replaced.** `#200-001` Arm Body held `ArmBodyFrontStrakeMED.stl` byte for byte
    (name-prefix match), and `#110-001` Base Mount Bottom held version 2's un-bolted 6-leg strake base —
    150 × 150 × 98 mm bolted part now installed, which is what made DC-4's pattern recoverable at all.
    Both were well-formed, correctly named meshes of the wrong part, which is precisely what
    `MANIFEST.csv` cannot detect.
- **Driver:** Close DC-4 and DC-5's checks against measurement rather than assumption; stop a reading
  that two parts cannot share from propagating into L4 and into the differential's geometry.
- **Re-derive:** 007.1/007.2 done (plate stock, M6 line, M3 nut and clamp-screw counts recomputed to 45
  and 2); 008.2/008.4 unblocked; 003's L1 pending DC-13's measurement, which is queued with
  [DC-9](specs/009-Design-Completion.md#performance-characterization)'s base load check because the base
  is only apart once.
- **Status:** `[Specified]` for the base plate, its pattern, its hardware, and the clamp stack (DC-4
  closed). `[Provisional]` for L2/L3 as recorded here, superseded by
  [CR-3A10](#cr-3a10-l2l3-cut-lengths-corrected-the-comparison-link-set-identified-as-version-1). `[TBD]` for
  [L4](specs/009-Design-Completion.md#link-length-discrepancy-l4) and
  [L1](specs/009-Design-Completion.md#base-height-and-l1); the firmware file stands as the record for both
  until a unit is measured.

### CR-3A10: L2/L3 cut lengths corrected; the comparison link set identified as version 1

- **Affects:** [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [007 §007.1](specs/007-Bill-of-Materials.md#0071-span-gauges),
  [007.5](specs/007-Bill-of-Materials.md#0075-arm-body),
  [007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub),
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys) and
  [§5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock),
  [007.2 §Tooling](specs/007.2-Printed-Parts.md#tooling--span-gauges),
  [009](specs/009-Design-Completion.md); `Hardware/Models/PART-INDEX.md`.
- **Amends:** [CR-3A4](#cr-3a4-revised-link-geometry) (the comparison link set and the derived cut
  lengths), [CR-3A8](#cr-3a8-wrist-tooth-count-decomposition-design-status-consolidated-into-009) (both
  belt lengths), [CR-3A9](#cr-3a9-base-mounting-plate-specified-two-link-datums-withdrawn-two-model-mirrors-replaced)
  (the L2/L3 status recorded there).
- **Was:** The link-length comparison column in 003 was labelled "previous version", and the L2/L3 tube
  cut lengths were derived from it as `tube_previous + link_delta`, giving 282.4 mm and 214.3 mm. The two
  wrist belts were re-solved at centre distances carrying the same deltas. The glue rigs were recorded as
  tooling that consumes extra copies of the robot's own parts, and the eight jig bodies in `950-Tooling/`
  as possible orphans of a superseded rig design.
- **Now:**
  - **The comparison set is version 1, not version 2.** `dde/core/robot.js` carries both link sets on one
    line per link and labels them `HDI` and `ORIG DEX`. [010](specs/010-Versioning.md#1-version-lineage)
    records no link change between versions 2 and 3, so there is **no version 2 → 3 delta to apply to a
    version 2 part**, and the deltas in 003's table span two version steps.
  - **L2 = 264.0 mm and L3 = 243.0 mm** — the previous version's tubes, carried across unchanged. Both are
    re-derived against the current kinematics rather than by delta: L2 closes stop to stop at
    37.513 + 264.000 + 37.500 = **339.013 mm** against the firmware's 339.092, and L3's far face sits
    28.500 + 243.000 = 271.500 mm from J3, putting its stop 36.000 mm short of a J4 axis that both the
    firmware and the CAD model place at 307.500 mm. The superseded figures would have left L2 18.4 mm long
    and L3 22.7 mm short.
  - **L2's far end is `#410-001` Axis Intersection Half**, whose Ø42.000 mm J3 bore and blind 29.000 mm
    channel end at −37.500 mm are measured on the part. It was previously believed to be
    `HDI-330-002_ArmBodyHubB`, a clamp half with no file; that part is the clamp at the same joint, with
    its node origin on the J3 axis.
  - **Belts re-solved at unchanged centre distances: 1140 mm (570T) and 940 mm (470T)** × 6 mm GT2,
    replacing 1176 mm and 896 mm. Only the tooth counts move the length.
  - **The glue rigs resolved as tooling.** Each of the eight jig bodies is a trough holding both ends of
    one bonded span at its finished spacing, with the negative of the part it seats at each end — which is
    how L2's far end was identified. They consume **no** extra copies of robot parts; 007's 007.1
    subassembly, 007.1 §8 and 007.2's tooling total are corrected accordingly, and
    [C-404](specs/007.1-Parts-Catalog.md#4-bearings)'s *(+2 tooling)* 6703s drop — the catalog quantity is
    **10**, unchanged.
- **Driver:** A cut length is unrecoverable if it is short, and the derivation that set both rested on a
  column whose provenance had never been traced to a source file.
- **Re-derive:** 007/007.1/007.2 done (cut lengths, belt lengths, CF stock figures, tooling totals);
  008's belt-fitting step updated to the new lengths.
- **Status:** `[Specified]` for both cut lengths and for the glue rigs
  ([DC-5](specs/009-Design-Completion.md#link-member-lengths) closed). `[Provisional]` for the two belt
  lengths, which still stand on a routing no file places
  ([DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio)). The part at L3's far end remains absent
  from the model set ([DC-11(h)](specs/009-Design-Completion.md#procurement-data)); no cut length depends
  on it.

### CR-3A11: Work-surface fastener specified

- **Affects:** [004 §Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate),
  [007 §007.2](specs/007-Bill-of-Materials.md#0072-base),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [008 §008.2](specs/008-Assembly.md#0082-base).
- **Amends:** [CR-3A9](#cr-3a9-base-mounting-plate-specified-two-link-datums-withdrawn-two-model-mirrors-replaced)
  (the plate-to-bench fastener).
- **Was:** "M6 bolt, washer, and nut, 4 sets", with length "to suit the work surface" and no property
  class — not orderable as written.
- **Now:** **M6, property class 8.8 or better, one plain washer under the head and one under the nut,
  4 sets.** Length is **9.5 mm plate + work-surface thickness + 12 mm**, rounded up to a stock length. The
  work surface must give access to its underside for the nuts; where it does not, the T-slot clamp
  alternative already recorded in 004 applies.
- **Driver:** The four corner fasteners are the plate's only tie to the bench and carry ≈300 N at the far
  bolt; the entry did not state a class, a length rule, or what to do on a bench with no underside access.
- **Re-derive:** 007/007.1 fastener rows done.
- **Status:** `[Specified]`.

### CR-3A12: L4 specified along the arm; the DH `d` corroboration withdrawn

- **Affects:** [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [§DH model](specs/003-Kinematics.md#denavithartenberg-model) and
  [§Workspace envelope](specs/003-Kinematics.md#workspace-envelope),
  [002 §2](specs/002-Requirements.md#2-kinematic-and-workspace-requirements),
  [004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface),
  [006 §Firmware defaults](specs/006-Firmware-and-Calibration.md#firmware-defaults-defaultsmake_ins),
  [009](specs/009-Design-Completion.md).
- **Amends:** [CR-3A4](#cr-3a4-revised-link-geometry) (L4's value),
  [CR-3A8](#cr-3a8-wrist-tooth-count-decomposition-design-status-consolidated-into-009) (note 1's
  corroboration of the 37.53 mm reading),
  [CR-3A9](#cr-3a9-base-mounting-plate-specified-two-link-datums-withdrawn-two-model-mirrors-replaced)
  (L4's `[TBD]` status, the two readings recorded there as agreeing, and the firmware file standing as its
  record).
- **Was:** L4 = 59.50 mm on the authority of `Firmware/Defaults.make_ins`, with three competing readings
  open against it — the wiki's 50.95 mm, the CAD kinematic frames' 39.50 mm, and HDI-007010's DH `d` term
  at 39.30 mm — the last two held to be independent geometric readings agreeing to within 0.2 mm. Closing
  the item was owed a caliper measurement on a first build, and a datum that the model set could not reach.
- **Now:**
  - **L4 = 39.50 mm, and link lengths are along-arm components.** The `DexterHDI_Link*_KinematicAssembly`
    origins in `dde/HDIMeterModel.gltf` place each joint station on the arm axis with an offset across it.
    Taking the along-arm component alone reproduces the firmware's L3 to the micron (307.5000 against
    307.500) and its L2 to 3 µm (339.0945 against 339.092). Under that convention the J4 → J5 span reads
    **39.500 mm along the arm, −20.000 mm across it**, so L4 = 39.50 mm.
  - **The firmware's 59.50 mm is the two components added together** — 39.500 + 20.000 — and is neither
    the along-arm component nor the 44.275 mm distance between the two stations. `Defaults.make_ins` needs
    `39500` in that field; every other field stands.
  - **The DH `d` corroboration is withdrawn.** J2, J3 and J4 are parallel pitch axes (α = 180.43° and
    0.81° on the J2 and J3 rows), and between parallel axes the common normal has no determined position,
    so `d` on the rows that follow them is a fit parameter, not a measured offset. The J4 row's
    `d` = 39.300 mm is not a reading of L4 and its closeness to 39.50 mm is coincidence; that row's
    `a` = −0.000049 m is what it does say, which is that the wrist axes intersect. The DH set's **`a`**
    terms remain the cross-check on L2, L3 and L5.
  - **The wiki's pair is version 1's set** — L5 identical to 0.001 mm, L4 within 0.15 mm of version 1's
    2.000 in — not an alternate reading of this version, so it competes with nothing.
  - **The open datum is settled.** Where L3 lands on the J4 axis is the J4 station, which the same chain
    places 307.500 mm along the arm from J3. It never depended on the bracket that carries the
    differential off the L3 tube, which remains absent from the model set
    ([DC-11(h)](specs/009-Design-Completion.md#procurement-data)).
- **Driver:** The item could not be closed while its two supporting readings were believed to measure the
  same quantity, and the firmware field it disagrees with silently displaces every commanded Cartesian
  position by the error.
- **Re-derive:** 004's differential-interface prose done (the frame separation now reads as L4; the
  withdrawn 37.53 mm decomposition and its narrative are gone); 006's `LinkLengths` block carries `39500`
  with the deviation from the shipped file called out; the derived maximum reach falls 20.00 mm to
  **≈ 0.77 m** in 003 § Workspace envelope and REQ-WS-6; 009's DC-6 closed and its measurement moved to
  [DC-9](specs/009-Design-Completion.md#performance-characterization). No cut length, belt length, or
  printed part derives from L4.
- **Status:** `[Specified]` for L4 and for the along-arm convention
  ([DC-6](specs/009-Design-Completion.md#link-length-discrepancy-l4) closed). The built J4 → J5 station
  separation is measured with DC-9's first-build checks; L1 remains `[TBD]` under
  [DC-13](specs/009-Design-Completion.md#base-height-and-l1), where the same convention makes the 4.000 mm
  a disagreement over the base stack.

### CR-3A13: Motor Control PCB connector map recovered from the schematic

- **Affects:** [005 §Boards](specs/005-Electronics-and-Control.md#boards),
  [005 §Power](specs/005-Electronics-and-Control.md#power),
  [005 §Tool interface wiring](specs/005-Electronics-and-Control.md#tool-interface-wiring),
  [007.1 §7](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring),
  [008 §008.10](specs/008-Assembly.md#00810-wire-harness),
  [009](specs/009-Design-Completion.md).
- **Was:** The board's connectors were given as four groups — `J1`–`J6`/`J24` motor screw terminals,
  `J7`–`J13` opto headers, `J14`–`J17` tool headers, `J19`–`J21` power — with no map from a connector to
  the joint it serves, and a tool conductor's landing named only for White, as "the 2nd-from-top '−' screw
  terminal". The logic rails were said to derive from the motor rail, and `D3`/`D4` to be the input
  rectification.
- **Now:** Every connector on the board is mapped in [005 §Boards](specs/005-Electronics-and-Control.md#boards)
  from the schematic (`Hardware/09011-00135-A.PDF`), and each of the six tool conductors carries its board
  landing in [005 §Tool interface wiring](specs/005-Electronics-and-Control.md#tool-interface-wiring).
  Four of the earlier groupings were wrong: `J24` is the main power input (`VIN1`/`GND1`/`VIN2`/`GND2`),
  not a seventh motor terminal; `J9` is the MicroZed `JX2` carrier connector, not an opto header;
  `J14`–`J17` are the differential analog inputs `ANA_1`–`ANA_4`, not tool headers; and `J19`–`J21` are the
  debug port and the two FPGA `AUX` pairs, not power. **The board's channel order is the firmware's axis
  order — Base, End, Pivot, Angle, Rotate — so the Pivot and End channels cross over relative to joint
  number**, and the opto headers run in a third order again. `U1`/`U2` buck the logic rails from the input
  rail ahead of the boost; `D3`/`D4` are those bucks' catch diodes, which is what the "D3/D4 fix" naming
  this board revision corrects, and `D6` is the input series Schottky.
- **Driver:** [DC-7](specs/009-Design-Completion.md#motor-control-pcb) closes on a physical power-on test,
  and the specification did not say where a single wire goes. Wiring by connector number rather than by
  joint name drives two joints from each other's channels, and the White conductor's landing — the one
  cross-version hazard on this board — could not be checked before power without the schematic.
- **Re-derive:** [008.10](specs/008-Assembly.md#00810-wire-harness) gains the opto-jumper, motor, and opto
  landing steps it did not have; DC-7's definition of done is now the power-on procedure itself;
  [DC-11(b)](specs/009-Design-Completion.md#procurement-data) and
  [C-716](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring) narrow to fan size and part number, the
  board side being settled, with the rail at `J23` read during DC-7's test.
- **Status:** `[Specified]` for the connector map, the harness landings, and the rail derivation.
  [DC-7](specs/009-Design-Completion.md#motor-control-pcb) stays `[Provisional]`: nothing here substitutes
  for running a unit on the board.

### CR-3A14: Power supply, its inlet connector, and the supply wiring specified

- **Affects:** [002 §REQ-CTL-5](specs/002-Requirements.md),
  [005 §Power](specs/005-Electronics-and-Control.md#power),
  [007 §007.10](specs/007-Bill-of-Materials.md#00710-wire-harness),
  [007.1 §C-103](specs/007.1-Parts-Catalog.md#c-103--power-supply-36-v-dc) and §7 (C-714, C-715, C-718),
  [008 §008.10](specs/008-Assembly.md#00810-wire-harness),
  [009 §DC-11](specs/009-Design-Completion.md#procurement-data) and
  [§DC-14](specs/009-Design-Completion.md#power-inlet-mounting),
  [011 item 3](specs/011-Roadmap.md).
- **Was:** The rating read **36 V / 4 A** as a fixed figure in the requirement, in 005, and in the bill of
  materials, while the catalog read **≥ 4 A** and recommended a 4.44 A part — so the recommended supply did
  not meet the rating as the other three documents stated it. C-103 specified the supply as carrying "a DC
  barrel plug" and sent the builder to [C-712](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring) for
  the mating part and to C-711/C-712 to fit the connector; those are the tool 3-pin connector and square
  pin header stock. No supply model was named, [C-715](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring)
  was "match to the PSU plug you order" and unorderable, [008.10](specs/008-Assembly.md#00810-wire-harness)
  step 9 landed power wires on `J24` without ever terminating their other end, and no mains cord appeared
  in any list. [DC-8](specs/009-Design-Completion.md#power-supply) was closed and the connector was booked
  nowhere.
- **Now:** The rating is **36 V DC, ≥ 4 A (≈144 W)** in all four documents, the current being a floor the
  supply must meet rather than a figure it must equal. The supply of record is **MEAN WELL
  `GST160A36-R7B`**, whose `-R7B` order suffix *is* its plug code: a **KYCON `KPPX-4P` equivalent 4-pin
  DIN**, pins 1/4 `+Vo` and 2/3 `−Vo`. **The barrel-plug premise is withdrawn** — C-103 had asserted a
  connector its own candidate does not have. The inlet is that plug's snap-and-lock mate, KYCON
  **`KPJX-PM-4S`** (48 V DC, 7.5 A per pin), and 008.10 step 9 now lands both pins of each polarity and
  mounts the receptacle before wiring `J24`. Two dependent corrections follow: the inlet wire goes to
  **18 AWG**, C-715's datasheet specifying #18 for its power pins where the inherited 24 AWG is undersized
  for a 4 A rail; and an **IEC C13 line cord** ([C-718](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring))
  joins the bill, the adapter having a C14 inlet and shipping without one. 005 records that under-voltage
  does not damage the board — it degrades motion — so only the 38 V ceiling is a damage limit, and carries
  the converse hazard the source warns of: this supply into a laptop expecting 12 V or 24 V can destroy
  the laptop.
- **Driver:** A builder pricing the supply could not tell whether a 4.44 A brick was over-rated or out of
  spec, and following C-103's connector references ordered the wrong two parts — for a plug the supply
  does not carry. Retention drove the connector choice over a barrel jack: the arm moves under power.
- **Re-derive:** [007.10](specs/007-Bill-of-Materials.md#00710-wire-harness) gains a mains-cord row and
  carries the new gauge on `#840-001`; [008.10](specs/008-Assembly.md#00810-wire-harness) step 9 is
  rewritten; [DC-11(j)](specs/009-Design-Completion.md#procurement-data) closes, and closing it opens
  [DC-14](specs/009-Design-Completion.md#power-inlet-mounting) — the receptacle is panel-mount and nothing
  in the build list carries a panel.
- **Status:** `[Specified]`. [DC-8](specs/009-Design-Completion.md#power-supply) never covered the
  connector — it closed on the rating, and stays closed on it.
- **Note:** USB-C PD 3.1 EPR supplies 36 V natively and was evaluated as the inlet. It does not fit this
  board — EPR's expected maximum at 36 V nominal is 38.3 V against the `LTC3786`'s 38 V, an unclamped
  disconnect transient reaches 44.3 V, and EPR drops the rail after one second of silence from the sink.
  It is recorded against the purpose-built board in [011 item 3](specs/011-Roadmap.md) instead.

### CR-3A15: DC-9 made executable — the measurement protocol, the build that runs it, and the motion shaping parameters it commands

- **Affects:** [009.1](specs/009.1-Performance-Characterization-Protocol.md) (new),
  [009.2](specs/009.2-Test-Build-Manifest.md) (new),
  [006 §Motion shaping parameters](specs/006-Firmware-and-Calibration.md#motion-shaping-parameters),
  [009 §DC-9](specs/009-Design-Completion.md#performance-characterization),
  [009 §DC-11](specs/009-Design-Completion.md#procurement-data),
  [README](specs/README.md#document-ownership).
- **Was:** [DC-9](specs/009-Design-Completion.md#performance-characterization) named four measurements and
  three inherited checklists but specified no procedure for any of them, and nothing anywhere said what
  build to run them on. 007 lists parts by subassembly and 008 gives an assembly order, but neither says
  which subset a characterization build needs, what can be deferred, or what must be settled before
  ordering. So the one item that can only be closed on a physical build had nothing a builder could
  execute and no build to execute it against. `MaxSpeed` and `Acceleration` were referred to by name in
  002 and 003 and defined nowhere; neither is in `Defaults.make_ins`.
- **Now:** [009.1](specs/009.1-Performance-Characterization-Protocol.md) specifies each measurement: the
  instrument and the resolution it must reach, the procedure, the rule that decides the result, and — in
  its [§ 7](specs/009.1-Performance-Characterization-Protocol.md#section-7-closing-out) — the document each
  result is written into. Where 002 marks a requirement for characterization, no acceptance threshold is
  stated: the measurement is the value, and a threshold invented in advance would become the answer the
  build was run to find. [009.2](specs/009.2-Test-Build-Manifest.md) specifies the build that protocol runs
  on, as seven stages, each drawing named 007 subassemblies, assembled by named 008 procedures, and each
  closing specific open items before the next is committed; it carries a table mapping every open item in
  009 to the stage that answers it. 006 now specifies the motion shaping parameters, including that the
  `S, MaxSpeed` argument is scaled by `arcsec_per_nbits` = 0.46423 rather than taken as arcsec/s — a value
  read as arcsec/s overstates the commanded speed by ≈ 2.15×.
- **Driver:** Four requirements (REQ-PRE-5/6/7, REQ-WS-6/8) and three design-completion items wait on
  measurements that no document described how to take. Sequencing the build is worth specifying for its
  own reasons: ordering the strain-wave sets last would add months, and belts or a fan bought before the
  measurements that size them would be bought twice.
- **Status:** `[TBD]` for DC-9 itself, which still requires a build. The protocol that closes it, and the
  build it is run on, are specified; the build does not exist.
- **Re-derive:** Nothing downstream. 009.1 produces values and consumes none that are not linked to their
  owner; 009.2 selects from 007 and 008 and states no quantity of its own.
- **Open:** Three items are **gates, not outputs** — the build cannot be completed without them.
  [DC-10](specs/009-Design-Completion.md#from-scratch-calibration-files)'s two job wrappers are what
  [006 §Steps 2–3](specs/006-Firmware-and-Calibration.md#factory-calibration-procedure) run, so without
  them there is no calibration and most of 009.1 cannot be executed at all.
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework) must be closed before the wrist parts are
  printed, or every commanded J4 and J5 angle is scaled by 2.4 against the specified `AxisCal`.
  [DC-11(h)](specs/009-Design-Completion.md#procurement-data) is the hard one: no part in the set bridges
  the elbow tube to the wrist, so there is no complete arm to characterize until one is designed.
  [DC-14](specs/009-Design-Completion.md#power-inlet-mounting) alone is deferrable — the test build takes
  bench leads to `J24` and does not close it.
- **Note:** Four corrections were forced while authoring the protocol, each a procedure that could not have
  been run as written. **J4 cannot be rotated 360°** — it is bounded at ±108.3°, and the checklist item
  that commanded a full turn to count its 115-slot track is not executable; the track is read across its
  bounded travel. **J5 does not rotate continuously** — its cycle is a 380° sweep and return, not a
  revolution. **L4 cannot be measured dimensionally**: the J4 and J5 axes intersect
  ([004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface)), so no
  instrument can be put across them and the check is kinematic, on a calibrated robot, rather than taken
  while the wrist is open as DC-9 previously directed. **`J23` is the fan connector**, not the motor rail
  — [DC-7](specs/009-Design-Completion.md#motor-control-pcb) criterion 3 reads it precisely because the
  rail feeding it is unknown, so the protocol states no expected voltage.

### CR-3A16: Calibration job files restored from repository history; J4 slot count corrected in both

- **Affects:** `DDE/InitialCalibration/Setup_Find_Index_Home_HDIv2.dde` (restored),
  `Firmware/dde_apps/Find_Index_Pulses_HDI.dde` (restored),
  [006 §Calibration model](specs/006-Firmware-and-Calibration.md#calibration-model),
  [006 §Factory calibration procedure](specs/006-Firmware-and-Calibration.md#factory-calibration-procedure),
  [006 §Encoder velocity monitor](specs/006-Firmware-and-Calibration.md#encoder-velocity-monitor) (new),
  [009 §DC-10](specs/009-Design-Completion.md#from-scratch-calibration-files),
  [009.2 §Gate items](specs/009.2-Test-Build-Manifest.md#gate-items--close-these-before-cutting-anything)
  and §Stage 6.
- **Was:** [DC-10](specs/009-Design-Completion.md#from-scratch-calibration-files) held that the two job
  files driving [006 Steps 2–3](specs/006-Firmware-and-Calibration.md#factory-calibration-procedure) were
  missing from the public repository, that they were thin wrappers over the calibration engine in
  `dde/low_level_dexter/`, and that reconstructing them against that engine was the only route. It was a
  gate on the whole test build, and 006 named the Step 2 file only by a glob.
- **Now:** Both files are in the repository. They were committed with the design and deleted from it in
  October 2020 — `Find_Index_Pulses_HDI.dde` at `e4a3a0d` (2020-10-27),
  `Setup_Find_Index_Home_HDIv2.dde` at `1b121ce` (2020-10-29) — in a run of six pure deletions that added
  nothing in their place, and they are restored from that history. Neither is a wrapper: the index-eye
  search, the scan thresholds, and the home-offset arithmetic are in the job files, and every routine
  [006 Step 3](specs/006-Firmware-and-Calibration.md#factory-calibration-procedure) names is a job defined
  in the Step 2 file — none of them exists anywhere else in either repository. `Find_Index_Pulses_HDI.dde`
  is restored at its **2020-10-16** content, which reads the joint boundaries from `Defaults.make_ins`
  rather than setting a narrower set inside the job, so the job agrees with
  [003 §Joint travel limits](specs/003-Kinematics.md#joint-travel-limits). 006 now names both files by
  path, and 009.2 drops DC-10 as a gate: nothing is owed before cutting, and the item closes when the
  files run.
- **Driver:** DC-10 gated every measurement in [009.1](specs/009.1-Performance-Characterization-Protocol.md)
  that needs trustworthy encoder counts, and it was scoped as reconstruction of two wrappers — work that
  would in fact have meant re-authoring the entire index-eye algorithm, against an engine that does not
  contain it.
- **Status:** `[Provisional]` — DC-10 stays open on the one thing left: running
  [006 Steps 2 and 3](specs/006-Firmware-and-Calibration.md#factory-calibration-procedure) end to end on a
  build. The files have not been run since they were restored.
- **Re-derive:** Nothing downstream. 006 gains file paths it referred to by glob; 009.2's gate table and
  stage 6 follow DC-10's change of kind.
- **Note:** **One correction is applied to both files.** Each declared
  `n_eyes = [200, 180, 157, 113, 100]`, the per-joint slot counts the eye-to-angle conversion
  `deg_per_eye = 360 / n_eyes` is built from; J4's term is **115**
  ([003 §Joint definitions](specs/003-Kinematics.md#joint-definitions), counted on `#730-002`'s rim, and
  carried by `DexRun.c`), so at 113 every J4 eye hop ran 1.8 % long. Recovered SHA-256 `e07b3602…e4e0b0`
  and `8fed1af9…e9d6ff`; corrected `b0d9322c…8b88c02` and `34cededd…4b3ec1`. **A second slot-count
  disagreement is left alone and specified instead.** `DexRun.c`'s `monitorTorque` reads J2 as 184 slots
  against the disk's 180, but its `joints_slots` and `joints_corr` arrays are an empirically fitted pair
  and correcting one term alone de-tunes the other — see
  [006 §Encoder velocity monitor](specs/006-Firmware-and-Calibration.md#encoder-velocity-monitor). Two
  superseded Step 2 variants, `Setup_Find_Index_Home_HDI.dde` and `Setup_Find_Index_Home_HDI_Stable.dde`,
  remain in history and are not restored; `HDI CAL INSTRUCTIONS- STEP 2.pdf` names `HDIv2`.

### CR-3A17: DC-11 resolved to a coupon print

- **Affects:** [003 §Static gravity torque](specs/003-Kinematics.md#static-gravity-torque),
  [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface),
  [005 §Open items](specs/005-Electronics-and-Control.md#open-items),
  [007 §7.5](specs/007-Bill-of-Materials.md#0075-arm-body),
  [007 §7.6](specs/007-Bill-of-Materials.md#0076-differential),
  [007 §Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §4](specs/007.1-Parts-Catalog.md#4-bearings),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock),
  [007.1 §7](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring),
  [007.1 §C-101](specs/007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step),
  [007.1 §C-201](specs/007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set),
  [007.1 §C-503](specs/007.1-Parts-Catalog.md#c-503--carbon-fibre-strip-057--177),
  [007.1 §C-505](specs/007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075),
  [007.1 §Corrections](specs/007.1-Parts-Catalog.md#corrections-to-007),
  [007.2](specs/007.2-Printed-Parts.md#printed-parts) throughout,
  [008 §8.5](specs/008-Assembly.md#0085-arm-body),
  [008 §8.6](specs/008-Assembly.md#0086-differential),
  [DC-5](specs/009-Design-Completion.md#link-member-lengths),
  [DC-6](specs/009-Design-Completion.md#link-length-discrepancy-l4),
  [DC-9](specs/009-Design-Completion.md#performance-characterization),
  [DC-11](specs/009-Design-Completion.md#procurement-data),
  [009.1](specs/009.1-Performance-Characterization-Protocol.md),
  [009.2](specs/009.2-Test-Build-Manifest.md),
  `Hardware/Models/robot_assembly.scad` (new), `Hardware/Models/README.md`,
  `Hardware/Models/PART-INDEX.md`, `Hardware/Models/MANIFEST.csv`,
  `Hardware/Models/700-Differential/` (`diff_assembly.scad`, `diff_params.scad`, `diff_hardware.scad`,
  `720-001_DiffGearShaft.scad`, `render-meshes.rs`, `render-all.rs`),
  `Hardware/Models/400-EndArm/420-001_EndArmHub.stl`,
  `Hardware/Models/950-Tooling/GlueRig_EndArmHubToDiff_B.scad` (new) and its mesh,
  `Hardware/Models/Reference/superseded/GlueRig_EndArmHubToDiff_B_span309500.stl` (new).
- **Was:** [DC-11](specs/009-Design-Completion.md#procurement-data) gated ordering and printing, and it was
  open on five part identities the catalog could not pin, four differential findings with no seat to go to,
  and L3's far end, where [C-505](specs/007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075)
  leaves the tube's far face 36.000 mm short of the J4 axis and no file presented the face it butts. The
  fan had no size and no part number; the Belt Directors were typed "Fabricate" in
  [007.5](specs/007-Bill-of-Materials.md#0075-arm-body) and printed everywhere else; layer height, wall
  count, infill and orientation were unpublished;
  [C-101](specs/007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step) named a *recommended qualifying* part
  rather than a part of record and justified its holding torque as "legacy build record specifies
  0.52 N·m"; and two CAD bodies were recorded as BOM shortfalls. Motor stall was treated as the payload
  ceiling throughout, because [C-201](specs/007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set)
  had transcribed everything from [`XB1-AS-C-32.pdf`](Hardware/Reference/XB1-AS-C-32.pdf) except its torque
  table. The model set held one assembly covering nine parts of seventy, so where parts sit relative to one
  another was recorded in prose or not at all, and [007.2](specs/007.2-Printed-Parts.md) pointed each part
  at the upstream archive its family came from rather than at a file.
- **Now:** **Every part in [007.1](specs/007.1-Parts-Catalog.md) resolves to an orderable product with a
  supplier link**, and all eleven of DC-11's sub-items are closed.
  *Identities.* The **fan is a 40 mm frame** — the CAD body `HDI-730-005_Fan` and the printed Fan Bracket
  agree on it independently — specified as Sunon `MF40101V1-1000U-A99` in
  [C-716](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring), whose 4.5–13.8 V span makes it immune to
  whatever rail `J23` carries. The **Belt Directors are printed**, and the same measurement corrects the
  fit's direction: the Ø8.000 shank is the MR128 bore, so the bearings go *onto* it. **A print profile is
  published**, derived parameter by parameter from the features the parts must hold. **StepperOnline
  `17HM19-2004S` is the stepper of record**, adopted by decision because no manufacturer part number is
  recoverable — the design's own CAD carries the motor as an imported solid with no vendor identity, which
  was the last place one could have been held — with body length **48 mm exactly** and a two-sided
  constraint, the End Cap being epoxied to the Main Pivot before the motor is epoxied to it. **Neither
  CAD-vs-BOM mismatch is a missing row:** `HDI-311-006C_J2StatorHolderCap_ConeDrive` is a modelling
  division of the single printed `#200-002`, and `HDI-610-006_MotorShaftCoupler` is a different part from
  `#630-004` used as a generic hub.
  *Loads.* **The drives, not the motors, limit joint load.** At 52:1 the component set is rated **4–5 N·m
  continuous, 11 N·m start/stop, 24 N·m peak**; J2 reaches the continuous rating at ≈0.45 kg at the tool
  tip and start/stop at ≈1.45 kg, while the specified motor drives it to ≈16.7 N·m, so the motor can
  overload the drive without ever stalling. Holding torque is derived rather than inherited:
  [003](specs/003-Kinematics.md#static-gravity-torque) owns a worst-case static gravity table computed with
  the project's own `DH.torques_gravity`. The drawing also yields the axial interface, **23.5 mm between
  mounting faces**.
  *The differential's parts.* All four findings are adjudicated and none of them wanted a bore. The
  **thrust stack** is a washer stack between the Split Gear Top's base annulus and the Diff Keeper, on the
  10.423 mm of Diff Body B's Ø8 tube that stands proud of that base. The **MR85** seats by its OD 8 in the
  top 1.5 mm of `#720-002`'s Ø8 rod bore, which also fixes the CF rod: it stops on the bearing rather than
  flush with that face. The fifth **6703** is an assembly bearing that
  [008.6](specs/008-Assembly.md#0086-differential) step 8 turns one gear half against the other on. **The
  five `#720-005` 60 mm CF strakes are withdrawn** — no assembly step places them, the build record does
  not list them, and no slot in any of the nine printed parts will take one. **Two bearing counts were
  wrong and are corrected:** MR128 2 → **4** and 6703 5 → **6**, both corroborated by the build record
  [008.6](specs/008-Assembly.md#0086-differential) descends from.
  *The arm.* `robot_assembly.scad` composes the arm in the CAD kinematic frame, solving **every placement
  from a feature the part itself carries** and listing in `UNPLACED` any part whose position nothing fixes.
  It settles L3's far end by finding that **the part that row was opened on does not exist**: Diff Body A's
  own −x spigot is the same 20 × 20 R4 plug the End Arm Hub presents — 386.245 mm² against 386.068 in
  section over one bore of 131.7156 mm² against 131.7158, two parts in a million — so it is the tube's far
  end and points back down the forearm, and the Diff End Pulley facing the elbow sends the J4 axis along
  world z. The J4 and J5 crossing lands on the **J4 axis at the J4 station**, where J3 to the
  differential's own J4 axis measures the specified **307.500 mm** and the specified **243.0 mm C-505 cut
  laps the spigot by 15.000 mm**. **No part is missing and no cut length moves.**
  *The jig.* `950-Tooling/GlueRig_EndArmHubToDiff_A`/`_B` registers a Ø22.971 boss in the End Arm Hub's
  Ø22.990 J3 bore at one end and a Ø16.971 boss — a 6703's bore, its Ø23 race seating in Diff Body A — at
  the other, so it states J3 to J4 directly. As exported it stated 309.500 mm. The kinematic records are
  the design of record and a jig is derived from them, so the jig is what moves: `_B` is shortened
  **2.000 mm** across a prismatic stretch of its trough, clear of both registers and of the pair's lap, and
  is now generated from `GlueRig_EndArmHubToDiff_B.scad`.
  *The mirror.* [007.2](specs/007.2-Printed-Parts.md#printed-parts) links every row to the file
  `Hardware/Models/` holds that part as; `Hardware/Models/PART-INDEX.md` owns which file is which part and
  the `Model` column is generated from it.
  *The wall holes.* **The Diff Gear Shaft prints solid.** The twelve Ø0.2 wall holes its reference mesh
  carries are unbuildable and unused, so [007.2](specs/007.2-Printed-Parts.md#differential--0076) states
  the part's print state and `720-001_DiffGearShaft.scad`'s `wall_holes` flag defaults off to match. The
  harness gate already masks the ring the holes occupy, so it passes on the solid render unchanged.
- **Driver:** DC-11 gated ordering and printing — it is the item standing between the specification and a
  parts order — and most of what it held was answerable from geometry already in the repository rather than
  from a decision or a build. Answering the last of it needed the parts composed: a part in its own print
  frame cannot show a hole, and a subassembly placed by a bounding box is placed by a coincidence.
- **Status:** `[Provisional]` — DC-11 is left with one item, and it needs no part authored: the coupon
  print that validates [row d](specs/009-Design-Completion.md#procurement-data)'s profile, which is
  [009.2](specs/009.2-Test-Build-Manifest.md)'s.
- **Re-derive:** **Order against the corrected rows.** Ordering from
  [007.6](specs/007-Bill-of-Materials.md#0076-differential) as it stood lands two MR128 and one 6703 short
  at the bench. [C-503](specs/007.1-Parts-Catalog.md#c-503--carbon-fibre-strip-057--177) drops from 8
  pieces and a 48″ stick to 3 pieces and a **24″** stick. Any payload figure quoted against motor stall is
  superseded: the ceiling is the gearbox and roughly a third of the motor-derived number, so
  [009.1 Test 4.3](specs/009.1-Performance-Characterization-Protocol.md#test-43-rated-payload) is bounded
  at **1.0 kg** with that bound added as a stop condition, and
  [009.2](specs/009.2-Test-Build-Manifest.md)'s Stage 2 gate reads the drive's axial stack-up rather than
  end-cap stand-off. **Nothing dimensional moves on the robot**: no cut length, part dimension, link length
  or L4 value changes, and the 0.4665 mm by which the spigot axis sits off the tube's is unchanged. What is
  withdrawn is the span — `robot_assembly.scad` draws no void,
  [C-505](specs/007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075)'s 283.5 mm alternative
  cut and [004](specs/004-Mechanical-Architecture.md#differential-interface)'s reading that the
  differential centre lands on the J5 station both go with it, and
  [009.2](specs/009.2-Test-Build-Manifest.md) loses a gate:
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework) is the only authoring work the build now
  waits on. **A glue rig printed before this change is 2.000 mm long** and is not the tool
  [008.6](specs/008-Assembly.md#0086-differential) calls for; the as-exported mesh is kept under
  `Reference/superseded/`. Two [008.6](specs/008-Assembly.md#0086-differential) steps are corrected — step
  11 sent the 25 mm strakes to the Split Gear Bottom, which carries no slot, and step 23 left the Diff
  Keeper butted on the Split Gear with no room for the stack it retains — and `ROD_TOP` in
  `diff_assembly.scad` moves 1.5 mm with the End Pulley on it.
  **A `720-001` mesh rendered before this change carries the Ø0.2 wall holes**, the flag having defaulted
  on; re-render it before slicing. This closes the wall-hole question
  [CR-3A7](#cr-3a7-differential-detail-design-authored-as-parametric-openscad) left open.
- **Note:** *What made the composition renderable.* Three unrelated defects stopped a full render and each
  was cleared on its own terms. Exported meshes are not always surfaces CGAL can walk, so
  `render-meshes.rs` now puts each one through `scadmesh` as it is written — `settle` writes the mesh as
  OpenSCAD's own importer will read it, `repair` fills the gaps that reveals, and `pinch` opens any edge or
  vertex the surface still touches itself at — and stops on a part that fails, so the cache is renderable
  or there is no cache. `420-001_EndArmHub.stl` was not a closed 2-manifold at all, three of its four
  Ø3.000 holes being tangent to its Ø27.500 bore, and is corrected in place by `pinch`: 6 triangles added,
  no existing vertex moved, volume four parts in ten million larger. And surfaces the design has touching
  were drawn touching, which CGAL cannot union, so `diff_params.scad` defines `DRAW_JOINT = 0.001` mm and
  owns what it is for; the stand-ins are illustrations rather than part models and no seat, bore or part
  dimension derives from it. *Why the arm was drawn before it was landed.* The differential was first left
  out of the composition, then drawn in every direction its J4 axis could take, rather than placed on a
  reading — [003 §DH model](specs/003-Kinematics.md#denavithartenberg-model) put that axis across the arm
  and [004](specs/004-Mechanical-Architecture.md#differential-interface) fitted Body A to the gripper
  covers by a radius that bounds two perpendicular directions at once. Drawing it either way would have
  adopted an answer silently. The mating bore is what decided it — a belt passage is not a feature a tool
  arm repeats — and 004's gripper-cover argument is withdrawn there along with the four readings it
  produced. *Sizing.* Link 2 carries 2.520 kg of the robot's 4.79 kg of moving mass and its centre of mass
  acts 62 mm *behind* the J2 axis, so the unloaded arm needs about a twentieth of the specified motor's
  holding torque: motor sizing on this robot is set by payload and dynamics, not by holding its own weight
  up. *The drawing's silence.* The body-length tolerance
  [`XB1-AS-C-32.pdf`](Hardware/Reference/XB1-AS-C-32.pdf) was consulted for is not on it — the drawing
  fixes the component set internally and says nothing about how far its mating parts may sit from nominal —
  so the band is an assembly stack-up taken up on the Stator Holder all-thread, which
  [009.2](specs/009.2-Test-Build-Manifest.md) Stage 2 records.

### CR-3A18: Wrist pulleys re-cut to the specified tooth counts

- **Affects:** [004 §Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface),
  [007 §7.6](specs/007-Bill-of-Materials.md#0076-differential),
  [007 §7.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub),
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys),
  [007.2](specs/007.2-Printed-Parts.md#printed-parts),
  [008 §8.6](specs/008-Assembly.md#0086-differential), [008 §8.9](specs/008-Assembly.md#0089-belts),
  [DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio),
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework),
  [009.1](specs/009.1-Performance-Characterization-Protocol.md),
  [009.2](specs/009.2-Test-Build-Manifest.md),
  `Hardware/Models/gt2_pulley.scad` (new), `Hardware/Models/robot_assembly.scad`,
  `Hardware/Models/400-EndArm/` (`external_pulley.scad`, `430-001_ExternalOuterPulley.scad`,
  `430-002_ExternalInnerPulley.scad`, all new; both meshes moved to `Reference/meshes/400-EndArm/`),
  `Hardware/Models/700-Differential/` (`720-004_DiffShaftPulley.scad` new; `diff_params.scad`,
  `720-001_DiffGearShaft.scad`, `720-003_DiffEndPulley.scad`, `730-001_DiffBodyA.scad`,
  `diff_assembly.scad`, `render-meshes.rs`, `render-all.rs`), `Hardware/Models/README.md`,
  `Hardware/Models/PART-INDEX.md`, `Hardware/Models/MANIFEST.csv`.
- **Was:** The model set carried the previous version's counts — 90T External pulleys and 40T
  differential inputs, netting 5.625:1 against an `AxisCal` of 86400 — so a wrist printed from it scaled
  every commanded J4/J5 angle by 2.4. The External pulleys existed only as meshes, and `diff_params.scad`
  held one measured 40T tooth ring.
- **Now:** `config="revised"` builds 108T External pulleys, an 80T Diff End Pulley, and a new 80T ring,
  `#720-004` Diff Shaft Pulley, keyed on the Diff Gear Shaft's 40T band; Diff Body A's pulley chamber is
  opened to clear them, widening it from 60.0 to 63.0 mm, and its M3 screws move outboard of the ring.
  Every printed GT2 ring derives from `gt2_pulley.scad`. `render-all.rs` counts the revised teeth on the
  rendered meshes, checks the assembly's placing extents against the renders, and requires Diff Body A
  and `#720-004` not to intersect; `robot_assembly.scad` asserts Diff Body A inside the forearm skin.
  `config="previous"` and its `dist` gates are unchanged.
- **Driver:** Realize [CR-3A8](#cr-3a8-wrist-tooth-count-decomposition-design-status-consolidated-into-009)'s
  decomposition so the printed wrist matches `AxisCal`.
- **Status:** `[Specified]` — DC-12 is closed. The External pulleys' clearance at the elbow is not placed
  by any file in the repository and is confirmed on the first build with the belt lengths.
- **Re-derive:** Print every wrist pulley and Diff Body A from `config="revised"`; a `config="previous"`
  print does not match `AxisCal`. [008.6](specs/008-Assembly.md#0086-differential) step 13 now sets
  `#720-004` in Body A before the shaft enters it. [009.2](specs/009.2-Test-Build-Manifest.md) has no
  authoring gate left on the wrist.

### CR-3A19: L1 specified from the base stack; the doubled clamp withdrawn; 6810s allocated to their seats

- **Affects:** [001 §5](specs/001-Overview.md#5-design-lineage), REQ-STR-4 in
  [002](specs/002-Requirements.md), [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [004 §Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate),
  [004 §Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [006 §Firmware defaults](specs/006-Firmware-and-Calibration.md#firmware-defaults-defaultsmake_ins),
  007 [§7.2](specs/007-Bill-of-Materials.md#0072-base),
  [§7.3](specs/007-Bill-of-Materials.md#0073-harmonic-drive-motors),
  [§7.4](specs/007-Bill-of-Materials.md#0074-main-pivot),
  [§7.8](specs/007-Bill-of-Materials.md#0078-external-gear),
  [§7.9](specs/007-Bill-of-Materials.md#0079-external-gear-mount--differential-motors) and
  [aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  007.1 [C-101](specs/007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step),
  [C-201](specs/007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set),
  [§4](specs/007.1-Parts-Catalog.md#4-bearings), [§6](specs/007.1-Parts-Catalog.md#6-fasteners) and
  [§Corrections](specs/007.1-Parts-Catalog.md#corrections-to-007),
  007.2 [§Totals](specs/007.2-Printed-Parts.md#totals) and
  [§Print fits](specs/007.2-Printed-Parts.md#print-fits) (new),
  008 [.2](specs/008-Assembly.md#0082-base), [.3](specs/008-Assembly.md#0083-harmonic-drive-motors),
  [.4](specs/008-Assembly.md#0084-main-pivot), [.5](specs/008-Assembly.md#0085-arm-body),
  [.7](specs/008-Assembly.md#0087-end-arm-hub) and [.8](specs/008-Assembly.md#0088-external-gear),
  [009](specs/009-Design-Completion.md),
  009.1 [§3.1](specs/009.1-Performance-Characterization-Protocol.md#test-31-mounting-face-to-j2-axis) and
  [§3.3](specs/009.1-Performance-Characterization-Protocol.md#test-33-j3-drive-stack) (new),
  [009.2](specs/009.2-Test-Build-Manifest.md), [010](specs/010-Versioning.md).
  Under `Hardware/Models/`: `robot_assembly.scad`, `print_fit.scad` (new), `render-check/` (new),
  `README.md`, `PART-INDEX.md`, `MANIFEST.csv`; `100-Base/110-002_BaseStatorHolder.scad` (new);
  `200-ArmBody/200-002_PivotStatorHolder.scad` (new); `400-EndArm/`'s External pulleys; `500-ExternalGear/`
  (`exgear_assembly.scad`, `exgear_assembly.view.json`, `511-001_ExGearMotorEndCap.scad` and
  `511-002_ExGearStatorHolder.scad`, all new; `510-001_ExternalGear.stl`, pinched); `600-StrainWave/`
  (`630-005_FlexSplineAttach.scad`, `630-006_FlexSplineCap.scad` and `c201_spline_seat.scad`, all new);
  `700-Differential/` (every part file, `diff_params.scad`, `diff_assembly.scad`, `diff_bevel.scad` and
  `render-meshes.rs`; `parts.json` and `diff_assembly.view.json`, new); `render-all.rs` in `100-Base`,
  `200-ArmBody`, `500-ExternalGear` and `600-StrainWave` (new) and in `700-Differential`;
  `950-Tooling/fit_coupon.scad` (new); the six meshes the new sources replace, moved to `Reference/meshes/`.
- **Amends:** [CR-3A2](#cr-3a2-bolted-base-and-doubled-base-clamp) (the doubled clamp; the bolted base
  stands),
  [CR-3A9](#cr-3a9-base-mounting-plate-specified-two-link-datums-withdrawn-two-model-mirrors-replaced)
  ("doubled clamp resolved from geometry": the 97.000 mm shoulder, the Base Long bottoming on nothing, the
  15.000 mm rise, and the clamp-screw and M3 nut counts of 2 and 45),
  [CR-3A12](#cr-3a12-l4-specified-along-the-arm-the-dh-d-corroboration-withdrawn) (L1's `[TBD]` status),
  [CR-3A6](#cr-3a6-parts-catalog-and-printed-parts-list-added-bom-made-orderable) (its 6810 correction from
  7 to 8).
- **Was:**
  - **Base.** L1 = 235.20 mm on the authority of `Firmware/Defaults.make_ins`, against two 15.000 mm clamps
    on a 97.000 mm shoulder that was held to set the Base Long's height. The CAD's single-clamp chain put
    J2 at 231.200 mm and the doubled stack at 246.200 mm, neither of them L1, and DC-13 waited on a
    first-build measurement of height and clamp count together.
  - **6810s.** 7.2 listed two, "one per Base row", and C-401 totalled 8. 008.7 step 1 put a 6810 in each
    Axis Intersection half, against 7.7's two 6807s, and no step in 008 consumed 7.9's. J1's and J2's far
    6810 was pushed off its shoulder on assembly and tapped back (008.4 step 9c, 008.5 step 2), and J3's
    was pressed "~38 mm" with the same instruction (008.8 step 5).
  - **Strain-wave adapters.** #511-001, #630-005, #630-006 and the three Stator Holders (#110-002,
    #200-002, #511-002) were the HD set's meshes. C-201's table gave the circular spline 6 × Ø4.5 holes on
    Ø44 and the Attach 6 × Ø3.5, and [DC-1](specs/009-Design-Completion.md#strain-wave-component-set) was
    closed on the holders and the Attach matching the drawing. Each holder took 4 M2 × 16 mm bolts, and
    the spline 2 M3 × 12 mm bolts (008.4 steps 10–11, 008.5 steps 4–5).
  - **Fits.** Every printed part was drawn line to line against its mates, which a printed part, slightly
    oversize, does not go together on. The External Gear's mesh touched itself on one ring, so CGAL
    refused it in any boolean.
  - **Differential.** `diff_params.scad` defaulted to `config="previous"`, so a file opened or rendered
    without `-D` showed the reference parts. The Diff Gear Axle's Ø9 boss ran 1.84 mm into the Diff Gear
    Shaft's front MR128, and its rod bore was a slip fit that left 0.35 mm of wall. Diff Body B overlapped
    the toes of the three bevel crowns that turn in it, and `diff_assembly.scad` recorded those overlaps
    rather than designing them out. The shaft's Ø19 shoulder ran 0.17 mm into Body B's rear 6703, and the
    Split Gear Bottom's crown-bore shoulder 0.42 mm into the column 6703. Four shoulders that locate a
    bearing by its outer race bore on its inner race as well: Body A's Ø26 under the 6705, the Split Gear
    Bottom's Ø18 under the column 6703, and each Split Gear half's Ø8.5 under its MR128. The 6703 between
    the Split Gear's halves was drawn on the Top's pocket floor, across both races.
- **Now:** Each part's geometry is stated in its file's header; this entry records the decisions and the
  evidence for them.
  - **L1 = 231.500 mm, the printed stack**
    ([004 § Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate)), **and the
    clamp is not in it.** Sectioning the CAD bodies shows the Base Long and the Base Mount Bottom sharing
    material over r 33–36 mm at 98.000 mm, so the Base Long bottoms on the mount. The clamp seats on its own
    shoulder below; its Ø74.500 bore equals the outer face radius of the strakes it squeezes. The CAD
    chain's 231.200 mm is 0.300 mm short because its Base Long body is the earlier, 95.700 mm revision.
  - **The spigot takes one clamp; the doubled clamp is withdrawn.** A second would ride on the first and
    lift the Base Long 14.000 mm off its seat, to no stop. The HD build notes list one clamp, one
    M3 × 20 mm bolt and one M3 nut. The wiki's `Dynamics.md` lists a "double base clamp" among the features
    "specific to the Dexter HDI that was measured": a deviation on that unit, not the design. The bolt
    runs across the clamp's split into a hex pocket for the nut (the build notes' "M3 Washer" there is a
    slip); the ±35.540 mm holes are six axial Ø3.5 mm holes in the Base Long, not clamp-bolt holes.
  - **The firmware's 235.20 mm is superseded.** No seated stack of these parts reproduces it, nor does the
    doubled-clamp unit, whose second clamp has no stop. HDI-007010's J1 `d` = 250.101 mm, 14.9 mm above
    it, fits that unit having carried a second clamp, but is not a reading of L1
    ([003](specs/003-Kinematics.md#denavithartenberg-model)).
  - **The robot takes seven 6810s** ([C-401](specs/007.1-Parts-Catalog.md#4-bearings)). That is the
    figure CR-3A6 corrected from, reached by a different sum: CR-3A6's count took 7.3 once and 7.2 twice.
    Each seat decides its bearing:
    - The Base Long's upper bore, Ø65 × 7 mm flush with its top face, takes the Base Motor End Cap's
      bearing, which is 7.3's. Only the bearing in its lower bore is 7.2's: Ø65 for 35.5 mm onto a Ø60
      shoulder, the build notes' "about 1½″ down" seat, which sets no height. The build notes list three
      6810s for the Main Pivot: two end caps and one Base Long.
    - `#410-001`'s Axis Intersection seat is Ø47.000 × 7 mm, a 6807; the build notes' "2 - 6810
      Bearings" under the End Arm Hub is a slip that 008.7 inherited.
    - The `#520-002` Ex Gear Mount Top's Ø65.0 × 7 mm seat, bored from its underside, is the third support
      of J3's output, around the circular spline that turns with the Stator Holder and the External Gear.
      The build notes do not install it; the seat decides it.
  - **J3's stack closes on two revised prints.** Placed from its seats, J3's upper 6810 ran into the Flex
    Spline Attach's flare, and the drive stood higher on its motor than on its Stator Holder. `#511-001`
    deepens the motor seat; `#630-005` removes the flare and lowers the hub face by `hub_drop`.
    `exgear_assembly.scad` (new) places the group from the parts' own seats, computes the drop from
    `MOTOR_LEN`, and asserts and echoes the closure and every clearance. J1 and J2 print the same Attach
    at no drop: their far 6810, which sat 0.2 mm into the flare and was tapped back, now runs free on the
    land, retained by the #6 washers, and their all-thread nuts take up the drive's span.
  - **C-201 is seated to its drawing**
    ([C-201](specs/007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) owns the values and the
    meshes' mismatches). The three Stator Holders and the Flex Spline Cap are now OpenSCAD source whose
    `config="previous"` reproduces the mesh within 0.026 mm and 0.005 mm. In `config="revised"`, one
    shared seat, `c201_spline_seat.scad`, gives each holder a pilot for the spline's step and six M3
    screws into captive nuts, and the Attach and the Cap clamp the flexspline hub on its bore and holes
    before the Attach goes on the motor. The Ex Gear Stator Holder seats on its keys' end chamfers, 3 mm
    higher than first placed, where it cut the gear's bore.
  - **Every printed part's `config="revised"` draws its fits with print clearance** from one library,
    `print_fit.scad`, by the classes in [007.2 § Print fits](specs/007.2-Printed-Parts.md#print-fits).
    `config="previous"` draws none, so no dist gate moves. The fit coupon is a model, and the slicer's
    dimensional compensation goes to zero, since the clearances carry the machine's fit.
  - **The differential defaults to `config="revised"`**
    ([004](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5)), with `previous` selected by
    `-D`, and `parts.json` is its one part list. In `revised`:
    - Diff Body B stands the running clearance off the volume each of the three bevel crowns' teeth sweep,
      by moving each facing surface whole, so no cut leaves a ridge (`730-002_DiffBodyB.scad`, TOE
      CLEARANCE).
    - The Diff Gear Axle's boss, the spacer that 008.6 step 21's rod stops on, seats on the inner race of
      the Diff Gear Shaft's front MR128: the shaft's front journal is shorter by `front_drop()`, and Body
      B's front seat that much deeper. The boss body grows, and the rod bore becomes a press fit, so its wall goes
      from 0.35 to 1.15 mm (`720-002_DiffGearAxle.scad`).
    - Each bearing shoulder bears on one race: outer-race shoulders are bored to `shoulder_bore()`, and
      inner-race shoulders stop at the far faces `diff_params.scad` carries from Body B's seats.
  - **Every model group checks itself.** The shared `render-check` crate reads the clearances from
    `print_fit.scad` and probes each fit a part's header lists, in a `render-all.rs` per group. The 500
    script checks the Ex Gear Stator Holder by sections where its keys fit line to line; the 700 script
    requires Body B to render empty against its neighbours and against the three tooth zones grown to
    just under the running clearance. `510-001_ExternalGear.stl` is pinched so CGAL accepts it; the Models
    README records the pairs that still fail.
  - **The section view is reusable.** `scadmesh view` (openscad-tools) builds a section viewer for any
    viewable assembly from a sidecar whose numbers come from the assembly's echoes:
    `exgear_assembly.view.json` and `diff_assembly.view.json`, with label toggles (REQ-W-6 in
    openscad-tools).
- **Driver:** DC-13 could not be closed by a measurement whose outcome depended on how many clamps a
  builder fitted. A link length has to rest on positive stops that the parts define. A bearing row that no
  step consumes, or a step that consumes a bearing no row lists, is an order that arrives short or long at
  the bench. A bearing that is tapped back on every build, one that cannot reach its journal, a fit drawn
  with no room for a printed surface's error, and a gear that turns through the body around it are faults
  the printed parts must design out, not steps a builder repeats.
- **Status:** `[Specified]` — [DC-13](specs/009-Design-Completion.md#base-height-and-l1) is closed. The
  built height is confirmed under
  [DC-9](specs/009-Design-Completion.md#performance-characterization)'s base checklist. J3's stack closes
  in `exgear_assembly.scad`, whose asserts hold it for the measured motor length; the fit is confirmed on
  the first built J3 by
  [009.1 § 3.3](specs/009.1-Performance-Characterization-Protocol.md#test-33-j3-drive-stack). Both
  halves of C-201 are seated: the circular spline in all three holders, and the flexspline hub between
  the Attach and the Cap. [DC-1](specs/009-Design-Completion.md#strain-wave-component-set) stays closed.
- **Re-derive:**
  - **003, 004, 006** carry L1 = 231.50 mm. 004 takes the single clamp and the stack table and drops the
    Base open item; 006's `LinkLengths` block calls out the second deviation from the shipped file, which
    is not edited, per CR-3A12. The derived maximum reach does not include L1 and is unchanged.
  - **007, 007.1.** #100-001 goes to qty 1; M3 × 20 mm to 5, M3 × 12 mm to 34 and M3 nuts to 62, the last
    two with the spline's 6 screws and 6 nuts per joint in 7.3 and 7.8. C-401 carries 7 with its
    breakdown, and the corrections table loses its 6810 row and C-401 note. C-201's table takes the
    drawing's hole sets and ties each mating feature to its printed part, and its model-set check states
    both mismatches; C-101's body-length row says how each joint closes the drive. C-502 draws
    `#710-001`'s slots at the press clearance and points to the coupon.
  - **007.2, `PART-INDEX.md`** point the six new sources at their `.scad` files. 007.2 prints them from
    `config="revised"` and the differential from the default, counts 108 printed pieces (119 with
    tooling), adds § Print fits, and zeroes the slicer's compensation in the print profile.
  - **008.** 008.2 step 6 places the clamp's nut. 008.3 measures J3's motor before its Attach is printed,
    seats and clamps the hub before the Attach goes on the motor (steps 4–7), sets the wave generator's
    depth from the flex spline's mounting face (step 10), and mounts each spline in its holder (step 12).
    008.4, 008.5 and 008.8 link that step instead of repeating it, so 008.4's later steps renumber to
    12–16 and 17, and 007.1's C-101 row, 008.2 and 009.1 cite them. 008.4 steps 4 and 9 name the end caps
    and seat both Base Long bearings, and step 17 installs one clamp. The tap-back steps go, and the
    washers of 008.4 step 9d and 008.5 step 3 retain the free-running inner race. 008.6 step 11 points to
    the coupon, 008.7 step 1 inserts 6807s, 008.8 step 8 seats the keys, and 008.8 step 13 presses the 7.9
    bearing into the Ex Gear Mount Top.
  - **009, 009.1, 009.2.** 009.1 § 3.1 measures from the plate's top face (the Base Mount Bottom's mounting
    face) and becomes a pass/fail confirmation of L1; § 3.3 confirms J3's closure on the built joint, and
    008.8, 009 and 009.2's Stage 4 point to it. 009's DC-11(d) row and 009.2's Stage 0 point to the coupon
    rather than state slot sizes. 009.2's Stage 2 gate loses J3 to Stage 4, whose draw list loses a
    repeated 007.9 line. Two restatements become links: 007.2's L3 rig paragraph to DC-11(h), and
    DC-11(h)'s spigot section to 004.
  - **Models.** `robot_assembly.scad` seats the Main Pivot on the printed Base Long and asserts that the
    stack sums to L1. `exgear_assembly.scad` draws the revised holder, the spline and the Cap from their
    sources. `diff_assembly.scad` takes the viewable shape and a `part` id per export, reads Body B's
    front seat from 720-001's `front_drop()` and `front_seat_floor()`, and asserts that the boss's tip is
    the front MR128's face; `diff_bevel.scad`'s `BEVEL_ZONE` and 720-001's `crown_zone()` state the tooth
    zones the gates grow. Each part's header lists its fits and classes, and `render-meshes.rs` builds in
    `config="revised"` unless told otherwise. The Models README recounts its parts and files and points to
    the `render-all.rs` files for the gates' figures.

### CR-3A20: Mesh-only printed parts converted to OpenSCAD

- **Affects:** [007.2](specs/007.2-Printed-Parts.md#printed-parts),
  [009 §Most of the robot is mesh-only](specs/009-Design-Completion.md#most-of-the-robot-is-mesh-only),
  [009 §Base height and L1](specs/009-Design-Completion.md#base-height-and-l1),
  [009 §Main Pivot placement](specs/009-Design-Completion.md#main-pivot-placement),
  [003 §Link lengths](specs/003-Kinematics.md#link-lengths),
  [004 § Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate),
  [006 §Firmware defaults](specs/006-Firmware-and-Calibration.md#firmware-defaults-defaultsmake_ins),
  007.1 [C-101](specs/007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step),
  [008.2](specs/008-Assembly.md#0082-base), [008.4](specs/008-Assembly.md#0084-main-pivot),
  [009.1](specs/009.1-Performance-Characterization-Protocol.md) and
  [009.2](specs/009.2-Test-Build-Manifest.md),
  [009 §Strain-wave drive spacing](specs/009-Design-Completion.md#strain-wave-drive-spacing),
  [008.3](specs/008-Assembly.md#0083-harmonic-drive-motors),
  007.1 [C-201](specs/007.1-Parts-Catalog.md#c-201--521-strain-wave-component-set) and
  [§6 Fasteners](specs/007.1-Parts-Catalog.md#6-fasteners),
  [007 §7.3](specs/007-Bill-of-Materials.md#0073-harmonic-drive-motors),
  [§7.8](specs/007-Bill-of-Materials.md#0078-external-gear) and
  [§7.11](specs/007-Bill-of-Materials.md#00711-tool-interface--gripper) with the aggregate quantities,
  [009 §Gripper design](specs/009-Design-Completion.md#gripper-design),
  `Hardware/Models/robot_assembly.scad`, `Hardware/Models/100-Base/base_assembly.scad`,
  `Hardware/Models/500-ExternalGear/exgear_assembly.scad`, `Hardware/Models/c101_motor.scad`,
  `Hardware/Models/README.md`, `Hardware/Models/PART-INDEX.md`,
  `Hardware/Models/MANIFEST.csv`, and each converted group below.
  - `Hardware/Models/100-Base/`: `100-001_BaseClamp.scad`, `100-002_BaseCodeDisc.scad`,
    `100-003_PivotSkirt.scad`, `110-001_BaseMountBottom.scad` with its generated floor table
    `110-001_BaseMountBottom_floor.scad`, `120-001_BaseLong.scad` with its generated rib table
    `120-001_BaseLong_rib.scad`, their `.view.json` sidecars, and the shared `base_dodecagon.scad` and
    `window_round.scad` (new); `110-002_BaseStatorHolder.scad` and its `render.json` checks. Their meshes moved
    to `Reference/meshes/100-Base/`.
  - `Hardware/Models/300-Pivot/`: `300-001_MainPivot.scad`, `300-002_PivotCodeDisk.scad`,
    `311-001_MotorEndCapBase.scad`, `312-001_MotorEndCapPivot.scad`, their `.view.json` sidecars,
    `render.json`, and the assembly `pivot_assembly.scad` with its `.view.json` and `.clash.json` (new).
    Their meshes moved to `Reference/meshes/300-Pivot/`.
  - `Hardware/Models/400-EndArm/`: `410-002_NewBeltPulley.scad`, `410-003_EndArmCodeDisk.scad`,
    `420-002_EndArmHubCap.scad`, `421-001_InternalOuterPulley.scad`, `421-002_InternalInnerPulley.scad`,
    `421-006_PulleySpacer.scad`, `410-001_AxisIntersectionHalf.scad`, `420-001_EndArmHub.scad`,
    `render.json`, and the assembly `endarm_assembly.scad` with its `.view.json` and `.clash.json` (new);
    `external_pulley.scad`, `430-001_ExternalOuterPulley.scad` and
    `430-002_ExternalInnerPulley.scad` (rewritten). Their meshes moved to `Reference/meshes/400-EndArm/`,
    including the four of `410-001`, `420-001`, `430-001` and `430-002`.
  - `Hardware/Models/500-ExternalGear/`: `510-001_ExternalGear.scad`,
    `520-001_ExGearMount.scad`, `520-002_ExGearMountTop.scad`, `520-003_ExGearNutHold.scad`, their
    `.view.json` sidecars and `render.json`; `exgear_assembly.scad` now `use`s every part of the group.
    Their meshes moved to `Reference/meshes/500-ExternalGear/`.
  - `Hardware/Models/800-Harness/`: `800-001_WireEntryLeft.scad`, `800-002_WireEntryRight.scad`,
    `800-003_MainPivotPlugA.scad`, `800-004_MainPivotPlugB.scad`,
    `800-005_FanBracket.scad`, `800-006_PCBBracket.scad`, `800-007_PCBSpacer.scad`,
    `810-001_6PinStrainReliefTop.scad`, `810-002_6PinStrainReliefBottom.scad`,
    `821_PhotointerrupterShroudBase_A.scad` and `_B.scad`, `822_PhotointerrupterShroudPivot_A.scad` and
    `_B.scad`, `823_PhotointerrupterShroudEndArm.scad`, `824_PhotointerrupterShroudAngle.scad`,
    `825_PhotointerrupterShroudRotate_A.scad` and `_B.scad`, their `.view.json` sidecars, the shared
    `strain_relief_comb.scad`, `photo_shroud.scad`, `shroud_base.scad`, `shroud_pivot.scad`,
    `photo_shroud_rotate.scad` and `render.json` (new). Their meshes moved to
    `Reference/meshes/800-Harness/`, the End Arm shroud's repaired in place (README § Known defects).
  - `Hardware/Models/print_fit.scad` (the tap class), `950-Tooling/fit_coupon.scad` (its M3 pilot),
    and `700-Differential/730-001_DiffBodyA.scad` (what its pin holes take).
  - `Hardware/Models/900-ToolInterface/`: `900-001_ToolInterfaceBody.scad`, `911-001_RollBody.scad`,
    `911-002_RollDriver.scad`, `912-001_SpanMount.scad`, `912-002_SpanDriver.scad`, their `.view.json`
    sidecars, `render.json`, and the assembly `tool_assembly.scad` with its `.view.json` and
    `.clash.json`, and the XL-320 placement model `Hardware/Models/c102_servo.scad` it shares with the
    gripper's assembly (new). Their meshes, STEPs and f3ds moved to `Reference/meshes/900-ToolInterface/`,
    where `900-001_ToolInterfaceBody.stl` (new) is the reference mesh tessellated from the STEP.
  - `Hardware/Models/920-ParallelGripper/` (new group): `920-001_StaticFinger.scad`,
    `920-002_DynamicFinger.scad`, `920-005_PinionGear.scad`, `920-006_PinionBearingExt.scad`, their
    `.view.json` sidecars, `render.json`, and the assembly `gripper_assembly.scad` with its `.view.json`
    and `.clash.json`. Their STEPs and f3ds moved to `Reference/meshes/920-ParallelGripper/` (the Pinion
    Gear's and Pinion Bearing EXT's from `900-ToolInterface/PinionGear.*` and `PinionGearExt.*`), where
    `920-001_StaticFinger.stl` (new) is the reference mesh exported from the glTF and the other three
    (new) are tessellated from their STEPs.
  - `Hardware/Models/930-ClawGripper/` (new group, designed rather than converted): every file, that is,
    `930-001` to `930-012` with their `.view.json` sidecars, `claw_params.scad`, `claw_gears.scad`,
    `render.json`, and the assemblies `claw2_assembly.scad` and `claw4_assembly.scad` with their `.view.json`
    and `.clash.json`. The legacy claw's meshes, published as `920-002_DynamicFinger.stl` and
    `920-003_FingerCap.stl`, moved to `Reference/superseded/` under their published numbers.
  - `Hardware/Models/900-ToolInterface/span_socket.scad` (new): the gripper's socket on the Span Mount,
    shared by the Static Finger and the Claw Body.
  - [007.1 §Fasteners](specs/007.1-Parts-Catalog.md#6-fasteners) (C-621, new),
    [007.2 §Not in the build list](specs/007.2-Printed-Parts.md#not-in-the-build-list),
    [008.11](specs/008-Assembly.md#00811-tool-interface--gripper) steps 26 and 46, and
    [008.11 §Claw gripper](specs/008-Assembly.md#claw-gripper-alternate).
  - `Hardware/Models/200-ArmBody/`: `200-001_ArmBody.scad`, `200-003_StatorBalancer.scad`, `200-006_CalibrationArrows.scad`,
    `210-001_IdlerPlug.scad`, `210-002_BeltDirectorPulley.scad`, `210-004_SmallBeltDirector.scad`,
    `210-005_LargeBeltDirector.scad`, their `.view.json` sidecars and `200-001_ArmBody.view.json`, the
    shared `arm_body_outline.scad` and `belt_director.scad` (new); `200-002_PivotStatorHolder.scad` and
    `render.json`. Their meshes moved to `Reference/meshes/200-ArmBody/`.
  - `Hardware/Models/600-StrainWave/`: `630-004_WaveGenCoupler.scad` and the `.view.json` sidecars of
    `630-004`, `630-005` and `630-006` (new); `render.json`'s `parts` list and `630-004`'s checks. Its
    mesh moved to `Reference/meshes/600-StrainWave/`.
  - `Hardware/Models/700-Differential/`: every part file, their `.view.json` sidecars (new),
    `diff_params.scad`, `diff_hardware.scad`, `diff_assembly.scad`, `diff_assembly.clash.json` (new) and
    `render.json`; `Reference/meshes/700-Differential/710-001_SplitGearTop.stl` and
    `710-002_SplitGearBottom.stl`, corrected in place.
  - `Hardware/Models/950-Tooling/`: `GlueRig_ArmBodyToEndArmHub_A.scad`, `_B.scad` and `_C.scad`,
    `GlueRig_ArmBodyToExGear.scad`, `GlueRig_EndArmHubToDiff_A.scad`, `GlueRig_EpoxyHolder.scad`,
    `GlueRig_EpoxyPlunger.scad`, `830-001_SolderJig6PinHolder.scad` and `830-002_SolderJigLEDRig.scad`,
    their `.view.json` sidecars where they have one, the shared `l2_rig_joint.scad`, `l3_rig_joint.scad` and
    `lead_groove.scad`, and `render.json` (new); `GlueRig_EndArmHubToDiff_B.scad`, rewritten. Their meshes
    moved to `Reference/meshes/950-Tooling/`.
  - `Hardware/Models/gt2_pulley.scad` gains a second tooth form, `gt2_teeth_rounded_2d`.
  - `Hardware/Models/end_cap_channel.scad` (new): the Motor End Caps' wire channel, motor pocket and
    lug root fillets, taken out of `500-ExternalGear/511-001_ExGearMotorEndCap.scad`. The bore's round
    now runs onto the channel's ceiling fillets as a ball that touches both surfaces, where it stood up
    to 0.1 mm off the fillet in a lip. The channel now runs on until it meets a lug or opens into the
    notch, and the lugs' root fillets run up onto its seat rounds, as both references have them; it
    stopped at the notch floor, leaving the fillets as a ledge under it. In `revised` the channel's
    sides are rounded into the bore, as its ceiling is, down to the seat, and #511-001's raised seat
    pockets the lugs' corner rounds as well as the motor's square.
  - `Hardware/Models/600-StrainWave/630-005_FlexSplineAttach.scad` and its `render.json` checks.
  - `Hardware/Models/600-StrainWave/c201_spline_seat.scad`: C-201's flexspline and wave-generator
    envelopes.
  - `Hardware/Models/render-check/` gains the `outline` check kind, which checks a profile across any
    axis, and renders on Manifold only (`lib.rs`, `config.rs`, `meshes.rs`, `kinds.rs` and their tests;
    [009.3 §Config](specs/009.3-Render-Program.md#config-grouprenderjson)). `100-Base/render.json` and
    `300-Pivot/render.json` carry the gates, probes and fits of the converted parts;
    `300-Pivot/render.json` is new.
  - `Hardware/Models/assembly-clash.rs`: Manifold only, and `--set NAME=VALUE` to check an assembly at
    several poses.
- **Amends:** [CR-3A19](#cr-3a19-l1-specified-from-the-base-stack-the-doubled-clamp-withdrawn-6810s-allocated-to-their-seats)
  (L1 = 231.50 mm, with the Base Long seated on the Base Mount Bottom).
- **Was:** Every printed part outside the differential, the wrist pulleys and the drive seats existed only
  as a mesh, so changing one meant re-deriving it. The base stack seated the Base Long directly on the Base
  Mount Bottom's top face, and L1 was 231.50 mm. Parts rendered on OpenSCAD 2021.01's CGAL, and a part
  opted into an OpenSCAD Nightly's Manifold engine with `"engine": "manifold"`. The claw was a legacy
  finger and Finger Cap whose fixed finger was not in the model set. The span XL-320's two M2 × 12 bolts
  went in from the Span Mount's face, their heads in its counterbores, and the Static Finger was held by
  its fits on the Span Mount alone.
- **Now:** Each converted part is a `.scad` with two configurations. `config="previous"` recreates the
  mesh and is gated on `scadmesh dist` at ±0.15 mm against it. `config="revised"` draws the part's print
  fits from `print_fit.scad`. Each part's header owns its measured dimensions and fit list, and a view
  sidecar names its features on the reference mesh and overlays the two renders on it.
  - **100-Base:** the Base Clamp (`#100-001`). Its bolt hole, nut trap and head counterbore take the slip
    clearance in `revised`. The reference's Ø74.500 bore cut 0.53 mm into each strake's outer corners,
    which a flat strake's face puts outside the spigot, and 0.05 mm into the spigot, so `revised` moves
    the whole ring outward until its bore clears the corners by the press clearance; the bolt flexes it
    onto them ([004 § Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate)).
    `robot_assembly.scad` draws the clamp from source.
  - **100-Base:** the Base Code Disc (`#100-002`), drawn as two 2D profiles and extruded. Each
    profile is gated on its own against the mesh's section (`scadmesh outline`) before the part's
    `dist` gate. Its bore takes the slip clearance on the Base Stator Holder's body in `revised`.
  - **100-Base:** the Pivot Skirt (`#100-003`), a region split:
    - the round skirt is one section extruded along its axis;
    - the octagonal frame is one profile swept along an open octagon path, which `outline_gate`
      checks across the flange;
    - the lug and its hood are each a 2D section extruded along its own leg.

    Its three screw holes take the slip clearance in `revised`. What its collar, slots and lug pocket
    mate with is not recorded, so they take none.
  - **100-Base:** the Base Mount Bottom (`#110-001`), a region split:
    - the tower and spigot are one revolved profile;
    - the flange is the arms' outline swept up with its round, and each gusset is a convex core grown
      by a ball, so its top edges are rolling-ball rounds;
    - the windows' rounds are lofted rolling-ball cutters;
    - the tower's floor is a measured surface, sampled from the mesh over half a 60° sector and
      mirrored, with exact cutters for every bore, counterbore and window through it.

    Its mounting holes take the slip clearance on the M6 screw's shank and head in `revised`, so 008.2
    no longer opens them at assembly
    ([004 § Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate)). `revised`
    also trims the twelve z 24.000 plateaus the mesh carries on the floor beside its hub holes.
    Its strake slots already clear the strakes, and its spigot is clamped. What its bores and hub holes
    mate with is not recorded; they take their fits once virtual assembly shows it. Its mesh is coarse
    (the tower's facets lie 0.226 inside the circle), so its `dist` gate is ±0.25.
    `robot_assembly.scad` draws it from source, and the `plate` check of `100-Base/render.json` reads its mesh from
    `Reference/meshes/100-Base/` to check the Base Mounting Plate's holes against.
  - **100-Base:** the Base Long (`#120-001`), built side by side:
    - one side of its rounded dodecagon is mirrored into a pair, and the pairs are patterned round
      the axis, each corner rounded by an edge mask;
    - each pair's two windows are elliptical prisms with lofted rolling-ball rounds on both faces;
    - its six ribs are lofted through sections measured from the mesh.

    Its bearing bores take the press clearance on the 6810s in `revised`, and the 28 mm the lower
    bearing is pushed through to its seat takes the slip clearance. Its strake slots and all-thread
    holes already clear what passes through them. Its outline is the Base Stator Holder's flange's,
    so both now take it from `base_dodecagon.scad`. Its windows' rounds and the Base Mount Bottom's
    share `window_round.scad`. 008.4 takes the lower bore's depth from its header (35.0 mm, not
    35.5). `robot_assembly.scad` draws it from source. It is the first part rendered with OpenSCAD's
    Manifold engine: OpenSCAD 2021.01's CGAL asserts on its windows' cuts and drops them
    ([Checking a group](Hardware/Models/README.md#checking-a-group)).
  - **100-Base:** the Base Stator Holder's flange is in the base stack. The base's virtual assembly
    (`base_assembly.scad`, checked by `assembly-clash.rs`) put the flange, which is the Base Long's own
    outline, across the joint where the Base Long seated on the Base Mount Bottom, with the all-thread
    ends in the Mount and the flange's rim in the Base Clamp. The holder now seats on the Mount's top
    face and the Base Long on its flange, which raises everything above by the flange's 4.000 mm:
    **L1 = 235.50 mm** ([004 § Base mounting plate](specs/004-Mechanical-Architecture.md#base-mounting-plate),
    [003 §Link lengths](specs/003-Kinematics.md#link-lengths)). The firmware file's 235.20 mm, which
    CR-3A19 found no seated stack to produce, is the CAD chain's 231.200 mm with the flange added. The
    stack fixes J1's holder, so J1's drive closes through it: the revised holder's flange stands
    further along its body, where a 48 mm motor closes the stack
    ([C-101](specs/007.1-Parts-Catalog.md#c-101--nema-17-stepper-09step)). The all-threads do not
    thread into the Mount: each rod's lower nut is captured in the flange's face.
  - **300-Pivot:** the Main Pivot (`#300-001`), a region split: the body is its outline swept with its
    top edges rounded, cut at the +X end by four chamfers, and its +X face rounded all round by the
    chamfered section swept to it; the J1 and J2 ends are one drum-and-windows pattern turned 45°, and
    the flange is a revolved profile. Where rounds and fillets meet, each is the rolling ball the
    reference was made with, lofted along its centre's path in the reference's order, and the rounds
    that fade out have their setbacks measured by angle. `revised` clears what the base assembly's
    clash check found it closer than its class to: the drum's underside stands the running clearance
    above the Base Code Disc, and the side faces, and the J1 drum with them, stand the slip clearance
    back from the Pivot Skirt's collar all the way up, but for a pad at each of the skirt's three
    screws, which is a seat. The disc's thickness and the collar's span come from the two parts' files.
    `base_assembly.scad` draws it from the `render.rs --meshes` build of its revised render and `robot_assembly.scad` from
    source. Its five side-hole nut traps take the same M3 nut and are drawn one size in both configs,
    although the reference's -135° trap is 0.2 mm larger. Its `previous` config passes the `dist` gate.
  - **300-Pivot:** the Base Motor End Cap (`#311-001`): its notched outline, with the bore and the motor
    holes, extruded full height; a cylinder cut above the land's foot for the step, and the motor's
    square cut below the seat for the lugs; then the wire channel, shared with the Ex Gear Motor End Cap,
    and the edges. Its lugs' corners, and the seat's edges at the three notches the channel does not
    open into, are rounded on a notch 0.15 mm narrower, and its root fillets are R0.5, as the reference
    has them. `revised` presses the land into the upper 6810 and the lugs onto the motor, trims
    the lugs' root fillets off the motor's square rear edge, which they stood on, and trims the seat
    back the press clearance off the motor's rear face, where the bore's round ran out on it. Its seat is at
    z -1.700, not the -1.766 `base_assembly.scad` placed the motor on, so the motor and J1's drive stand
    0.066 mm higher and the revised Base Stator Holder's flange rises 0.066 mm more.
    `base_assembly.scad` reads the seat and the land from the part's file and draws its revised render.
    It draws the 6810 envelopes at 360 facets, so their bore's chords stay within the clash check's
    facet slack of the land.
  - **300-Pivot:** the Pivot Code Disk (`#300-002`), drawn as two 2D profiles and extruded, as the Base
    Code Disc is, with the hub and each peg revolved. The windows' corners are rounded by an opening of
    the annulus between the spokes. Its bore takes the slip clearance on the Ø53 J2 drum in `revised`.
  - **300-Pivot:** the Pivot Motor End Cap (`#312-001`) is the Base Motor End Cap with two features
    changed: its outline's radius and the motor holes' counterbores. `312-001_MotorEndCapPivot.scad`
    includes `311-001_MotorEndCapBase.scad` and sets those two, so the fits and every shared feature have
    one source.
  - **300-Pivot:** the pivot's virtual assembly (`pivot_assembly.scad`, checked by `assembly-clash.rs`)
    places the Code Disk on the J2 drum, each Motor End Cap on its end with its 6810 and C-101, from the
    `render.rs --meshes` build. It found the Main Pivot's flange standing 0.01 mm proud of the +X face
    the disk's hub seats on, so the flange now ends on that face. The turns about J2 that no document
    fixes are tracked as [DC-16](specs/009-Design-Completion.md#main-pivot-placement). The Pivot cap was
    first turned to aim its wire channel straight at H2. That put its motor holes 6.2° off the pivot's H5,
    so it now takes the turn nearest H2 that lines them up.
  - **300-Pivot:** the Main Pivot's revised strake slots and nut traps are probed against their mates, as
    007.2 requires. The tight S1 slot on 180° fitted the C-501 strip line to line across its width, and
    the H6 traps stood 0.05 off the M3 nut where the slip fit needs 0.15. `revised` opens both to their
    fits. The slots and holes that the reference already draws wider keep their size, and probes hold them
    open. The Pivot Code Disk's 180 slits, six windows and bore are counted and measured on its render.
  - **400-EndArm:** the New Belt Pulley (`#410-002`), a region split into a revolved hub and a revolved web,
    with two 100T tooth rings of `gt2_pulley.scad`, four windows cut through the web and four pegs. Each
    window is one outline of arcs, because an opening of the flanks' lens rounded far past the tip.
  - **400-EndArm:** the End Arm Code Disk (`#410-003`), two constant sections extruded once each, as
    `#300-002`'s are, with a revolved hub. Each of its 157 slits is cut as the hull of its sections at the
    upper layer's two faces, since the slits are drafted. They are the gaps between bars of constant
    width, so each slit widens outward.
  - **400-EndArm:** the End Arm Hub Cap (`#420-002`), one 2D section extruded once, with one revolved
    cutter for the stepped bore. The section's two sizes of concave round are two closings: the wheel
    inside the ring by R3, then the whole by R1.15.
  - **400-EndArm:** the Internal Outer and Inner Pulleys (`#421-001`, `#421-002`) and the Pulley Spacer
    (`#421-006`), each a revolved meridional profile. The pulleys add a 40T tooth ring of `gt2_pulley.scad`
    and cut their nut slots and set-screw holes, or strake slots. Both pulleys and the New Belt Pulley carry
    `gt2_pulley.scad`'s rounded-tip GT2 form, not the plain one of the differential's pulleys; their
    sections fit it to a fraction of the plain form's miss. `421-002_InternalInnerPulley.dwg` is not a
    source: it is another revision, with five strake slots. The count stays 40T
    ([004 § Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5)),
    and `robot_assembly.scad` draws the two pulleys from source.
  - **400-EndArm:** the Axis Intersection Half (`#410-001`), plan sections extruded along Z, with two 45 deg
    faces cut by half-spaces and the channel's end a chamfered section extruded along Y. The 6807 pocket,
    the lip, the L2 half-channel and the four strake slots are cut through everything afterwards.
  - **400-EndArm:** the End Arm Hub (`#420-001`), three 2D layers extruded once each, with one revolved
    cutter for the 6703 seat and one YZ section for the tube's counterbore. Its reference is two
    overlapping bodies: the hub, and the spigot with an I-shaped stub inside the hub. The spigot's bore
    is therefore blind at the counterbore's floor. The dist gate holds it against
    `420-001_EndArmHub.bodies-unioned.stl` (new), the two bodies unioned beside the unchanged original,
    since no render can lie on surfaces inside a solid (`Hardware/Models/README.md` § Known defects says
    how it was made). `robot_assembly.scad` draws the hub from source with `use`.
  - **400-EndArm:** the External Outer and Inner Pulleys (`#430-001`, `#430-002`) and
    `external_pulley.scad` are rewritten as parametric parts: each is a revolved profile with the
    shared 90T band, three windows and its nut or strake slots. `previous` was the reference mesh
    imported unchanged and is now a recreation of it, gated against the mesh; `revised` keeps that body
    inside `R_CUT` and adds the 108T rim. The mesh imports and the slow minkowski hub fits are gone, the
    fits are drawn on the features, and the group's verify runs in seconds instead of about fifteen
    minutes.
  - **400-EndArm:** `400-EndArm/render.json` is new. It holds every part's checks, and the External
    pulleys' render, fits and 108T count jobs moved from `700-Differential/render.json`.
  - **400-EndArm:** `endarm_assembly.scad` places the group about J3 as 008.7 builds it, with its 6807,
    6703 and MR128 bearings split into races, the C-502 and C-503 strakes, the stainless tube, the rods
    and stubs of the L2 and L3 tubes; `assembly-clash.rs` checks it. What it found is fixed in the
    revised parts: the faces of `#410-002`, `#410-003` and `#421-001` that bear on an inner race are
    rebated clear of its shield; the floor of the Cap's (`#420-002`) MR128 pocket, which touched both
    races, is relieved under the inner one; the External Inner Pulley's (`#430-002`) counterbore takes the slip fit on
    the Internal Inner Pulley's journal; and the Pulley Spacer's (`#421-006`) hub is 0.45 shorter,
    because the stack from the Cap's MR128 to the hub's 6703 was that much too long with the 6703 on
    its seat. The manifest's exceptions give the reason for each place accepted as drawn. The assembly
    also showed that 008.7 fitted two MR128s too late to reach their seats; they now go in at step 10,
    the Internal Inner Pulley's rather than the Outer's, and steps 10–19 become 11–20
    ([DC-17](specs/009-Design-Completion.md#end-arm-bearing-order)).
    `robot_assembly.scad` now draws all ten parts in the frames this assembly gives them, so the
    Axis Intersection Halves and the code disk leave its UNPLACED list, and the Internal and External
    pulleys are turned end for end into the hub, where the CAD export had left them above it.
  - `c101_motor.scad` owns the C-101's body length as `c101_len()`, which the base, external gear and
    pivot assemblies read.
  - **500-ExternalGear:** the Nut Holders (`#520-003`, `#520-004`), drawn as two 2D profiles and
    extruded: the plate with the all-thread hole, and the nut trap above it. The reference held both
    holders, mirror images of each other, in one mesh. `520-003_ExGearNutHold.scad` is now the one source
    for both, and `holder` chooses A, B or both. Their curved face is the Ex Gear Mount's R38 bore.
    `revised` draws the slip fits on the M3 all-thread hole and the nut trap.
  - **500-ExternalGear:** the Ex Gear Mount Top (`#520-002`), a stack of 2D profiles, each extruded: the
    block under the plate with its rebate and pockets, and the plate with the seat's three steps. The
    block's face is the Ex Gear Mount's R38 bore. `revised` draws the press fit on the 6810's outer race in
    the Ø65 seat and the slip fit on the M3 all-threads. `exgear_assembly.scad` draws the part from its
    source, `ex_gear_mount_top("revised")`, and reads the seat from `mount_top_seat()`, where it imported
    the mesh.
  - **500-ExternalGear:** the External Gear (`#510-001`), a region split: one revolved profile for the
    body, the 100-tooth GT2 ring (`gt2_teeth_rounded_2d`) extruded on each band, a closed groove (G1)
    cut where the mesh was pinched, and the eight key slots. `revised` draws the press fits of the two
    6810s. The socket above the upper bearing keeps its size, because the Stator Holder draws that fit.
    `exgear_assembly.scad` draws the gear from its source, `external_gear("revised")`, and reads its seats
    from accessor functions such as `gear_lower_shoulder()`, where it imported the mesh. The
    `gear-fit-511-002` check in `render.json` reads the gear's mesh from `Reference/meshes/`.
  - **500-ExternalGear:** the Ex Gear Mount (`#520-001`), a region split: the floor, column, bridge and
    frame, each extruded from plan or side profiles. The front's S profile is turned about the bore's
    axis. Three blends are made by rolling a ball: an opening under the bridge, a closing at the lower
    plate, and a closing where the floor's tongue runs out into the column's side round on the slope, its
    side filleted R20 in plan into the round's line. `revised` draws the slip fits on the screws, the
    all-threads and the Nut Holder slots, and the press fits on the motors' pilots.
    `exgear_assembly.scad` draws the part from its source, `ex_gear_mount("revised")`, and reads `mount_boss_top()` and `mount_floor_top()`.
  - **500-ExternalGear:** `exgear_assembly.scad` now `use`s every part of the group. It draws the Nut
    Holders A and B in the Mount's slots, with an M3 nut in each trap. It draws the two M3 x 46
    all-threads with their locknuts on the Mount Top, and the four M3 x 10 screws up through the Mount's
    floor into the End Cap's nuts. It draws the revised Wave Gen Coupler (`#630-004`) and the six M2 x 16
    hub screws. Each 6810 is split into races. `exgear_assembly.clash.json` checks the whole stack with
    `assembly-clash.rs`, and its exceptions state their reasons: the seat rounds and the coupler's bore on
    the shaft. What the check found is fixed in `revised`:
    - the Mount's slot back wall stands slip off the holder's flat end;
    - the Mount Top's block, tab and rebate stand slip off the Mount's back blocks and column step;
    - the Mount Top's plate no longer reaches 0.27 mm into the back blocks;
    - the Mount Top's shoulder (B2) and the gear's bore (B3) stand the running clearance off the 6810
      inner races that turn past them;
    - the Nut Holders' trap floor is back at 1.2 mm.

    J3 takes its share of the coupler's spacing
    ([DC-19](specs/009-Design-Completion.md#strain-wave-drive-spacing)) as 1.0 mm motor-down and
    4.0 mm drive-up, the split every joint now takes, because the motor's Ø50.8 corners must stop above
    the lower 6810's Ø50 bore. The End Cap's seat rises 2.0 mm in all, and its nut traps deepen to 4.0 mm for M3 x 10
    screws, since an M3 x 12 would reach the motor. The Stator Holder seats the spline's flange on a boss
    that rises into the Mount Top 6810's bore, with no recess, and counterbores its spigot's end over the
    Attach's land. The End Cap screws' heads stand 1.0 mm below the floor (`endcap_screw_head_proud`),
    echoed for review. 007 §7.8 and 007.1 §6 move those four screws from C-610 to C-609.
  - **600-StrainWave:** C-201's flexspline cup is drawn to measurement: round at its closed end,
    tapering to the oval the wave generator holds it in at the teeth. The wave generator fills that
    oval at the flexspline's phase, and the circular spline's bore meets the teeth band's major axis.
    The Base Stator Holder's bore clears the cup by more than the running clearance, which the guessed
    Ø34.4 cup did not.
  - **600-StrainWave:** the revised Flex Spline Attach (`#630-005`) trims its lugs' root fillets off the
    motor's square front edge, which they stood on. The reference bore's Ø5.0 ridge, which gripped the
    motor's shaft line to line, goes with the shaft from the revised Attach
    ([DC-19](specs/009-Design-Completion.md#strain-wave-drive-spacing)).
  - **600-StrainWave:** the Wave Gen Coupler (`#630-004`) is two extruded 2D layers, the hex body and
    the keyed stub, each gated by `outline`, with the nut pockets cut as one section extruded across
    the axis. The reference's stub is a Cone Drive wave generator's Ø10 keyed input, which C-201's Ø6H7
    bore does not take; earlier readings took the key's 6.0 for a Ø6 band, and 007.1 is corrected. The
    revised render's solid Ø6 stub on the hex
    ([DC-18](specs/009-Design-Completion.md#wave-gen-coupler-stub)) left the coupler short of C-101's
    standard shaft, and is superseded by the reviewer's decision
    ([DC-19](specs/009-Design-Completion.md#strain-wave-drive-spacing)): the revised coupler is one
    round piece, gripping the shaft's flat with an M3 grub screw in a captured nut, and each J1/J2 drive
    stands further from its motor to take it. The revised Motor End Caps (`#311-001`, `#312-001`) seat the
    motor deeper; the Flex Spline Attach is thicker, opens its centre round the coupler with an access hole
    to the grub screw, and drops its spigot; the Flex Spline Cap's bore opens; the Base and Pivot Stator
    Holders (`#110-002`, `#200-002`) are shorter. `base_assembly.scad` draws the coupler and the six M2
    hub screws, which become M2 × 16, and the clash manifest puts the coupler and the wave generator on the
    shaft's side. 008.3 puts the coupler on the shaft before the Attach. J3's parts follow in 500. The bill
    follows in 007 §7.3 and §7.8 and 007.1 §6: the hub screws move from C-601 to C-602; the coupler's two
    M3 × 8 hex cap bolts (C-608, retired) become one M3 × 4 grub screw (C-618, new) and one M3 nut; and
    J3's four Attach screws, which §7.8 did not count, join C-610. At the stub's root the coupler's
    body rises to the stub as a cone and its shaft bore's end corner is rounded, for strength over the
    shaft's tip, and the assemblies draw its grub screw and nut.
  - **200-ArmBody:** the Stator Balancer (`#200-003`, an L section extruded), the Idler Plug
    (`#210-001`/`#210-003`, revolved), both Belt Directors (`#210-004`, `#210-005`, one revolved sleeve in
    `belt_director.scad` at two lengths), the Belt Director Pulley (`#210-002`, two flanges and a tooth
    ring, the ring gated by `outline`) and the Calibration Arrows (`#200-006`, a revolved hub and cup with
    the arm and post extruded, the arm's top edges chamfered). Their fits, and the pulley's teeth against
    the pulleys it routes between, wait for the arm body's virtual assembly, so `revised` draws none yet.
    The pulley's teeth are not the 40T pulleys' plain round groove but a narrower groove rounded into the
    tip, so `gt2_pulley.scad` carries both forms. The Pivot Stator Holder's flange is the Arm Body's own
    outline, so both take it from `arm_body_outline.scad`.
  - **200-ArmBody, the Arm Body (`#200-001`):** a region split in `200-001_ArmBody.scad`: the tube and ears,
    the boxes cut by the cone envelope, the windows, the encoder flap, the four lug columns as
    sandwiches of extruded plates and webs with one stepped hole each, the collar, and the cuts. D's
    fill and its fillets are balls rolled along each edge, each one smooth skin of its section at
    stations along the edge, the ball eased down round D's corner; the +Y ear has its R1 fillet onto
    the box's cone, which the -Y ear lacks in the reference. `revised` gives C the same fillets as D
    (its edge turning the corner onto the box's side as D's does), and both ears their fillet along
    the cone's edge with the tube, where `previous` keeps the cone under C's plate. The mesh held a zero-width slit between a plate and the tube, closed in place (README
    § Known defects). `dist` is held at 0.65 and not 0.15: three joins between the fillets stay 0.4
    to 0.47 off the mesh, where the CAD blends and a ball's path does not. `robot_assembly.scad`
    draws the part from the source.
  - **200-ArmBody, the solid revolves:** the dist gates of the Idler Plug and both Belt Directors failed
    once they moved off 2021.01 (**Render engine**, below). Each
    profile has an edge on the axis, which the snapshot revolves into zero-area facets that `dist`
    measures inside the part (README, "A revolve with an edge on the axis"). `belt_director.scad`'s
    `solid_revolve()` now draws those three parts and the Belt Director Cap, and the gates read 0.003,
    0.004 and 0.005 mm.
  - **700-Differential** was already `.scad`; it is brought to the same checks. Each part has a view
    sidecar. The Split Gear halves' references were two solids each, never united, and 710-002's also
    held a zero-thickness sheet; both are corrected in place (`Hardware/Models/README.md` § Known
    defects). Five parts are now gated on `dist` at ±0.15 mm: 710-001 to 710-004 and 720-003, with
    710-002's `previous` keeping its reference's off-axis wire bore. 710-001's `compare` check, which
    the united mesh's new seams defeat, is replaced by its `dist` gate. 720-001, 720-002
    and 730-002 stay on `compare`, and `render.json` says why. Diff Body A's four constant sections
    and the End Pulley's tooth band are gated by `outline`. The fits 007.2 requires and nothing
    probed are probed: the shaft's rear journal and MR128 seat, Body B's +X 6703 seat, the Shaft
    Pulley's spline bore, and the Code Disk's and Body A's wider holes.
  - **700-Differential:** the virtual assembly (`diff_assembly.scad`) is checked by
    `assembly-clash.rs`, each bearing drawn as its two rings and shield, which end where
    `diff_params.scad`'s race model puts them. Its pairwise `interference` checks, which the clash
    manifest covers, are gone; `keepout-730-002` stays, because it covers every turn of the gears. The
    check found running faces too close to parts that turn past them, and `revised` clears each: the
    shaft's three inner-race shoulders and the Diff Gear Axle's boss reached onto a shield, and are
    turned to `inner_shoulder_d()`; the MR128 shoulders stood 0.4 off the inner ring, so
    `shoulder_bore()` now also clears it; Body B's shaft lands stood 0.3 off the shaft, and the
    shaft's collar 0.25 above Body A's plate. The Split Gear Top's 6703 pocket, which narrowed at its
    mouth, is bored straight. The two halves' bonded joint, the brads, the Split Gear's assembly 6703,
    the thrust race on Body B's tube and the boss's chamfer by the MR128 shield are recorded as
    exceptions, each with its reason. The assembly now draws the three CF strakes, and the clash
    check covers them. Matched against the differential's assembly video, two of
    [008.6](specs/008-Assembly.md#0086-differential)'s steps are withdrawn
    ([DC-11(e)](specs/009-Design-Completion.md#procurement-data)). **The MR85 in the Diff Gear Axle's
    back** goes, with its [007.6](specs/007-Bill-of-Materials.md#0076-differential) row: the rod is
    epoxied flush with that face, and the End Pulley moves with it. **The second Diff Keeper** goes
    too, along with the keeper the steps snapped over the shaft end. The differential takes one
    keeper, and the other moves to [007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub) for the
    Front Panel. The steps after them are renumbered.
  - **800-Harness:** the Main Pivot Plug (`#800-003`, `#800-004`) is one turned profile cut to its
    half, with the wire pocket under the flange: a 45° gable at full width outside the spigot, only
    6.0 wide inside it. `800-003_MainPivotPlugA.scad` owns both halves; `800-004_MainPivotPlugB.scad`
    includes it, selects B and gains the radial wire channel. `revised` draws the spigot's slip fit in
    the Main Pivot's Ø14 H1 bore.
  - **800-Harness:** the Fan Bracket (`#800-005`) and the PCB Bracket (`#800-006`) are each a plan
    profile extruded, checked by `outline` gates; the Fan Bracket's aperture steps through a 45° taper
    to its lip, and `revised` opens the fan's 40 × 40 seat by the press fit. The reference glues the
    fan; `revised` instead drops the taper and lip and fills the seat's corners with flush triangular
    pads, through which four standard Ø5 × 10 flat-head fan screws
    ([C-619](specs/007.1-Parts-Catalog.md#6-fasteners), new), sunk in countersinks, cut their thread
    in the fan's holes ([C-716](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring)).
    `fan_hardware.scad` draws the fan and its screws as stand-ins, which the bracket's view shows in
    place, and the `render` check gains `defines` to export them. The
    unused MR85 in [007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub), which no step of
    [008.7](specs/008-Assembly.md#0087-end-arm-hub) fits, is dropped. The PCB Spacer
    (`#800-007`) is a tube. The brackets' M3 holes, which the screws thread themselves into, take a
    new fourth class in `print_fit.scad`, **tap**: a pilot drawn 0.20 per side under the screw, Ø2.6
    for M3 ([007.2 § Print fits](specs/007.2-Printed-Parts.md#print-fits)). The fit coupon gains an M3
    pilot to qualify it. The holes the reference already draws wider than their class are probed open.
  - **800-Harness:** the 6-pin strain reliefs (`#810-001`, `#810-002`) are a plate and a comb, whose
    section `strain_relief_comb.scad` owns for both; the Bottom adds its rails. They seat on each
    other and grip the wires, so no print fit applies and `revised` draws the reference.
  - **800-Harness:** the Wire Entry (`#800-001`, `#800-002`) is a saddle drawn in its own frame,
    turned 45° to the pipe, with the pipe's bore carried on into the saddle's bore by its own section
    in the saddle's back face. Its chamfer and the rounds at the channel's crease are lofted along their
    edges. `800-002_WireEntryRight.scad` includes the Left's source and mirrors it. The saddle's mate
    is open ([DC-14](specs/009-Design-Completion.md#power-inlet-mounting)), so no fit is drawn.
  - **800-Harness:** the photointerrupter shrouds are stacks of sections about their code disk's
    axis, with the emitter's and detector's bores cut through them as runs of sections (round, flanged,
    slit, keyed, coned) that `photo_shroud.scad` owns for every shroud. `revised` opens a bore drawn
    line to line on a T-1 package's body by the press fit; bores the reference draws wider, and the
    counterbores round the flanges, keep their size, and the #19 nails keep their drive fit. The Angle
    shroud's (`#824`) two pegs locate it in Diff Body A's Ø3.99 pin holes, and `revised` narrows them
    by the slip fit. The halves
    of each pair take what they share from one include (`shroud_base.scad`, `shroud_pivot.scad`,
    `photo_shroud_rotate.scad`).
  - **800-Harness:** the Rotate shroud's clip (`#825` A) clamps Diff Body B's Ø31 shell, and its flats
    meet that part's flats at y ±12.46; `revised` opens the clip's bore by the slip fit.
  - **800-Harness:** the End Arm shroud (`#823`) is a region split of a revolved half shell, its front
    skin, and the opto block lofted between its plans. The voids, the keyhole and the beam bores are
    cut from it. Its fillets are balls rolled along each edge. The mesh held a skin of the shell inside the
    block's pocket, cut away in place (README § Known defects). `dist` is held at 0.6 and not 0.15:
    the blends stand up to 0.58 off the mesh where the CAD's blend is not a ball's path. The beam
    bores already clear the T-1 packages, so `revised` draws no fit.
  - **950-Tooling:** the ten jigs are drawn as 2D layers, each extruded once and lapping `SEAM_LAP` into
    the next. The L2 rig's three parts share their joint outline (`l2_rig_joint.scad`), the L3 rig's two
    share their joint and span (`l3_rig_joint.scad`), and the solder jigs share their lead groove
    (`lead_groove.scad`). `GlueRig_EndArmHubToDiff_B` no longer imports the superseded mesh: it draws the
    corrected part directly and states the span once, as `L3_SPAN` (307.500). The superseded mesh stays in
    `Reference/superseded/` as the record of the part as shipped.
  - **950-Tooling, fits:** a rig meets the parts it holds as the robot's own mating parts do
    ([007.2](specs/007.2-Printed-Parts.md#tooling--span-gauges)). `config="revised"` draws the slip fit on
    the L2 rig's boss, collar and key, the Ex Gear rig's ring, keys and M3 holes, and the L3 rig's tab,
    rim and four tubes, which enter the End Arm Hub's peg holes as the New Belt Pulley's pegs do. It
    draws the press fit on the L3 rig's boss in its 6703 and on the L2 rig's ear slots, which are
    #410-001's strake slots, at their size and on their centres. The Epoxy Holder, the Epoxy Plunger and
    both solder jigs have no mate dimensions on record, so `revised` is `previous`. The survey corrects
    the L3 rig's B half, which has a Ø23.000 hole about the hub axis, not a boss.
  - **900-ToolInterface:** the Roll Driver (`#911-002`) is a stack of constant sections taken from its
    STEP, which is the same revision as the STL. `revised` presses its Ø17 shaft into the two 6703s,
    and sizes the bolt heads' counterbores at press, not slip, so that each keeps the reference's 0.50 of
    wall to the lower 6703's bore (slip would leave 0.40, narrower than one extrusion line), and its drive bosses at press in the roll XL-320's horn holes. The flange keeps the reference's thickness, because the roll
    XL-320's horn stands 0.3 under it. The
    Span Driver (`#912-002`) is a stack of sections with the spline end's round revolved; `revised`
    presses its spline bore and key slot onto the XL-320's output and opens the M2.6 bolt hole and counterbore
    to slip. Its STEP is a different revision (its head, key slot and counterbore differ), so the STL is
    the source. The Span Mount (`#912-001`) is a region split. Its STEP is a different
    revision (the underside ring is 1.5 deep where the STL's is 2.5), so the STL is the source. `revised`
    opens the strake slot to the C-502 strip's press fit, the reference's slot being 0.09 narrower than
    the strip, the bolt holes and washer pockets to slip, fills the servo bolts' counterbores
    (**Gripper mount**, below), presses the span XL-320's nubs in its rivet holes, short of their floors,
    and chamfers the base plate's round 0.3 on its top edge, so that the Pinion Gear's tips run past it at
    the running clearance. The Roll Body (`#911-001`) has only an STL,
    which is the source. It is a region split whose windows' and slot's rounds are lofted by
    `100-Base/window_round.scad`; `revised` presses the 6703s' seats and the roll XL-320's rim, and opens the bolt holes and
    counterbores to slip. The parallel gripper is the baseline
    ([DC-20](specs/009-Design-Completion.md#gripper-design)); the claw, published as the Dynamic Finger
    `#920-002` and Finger Cap `#920-003`, is retired and designed new (**930-ClawGripper**, below).
    The parallel gripper's moving parts had no mesh, so each is gated against its STEP tessellated by
    `scadmesh tessellate`. The Pinion Gear (`#920-005`) is a stack of sections with involute teeth and
    revolved chamfers; `revised` opens its drive slot, nut trap, bolt hole and key recess to slip, drops
    the 0.5 collar that slip would leave a 0.25 wall in, and chamfers the teeth's top corner 0.5 so that
    they run 0.5 clear of the Static Finger's hub slot. The Pinion Bearing EXT (`#920-006`) is a stack of
    sections; `revised` presses its journal into the MR128s, opens its bore and keyed nose to slip, and
    carries the dropped collar as a spacer at the nose's root. The Dynamic Finger (`#920-002`) is a
    region split of its STEP, with the slit the Static Finger's reference carries mirrored and closed in
    its own ([Known defects](Hardware/Models/README.md#known-defects)); `revised` opens the rail's faces
    that bear in the T-slot to slip and sets the rack's flanks back by the slip clearance, since both
    STEPs draw the mesh with no backlash. The Static Finger (`#920-001`) is a
    region split of its STEP. It had no mesh, so it is gated against the glTF body, with the 0.008 mm
    slit that body and the STEP both carry at the lug boss's root closed in place
    ([Known defects](Hardware/Models/README.md#known-defects)); `revised` presses the MR128 seats and the strake slot, opens the column socket and the
    plate slot to slip, and stands the plate slot off the span XL-320 at press. The Tool Interface Body (`#900-001`) is a region split of its STEP, whose lobe
    pockets' rims are rolled onto the top cone by a ball. It had no mesh either, so it is gated against
    its STEP tessellated by `scadmesh tessellate`; `revised` opens the M3 and M2 bolt holes and nut traps
    to slip and the servo pocket to press. `tool_assembly.scad` places the roll stack, the Span Mount
    and both XL-320s (`c102_servo.scad`), but not the body (its header gives why), each part by a
    feature it carries, with the roll bolts, washers, nuts and satin pins and the span servo's bolts;
    `920-ParallelGripper/gripper_assembly.scad` places the parallel gripper on it the same way, with its
    MR128s and its M3 bolt and nut. The revised parts that meet an XL-320 take its dimensions from `c102_servo.scad`, which no servo has
    yet been measured against, and the satin pins are trimmed flush with the Roll Driver's drive bosses
    (008.11 step 6). `assembly-clash.rs` passes the tool interface. The gripper fails only where the
    Span Driver's bore stands inside the span XL-320's case, which waits on measuring the servo's spline
    (`gripper_assembly.scad`'s header gives why). A `counts` check holds the Roll Body's seven windows, the Span Driver's 20 spline teeth, and the
    Pinion Gear's and the rack's 12 teeth each.
  - **930-ClawGripper:** the claw is designed: a pincer whose curved fingers swing equal and opposite,
    geared down 3.4:1 from the span XL-320, in a closed housing, in a 2-finger and a 4-finger build
    ([009 §The claw](specs/009-Design-Completion.md#the-claw)). Within the unreleased revision 3A,
    `#930-001` is the Claw Finger and `#930-002` the Claw Gear; `#930-003` Claw Body, `#930-004` Claw
    Pinion, `#930-005` Claw Cap, `#930-006` Claw Axle, `#930-007` Claw Follower Finger and `#930-008`
    Claw Finger Wall are new, and `#930-009` to `#930-012` are the 4-finger build's longer body, wall,
    axle and pinion, each drawn from the 2-finger part's source. The Claw Pinion takes the Span Driver's
    place on the servo's spline, drawing its spline end from `912-002_SpanDriver.scad`. C-621, the
    M3 × 16 mm set screw that pins the fingers and the Claw Gear, is new. `claw2_assembly.scad` and
    `claw4_assembly.scad` are checked closed, half open and fully open; they fail only where the
    Span Driver's does, at the span XL-320's spline.
  - **Gripper mount:** the gripper's socket on the Span Mount is `span_socket.scad`, which the Static
    Finger and the Claw Body share. The span XL-320's two M2 × 12 bolts go in through the gripper's base
    (the socket's S4) and hold the base, the Span Mount and the servo together, so the base needs no
    fastener of its own. The Static Finger's base is squared and its floor lowered to cover the bolts,
    and its hub's cylinder runs on round the whole circle as a guard over the Pinion Gear's teeth.
    008.11 steps 26 and 46 change to suit: the bolts stay in step 26 for the wiring steps and move at
    step 46, with the span connector unplugged if its wires are in the way. The assemblies draw each set
    of fasteners as one part.
  - **Render engine:** every part and check renders on one OpenSCAD development snapshot's Manifold
    engine, found through `$OPENSCAD`; CGAL is retired, and `render.json` refuses an `engine` field.
    Manifold reads a hand-built solid's winding and keeps a shared face as a wall, where CGAL forgave
    both, so the parts were fixed rather than excused:
    - two hand-built solids were inside out, `110-001`'s floor (`floor_body()`) and the end caps' side
      blend (`end_cap_channel.scad`, `side_blend()`), and are now wound outward; `311-001` and
      `511-001` pass their dist gates at 0.149 and 0.119 mm, as on CGAL;
    - `110-001`'s flange was cut on the tower's own facets, so its inner face lay on the tower's face.
      The arms now reach `FLANGE_LAP` inside the tower (its comment gives the figures): dist 0.220 mm
      against 0.25;
    - `100-003`'s L1 and L2, and L3's two parts, each met on the plane where L2 starts. L1 and L3's
      part in it now run `SEAM_LAP` past the plane (its comment gives the figures): dist 0.045 mm
      against 0.15;
    - `710-001`'s Manifold render is CGAL's surface with fewer triangles, so its miss was `compare`
      reading vertex rings in the reference's tooth toes that only CGAL's tessellation had matched. The
      clone check now ignores those rings (its note gives the figures) and reads 0.058 mm.

    `Hardware/Models/README.md` (*A shared face is not a join*) owns the rule these fixes follow.
- **Driver:** [009 §Most of the robot is mesh-only](specs/009-Design-Completion.md#most-of-the-robot-is-mesh-only).
  Manifold, because BOSL2's `fillet()`, `join_prism()`, `offset_sweep()` and `minkowski`-based rounding
  are slow on CGAL, and CGAL asserts on the tangent cutters a fillet makes; one engine, so that no part
  drifts onto one the gates no longer exercise. The claw, for parts the parallel gripper's jaws do not
  suit, with both fingers in the model set. The gripper mount, because the span servo's two bolts were
  already there.
- **Status:** `[Specified]`. Every mesh-only printed part is converted. The Span Driver's and the Claw
  Pinion's seat on the span XL-320's spline stays open until a servo is measured
  ([DC-21](specs/009-Design-Completion.md#span-xl-320-spline-seat)).
- **Re-derive:** Install a development snapshot as `Hardware/Models/README.md` describes, then run
  `rust-script --force render.rs all --verify` once, so that `render.rs` is rebuilt against the crate,
  and `cargo test` in `render-check/`. Run `render.rs <group> --verify` after editing a part, and
  `assembly-clash.rs` on each `.clash.json`, with `--set OPEN=<value>` at closed, half open and fully
  open for the gripper assemblies. Print each converted part from `config="revised"`.

### CR-3A21: Bonded joints replaced with fasteners

- **Affects:** [004 § Materials and construction methods](specs/004-Mechanical-Architecture.md#materials-and-construction-methods),
  [004.1](specs/004.1-Joints.md) (new),
  [specs/README.md § Document ownership](specs/README.md#document-ownership),
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints);
  B3: [007 § 007.11](specs/007-Bill-of-Materials.md#00711-tool-interface--gripper),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners) and [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling),
  [007.2](specs/007.2-Printed-Parts.md), [008.5](specs/008-Assembly.md#0085-arm-body) step 7,
  [008.11](specs/008-Assembly.md#00811-tool-interface--gripper),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md); the parts `belt_director.scad`
  (`#210-001`, `#210-004`, `#210-005`), `#900-001`, `#911-001`, `#911-002`, `#912-001`, `#912-004` Strake
  Pad (new), `#920-001`, `#920-002`, `#920-005`, `grip_tube.scad` (new), `#930-001` to `#930-003`,
  `#930-005` to `#930-007`, `#930-009` to `#930-011` and `claw_params.scad`, and the tool, gripper and
  claw assemblies;
  B2: [007 § 007.2](specs/007-Bill-of-Materials.md#0072-base) and [§ 007.4](specs/007-Bill-of-Materials.md#0074-main-pivot),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock) and [§6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [007.2](specs/007.2-Printed-Parts.md), [008.2](specs/008-Assembly.md#0082-base),
  [008.4](specs/008-Assembly.md#0084-main-pivot), [008.5](specs/008-Assembly.md#0085-arm-body),
  [009 § Main Pivot placement](specs/009-Design-Completion.md#main-pivot-placement),
  [009.1 § 3.4](specs/009.1-Performance-Characterization-Protocol.md#test-34-j1-and-j2-lost-motion),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md); the parts `#120-001`, `#300-001`,
  `#300-002`, `#300-005` Motor Band (new), `#300-006` strake (new), `#311-001`, `#312-001`,
  `c101_motor.scad`, `pivot_hardware.scad` (new) and `long_hardware.scad` (new), and the base and pivot
  assemblies;
  B1: [004 § Main Pivot and Arm Body](specs/004-Mechanical-Architecture.md#main-pivot-j2-and-arm-body-j3-support--l2)
  and [§ End Arm Hub](specs/004-Mechanical-Architecture.md#end-arm-hub-j3j4-region),
  [007 § 007.1](specs/007-Bill-of-Materials.md#0071-span-gauges), [§ 007.5](specs/007-Bill-of-Materials.md#0075-arm-body),
  [§ 007.6](specs/007-Bill-of-Materials.md#0076-differential), [§ 007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub),
  [§ 007.9](specs/007-Bill-of-Materials.md#0079-external-gear-mount--differential-motors),
  [§ 007.10](specs/007-Bill-of-Materials.md#00710-wire-harness) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock), [§6](specs/007.1-Parts-Catalog.md#6-fasteners)
  and [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling),
  [007.2](specs/007.2-Printed-Parts.md), [008.1](specs/008-Assembly.md#0081-tube-spans) (renamed from Glue
  Rig Assembly), [008.10](specs/008-Assembly.md#00810-wire-harness) step 5,
  [009 § Link member lengths](specs/009-Design-Completion.md#link-member-lengths) and
  [§ Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [009.2](specs/009.2-Test-Build-Manifest.md), [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md)
  and [`Hardware/Models/README.md`](Hardware/Models/README.md); the parts `#200-007` L2 Tube Collar and
  `#200-008` Spacer Tube Collar (new) with `tube_collar.scad` (new), `#420-001`, `#420-004` L3 Pinch Pad
  (new), `#730-001`, `#730-003` L3 Lap Collar (new), `#800-006`, `SpanGauge_L2`, `SpanGauge_ExGear` and
  `SpanGauge_L3` with `span_gauge.scad` (new), the six span glue rigs (retired), and the arm body, end arm,
  differential and robot assemblies;
  B4: [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential), [§ 007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub)
  and [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §4](specs/007.1-Parts-Catalog.md#4-bearings), [§5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock)
  and [§6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.1](specs/008-Assembly.md#0081-tube-spans) step 5, [008.6](specs/008-Assembly.md#0086-differential)
  step 21, [008.7](specs/008-Assembly.md#0087-end-arm-hub),
  [009 § End Arm bearing order](specs/009-Design-Completion.md#end-arm-bearing-order) and
  [§ Fastened joints](specs/009-Design-Completion.md#fastened-joints); the parts `#410-001` (now an A/B
  pair), `#410-007` 6807 Shim (new), `#410-008` L2 Elbow Collar (new), `#420-001`, `#420-002`, `#421-001`,
  `#421-002`, `#430-001`, `#430-002` and `#430-003` Front Panel (new, then withdrawn), and the end arm and robot
  assemblies;
  B6: [007 § 007.8](specs/007-Bill-of-Materials.md#0078-external-gear),
  [§ 007.9](specs/007-Bill-of-Materials.md#0079-external-gear-mount--differential-motors) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys) and [§6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [007.2](specs/007.2-Printed-Parts.md), [008.1](specs/008-Assembly.md#0081-tube-spans) step 5,
  [008.8](specs/008-Assembly.md#0088-external-gear), [008.9](specs/008-Assembly.md#0089-belts),
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [009.1 § 3.3](specs/009.1-Performance-Characterization-Protocol.md#test-33-j3-drive-stack); the parts
  `#510-001`, `#511-001`, `#520-001`, `#200-008` (a second copy, on the Mount) and `#520-007` Ex Gear
  Tube Collar (authored, then withdrawn), and the external gear and
  robot assemblies;
  B5: [004.1](specs/004.1-Joints.md#differential-j4-j5) rows 22–28a,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock),
  [§6](specs/007.1-Parts-Catalog.md#6-fasteners) and [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling),
  [007.2](specs/007.2-Printed-Parts.md), [008.6](specs/008-Assembly.md#0086-differential) steps 4–21,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md) and
  [`Hardware/Models/README.md`](Hardware/Models/README.md); the parts `#710-001`, `#710-002`, `#710-003`,
  `#720-001` to `#720-004`, `#720-007` Diff Rod Collar (new), `#720-008` Diff Shaft Cap (new),
  `#730-002` and `diff_params.scad`, and the differential and robot assemblies;
  the differential on review: [004.1](specs/004.1-Joints.md#differential-j4-j5) rows 22 and 24–27,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock),
  [§6](specs/007.1-Parts-Catalog.md#6-fasteners) and [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling),
  [007.2](specs/007.2-Printed-Parts.md), [008 § General tools](specs/008-Assembly.md#general-tools-and-consumables),
  [008.6](specs/008-Assembly.md#0086-differential) steps 7–8, 11, 13, 16, 18–19 and 22,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md) and
  [`Hardware/Models/README.md`](Hardware/Models/README.md); `joints.scad` (cone and dog points,
  `set_screw_dimple`, `cone_wedge_seat`, `screw_nut_slot`), the parts `#710-001`, `#710-002`, `#710-004`,
  `#720-001` to `#720-004`, `#720-007`, `diff_params.scad` and `RodDrillJig` (new), and the differential
  and robot assemblies;
  the differential's sensors: [004 § Differential interface](specs/004-Mechanical-Architecture.md#differential-interface),
  [004.1](specs/004.1-Joints.md#differential-j4-j5) rows 28a–28c,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential), [§ 007.10](specs/007-Bill-of-Materials.md#00710-wire-harness) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.6](specs/008-Assembly.md#0086-differential) steps 23–24,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [009.1 § Test 1.3](specs/009.1-Performance-Characterization-Protocol.md#test-13-code-disks),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md) and
  [`Hardware/Models/README.md`](Hardware/Models/README.md); the parts `#730-001`, `#730-002`, `#710-004`,
  `#730-004` Diff Cover (new), `#824` and `#825` (withdrawn), `diff_params.scad`, and the differential and
  robot assemblies;
  close-out: [001](specs/001-Overview.md), [002](specs/002-Requirements.md) REQ-STR-1,
  [004 § Structural philosophy](specs/004-Mechanical-Architecture.md#structural-philosophy) and
  [§ Materials and construction methods](specs/004-Mechanical-Architecture.md#materials-and-construction-methods),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock) and
  [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling), [007.2](specs/007.2-Printed-Parts.md),
  [008 § Assembly order](specs/008-Assembly.md#assembly-order) and
  [§ General tools](specs/008-Assembly.md#general-tools-and-consumables),
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md) and
  [`Hardware/Models/README.md`](Hardware/Models/README.md); `GlueRig_EpoxyHolder` and
  `GlueRig_EpoxyPlunger` (retired), and the robot assembly;
  round 3: [004.1 § Joint policy](specs/004.1-Joints.md#joint-policy), rows 21
  ([§ Links L2 and L3](specs/004.1-Joints.md#links-l2-and-l3)), 26–27 and 28c
  ([§ Differential](specs/004.1-Joints.md#differential-j4-j5)),
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock) and
  [§6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.1](specs/008-Assembly.md#0081-tube-spans) steps 8–10,
  [008.6](specs/008-Assembly.md#0086-differential) steps 16, 18–19 and 24,
  [009 § Wrist pulley rework](specs/009-Design-Completion.md#wrist-pulley-rework) and
  [§ Fastened joints](specs/009-Design-Completion.md#fastened-joints),
  [009.2](specs/009.2-Test-Build-Manifest.md),
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md) and
  [`Hardware/Models/README.md`](Hardware/Models/README.md); the parts `#720-003`, `#720-007` (withdrawn),
  `#730-001`, `#730-002`, `#730-003` (withdrawn), `#730-004`, `diff_params.scad`, `RodDrillJig` and
  `SpanGauge_L3`, and the differential and robot assemblies;
  round 4: [004.1](specs/004.1-Joints.md#differential-j4-j5) row 28c,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.6](specs/008-Assembly.md#0086-differential) steps 12 and 24,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints); the parts `#730-002`,
  `#730-004` and `diff_params.scad`, and the differential assembly;
  round 5: [004.1](specs/004.1-Joints.md#differential-j4-j5) row 28c,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §5 and §6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.6](specs/008-Assembly.md#0086-differential) steps 16, 19 and 24,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints); the parts `#720-002`,
  `#730-004`, `diff_params.scad` and `RodDrillJig`, and the differential assembly;
  round 6: [004.1](specs/004.1-Joints.md#differential-j4-j5) rows 28c and 28d,
  [007 § 007.6](specs/007-Bill-of-Materials.md#0076-differential) and
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners), [007.2](specs/007.2-Printed-Parts.md),
  [008.6](specs/008-Assembly.md#0086-differential) step 24,
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints) and
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md); the parts `#730-002`, `#730-004`, `#730-005`
  (new) and `diff_params.scad`, and the differential assembly;
  round 7: [004.1](specs/004.1-Joints.md#differential-j4-j5) row 28c, [007.2](specs/007.2-Printed-Parts.md),
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints) and
  [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md); the part `#730-004`;
  round 8: the parts `#730-004` and `#730-002`, and `diff_params.scad`, which now holds Body B's wire bore for both;
  round 9: [004.1](specs/004.1-Joints.md#differential-j4-j5) row 28c, [007.2](specs/007.2-Printed-Parts.md),
  [009 § Fastened joints](specs/009-Design-Completion.md#fastened-joints), the part `#730-004` and the
  differential's clash check;
  the reviews of 2026-11-14 to 2026-11-20: [004.1 § Joint policy](specs/004.1-Joints.md#joint-policy),
  rows 12 and 29–29c ([§ Links L2 and L3](specs/004.1-Joints.md#links-l2-and-l3)) and 13a, 14 and 15
  ([§ Arm Body and End Arm](specs/004.1-Joints.md#arm-body-and-end-arm)),
  [005 § Boards](specs/005-Electronics-and-Control.md#boards),
  [007 § 007.5](specs/007-Bill-of-Materials.md#0075-arm-body), [§ 007.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub),
  [§ 007.8](specs/007-Bill-of-Materials.md#0078-external-gear), [§ 007.10](specs/007-Bill-of-Materials.md#00710-wire-harness),
  [§ Aggregate](specs/007-Bill-of-Materials.md#aggregate-hardware-quantities-whole-robot) and
  [§ Sourcing notes](specs/007-Bill-of-Materials.md#sourcing-notes),
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys) (its cut lengths, belt stock, loop joint and
  the joint's run, all new), [§4](specs/007.1-Parts-Catalog.md#4-bearings),
  [§5](specs/007.1-Parts-Catalog.md#5-structural-composites-and-metal-stock), [§6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [§7](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring) and [§8](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling),
  [007.2](specs/007.2-Printed-Parts.md), [008.5](specs/008-Assembly.md#0085-arm-body) steps 8–10,
  [008.7](specs/008-Assembly.md#0087-end-arm-hub) steps 2, 4, 9, 12, 15 and 17–19,
  [008.9](specs/008-Assembly.md#0089-belts), [008.10](specs/008-Assembly.md#00810-wire-harness) steps 5–12,
  [009 § Wrist reduction ratio](specs/009-Design-Completion.md#wrist-reduction-ratio) (reopened),
  [§ Wrist pulley rework](specs/009-Design-Completion.md#wrist-pulley-rework),
  [§ Performance characterization](specs/009-Design-Completion.md#performance-characterization),
  [§ Arm Body placement](specs/009-Design-Completion.md#arm-body-placement),
  [§ Fastened joints](specs/009-Design-Completion.md#fastened-joints) and
  [§ Encoder reader boards](specs/009-Design-Completion.md#encoder-reader-boards) (new, DC-23),
  [009.1 § Test 2.2](specs/009.1-Performance-Characterization-Protocol.md#test-22-belt-centre-distances),
  [009.2](specs/009.2-Test-Build-Manifest.md), [`Hardware/Models/PART-INDEX.md`](Hardware/Models/PART-INDEX.md)
  and [`Hardware/Models/README.md`](Hardware/Models/README.md); `encoder_tracks.scad` (new), the parts
  `#100-002`, `#200-001`, `#200-002`, `#210-003`, `#210-004`, `#210-005`, `belt_director.scad`,
  `arm_body_outline.scad`, `arm_body_plates.scad` (new), `#300-001`, `#300-002`, `pivot_hardware.scad`,
  `#410-001`, `#410-002`, `#410-003`, `#410-007` (renamed Bearing Shim), `#420-001`, `#420-002`, `#421-001`,
  `#421-002`, `#421-006`, `#430-002`, `#520-001`, `#710-004`, `#730-002`, `diff_params.scad`, `#800-005`,
  `#800-006`, `#821` A and B with `shroud_base.scad`, `#822` B with `shroud_pivot.scad`, `photo_reader.scad`
  (new) and `SpanGauge_L2`; the base, pivot, arm body, external gear, end arm, differential, tool,
  gripper, harness (new) and robot assemblies; and `tour.rs`.
- **Was:** 36 interfaces held by adhesive: 28 epoxy bonds (CF tubes in sockets, strakes in slots, motors
  in their end caps, end caps on the Main Pivot, the elbow halves, nuts in traps, pulleys on rods), 5
  cyanoacrylate and 3 hot glue. Tube lengths were set in glue rigs, and replacing a motor, bearing or link
  meant cutting the robot apart.
- **Now:** [004.1 § Joint policy](specs/004.1-Joints.md#joint-policy): every joint is fastened and
  serviceable. Captured nuts or heat-set inserts give loaded screws their thread; printed parts may thread
  together; tubes are held in clamp collars or threaded collet unions that absorb their cut length.
  [004.1 § Connection register](specs/004.1-Joints.md#connection-register) names every interface and its
  joint.

  **B3, the tool end and the belt directors** (register #13 and #30–#36b): every adhesive at the tool end
  and in the belt directors is gone. The Belt Director caps screw in, the satin pins are dropped, the claw's
  screws run into captured nuts instead of tap pilots, and silicone grip tubes replace the glued pads; the
  register rows name each joint. The roll bolts become countersunk so that the Roll Driver keeps its wall
  under its bearing, and the Pinion Gear takes a thin nut so that its bolt clears the Span Driver's.

  **The idler on review** (register #13a): the Belt Director Pulley turns on two MR85s, one seated in each
  end against a centre rib, instead of one. The Idler Plug is held at both ends by its M2 × 20 bolt and an
  M2 nut under the lower plate, and two printed Idler Spacers `#210-006` stop the inner races; their
  0.45 mm wall is the user's approved exception to the 1 mm minimum, since they carry only axial load. To
  fit the second bearing, column D's gap widens to 8.6 mm about the unchanged belt line: the lower plate
  is thinned from its inner face and the upper plate rises whole, and the plug's tube grows to 14.9 mm.

  **B2, the base and the Main Pivot** (register #1–#8b): nothing in the J1 and J2 tower is bonded. The
  strakes stand on their slot floors or are pinched by set screws in captured nuts, the Motor End Caps bolt
  to the Main Pivot, and a Motor Band round each motor presses its strakes onto the motor's flats; the
  register rows name each joint. The Base Long's lower 6810 can be driven out through new drift notches,
  the Pivot Code Disk, which nothing held, is screwed to the pivot, and two of J1's strakes are cut short
  (`#300-006`) so that they stop below the J2 strakes they crossed.

  **The Pivot Code Disk on review** (register #8b): its two screws, both on one side of J2, become four
  90° apart, two on each side, so the encoder wheel is held down all round. The pegs move inside the
  disk's windows, off its spokes, and the Main Pivot's traps open to the nearest face.

  **B1, the tube ends** (register #9–#12, #18, #21 and #29): each tube bottoms on a datum at one end and is
  clamped at the other ([004.1 § Links L2 and L3](specs/004.1-Joints.md#links-l2-and-l3)). The L2 tube and
  the External Gear spacer bottom on the Arm Body's socket floors under the flanged Tube Collars `#200-007`
  and `#200-008`, whose three M2 × 20 flange screws, in one pattern `tube_collar.scad` owns, pass slip
  holes into nut pockets new in the Arm Body's box faces (`config="previous"` keeps the old tie holes and
  traps, which no document had given a mate). The L3 tube bottoms on the End Arm Hub's counterbore floor, bolted there (below), and
  its far end slides on Diff Body A's spigot, now at slip, under
  the L3 Lap Collar `#730-003` (withdrawn in round 3, below). Both links are cut short of stop to stop by the allowance
  [C-504](specs/007.1-Parts-Catalog.md#c-504--braided-carbon-fibre-square-tube-1) and
  [C-505](specs/007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075) state, and the PCB
  Brackets open to the tube's true section and pinch it with a set screw. Three span gauges replace the six
  span glue rigs, which are retired to `Reference/superseded/`; the L2 rig had held J2 to J3 at
  340.032 mm against 003's 339.0945 mm, and `SpanGauge_L2` is drawn from 003's figure. The collars at the
  Axis Intersection Half and the Ex Gear Mount (#10, #12) are B4's and B6's, below. 004's reading of a
  25.5 mm mandrel in the Arm Body's socket is withdrawn: the part has none.

  **The L3 tube at the hub on review** (register #18): a set screw on one pad would not hold the tube, so
  the hub grows a bracket above the tube and one below, and two M3 × 30, 12 mm apart along the tube, pass
  up through the lower bracket, the tube, the spigot and the tube again into nuts in the upper bracket. The
  tube is drilled in place on its datum, the hub's holes guiding the drill
  ([008.1](specs/008-Assembly.md#0081-tube-spans) steps 6 and 7). The spigot is 10 mm longer so the holes
  stand clear of the tube's end; the datum, and so C-505's cut, does not move. The pinch and its pad
  `#420-004` are withdrawn, and the number is not reused. Both brackets are then made the tube's width,
  the upper one keeping the depth its nut traps need, with their free edges rounded and the upper one's
  root filleted into the hub; with no edge left to bridge from, the tube's two slots print on support
  material ([007.2](specs/007.2-Printed-Parts.md)).

  **B4, the elbow** (register #10, #14–#17 and #19): nothing at the elbow is bonded. The Axis Intersection
  halves print as an A/B pair and bolt face to face; their two block strakes become dry dowels in blind
  slots and the two post strakes are withdrawn, and a printed shim chosen from a set takes up the 6807
  stack's end play. The L2 tube's far end is held by the L2 Elbow Collar `#410-008`, whose flange the
  halves trap in a groove at their channel's mouth, so `SpanGauge_L2`'s far end now bears on the halves' end
  face with no flange deducted there. The inner channel's strakes go in dry, trapped between
  the Pulley Spacers in slots narrowed to press, and the set-screw nuts stand in crush-rib traps. The tie
  rods run from nuts trapped in the End Arm Hub Cap to a thin nut at the code disk, which shortens them
  ([C-508](specs/007.1-Parts-Catalog.md#c-508--m3-threaded-rod-all-thread)). The Front Panel, which
  existed only in the HD build notes, was authored as `#430-003` and then withdrawn (user, 2026-11-06)
  with its two MR128s, its two M3 × 8 screws and half B's traps for their nuts: the stainless tube keeps
  its 113 mm and ends at the External Outer Pulley, which clamps it, so the second Diff Keeper is
  withdrawn and, with `#430-002`'s empty MR128 seat now filled, the End Arm takes three
  ([DC-17](specs/009-Design-Completion.md#end-arm-bearing-order)). The External Outer Pulley's set screws,
  now M3 × 4, are turned by a 1.5 mm L-key through its web's windows, so their holes stop there and its
  108T teeth are whole ([008.7](specs/008-Assembly.md#0087-end-arm-hub) steps 16 and 20).

  **B6, the External Gear** (register #12, #12a and #20): the Mount's end of the spacer takes a second
  Spacer Tube Collar `#200-008`, turned to face the Arm Body's, its flange bolted flush on the Mount's
  column by the same three M2 × 20 screws into side-slot nut traps; `#520-007` Ex Gear Tube Collar, first
  authored for that end, is withdrawn (user, 2026-11-07). Two M3 × 16 hex head jack screws (C-636)
  thread through nuts in the Mount's collar's lugs, bear on the Arm Body's collar's lugs and are locked by
  jam nuts. They carry the four belts' pull in compression, so no clamp's grip carries it, and turning
  them moves the Mount along the spacer to tension the belts, the robot's only belt-tensioning
  adjustment ([008.9](specs/008-Assembly.md#0089-belts) step 5). The nominal span moves to
  `tube_collar.scad`, and `SpanGauge_ExGear` sets it before the jacks take the pull. Bridges across the Ex Gear Motor End Cap's strake notches carry set
  screws that press the J3 motor's three strakes onto its flats, holding the motor axially and keying it;
  the strakes' long edges are chamfered to clear the 6810 bores and the Flex Spline Attach's notch
  fillets. The Mount's spacer channel and strake slots go to press, its floor bosses grow to back the
  lower 6810, and `mesh-520-001`'s two pinch defects are fixed in `revised`.

  **B5, the differential** (register #22–#28a): nothing is bonded. The Split Gear's halves are clocked by
  four M3 set screws through trapped thin nuts (no nails, cyanoacrylate or zip ties); the strakes are
  pinched by M2 set screws; `#720-004` is held by an M2 set screw; the rod's ends were keyed in sawn slots
  and clamped by two new `#720-007` collars, which held the rod between the MR128s (rod 101.5 mm), until
  review pinned them (below); the Diff Keeper `#710-003` is a printed slit collar; the new `#720-008` Diff
  Shaft Cap holds Body B on the Diff Gear Shaft.

  **The differential on review** (register #22 and #24–#27; user, 2026-11-07): the Split Gear's set screws
  are cone points in offset seats: tightening them turns the halves apart to take up the bevel backlash,
  set once the gear is meshed ([008.6](specs/008-Assembly.md#0086-differential) step 22). The Rotate Code
  Disk, which nothing held, is flipped, and the three strake-pinch screws, now M2 × 4, pass through its
  tabs to clock and hold it; the Top's collar face moves 0.5 mm toward the base, and the disk's plate stands 1.5 mm toward the gear from the plane it had, making room for the gear cover's J5 reader. `#720-004` is held by an M2
  cone-point set screw seated in a dimple in the band, put in through an opening in its teeth, which the
  flat-point screw could not pass; a master tooth on the band clocks it. The CF rod's sawn slots and the
  parts' lugs are gone: the End Pulley (3) and the Diff Gear Axle (4) are pinned to the rod by M3
  dog-point set screws in drilled holes, each screw riding in with its nut from the part's face; one rod
  collar under the pulley, keyed to it, replaced the two until round 3 withdrew it (below); the rod is 98.5 mm, drilled in a new Rod Drill
  Jig. A low-strength threadlocker (C-811) is catalogued for the small set screws, and the M2 × 3 set
  screw (C-632) is withdrawn into C-623. Differential sensors (register #28b and #28c): J4's lower T-1
  seats are restored on the code track in Body A, and the angle shroud `#824` is bolted to Body A by two
  M2 screws into side-slot nuts, with no nails. The rotate shroud `#825` is withdrawn: a new two-piece
  Diff Cover `#730-004` closes over the differential's gears on Body B's barrel with three M2 × 10 screws
  (the user's G1; reshaped and screwed to Body B in round 3, below) and carries J5's four T-1s in half B, on the code disk's plate as R1 moved it. The
  M2 × 10 socket-head screw is catalogued as C-639.

  **Close-out:** with nothing left bonded, the epoxy, cyanoacrylate and hot glue (C-801 to C-803) are
  withdrawn, and the Epoxy Holder and Plunger are retired to `Reference/superseded/` beside the span rigs.
  008's assembly order no longer starts at 008.1, whose steps now fall between the subassemblies they
  join. `robot_assembly.scad` draws the End Arm parts and hardware B4 added, and every part file's
  `config` now [defaults to `revised`](specs/007.2-Printed-Parts.md#printed-parts), so the fastened design
  is what opens and what the robot assembly draws.

  **Round 3** (user review, 2026-11-09; register #21, #26–#27 and #28c): the user rejected changes that
  altered the differential's layout to make room for fasteners, and three joints are redone. The Diff End
  Pulley `#720-003` returns to `version-3`'s outline and station, without the hub growth, the flat-filled
  bottom face and the V-notches. The Diff Rod Collar `#720-007` and its heat-set insert (C-635) are
  withdrawn, and the number is not reused: the pins' holes in the rod are round at both ends, so the pins
  fix each part on the rod along it as well as in torque, and the Rod Drill Jig drills each hole once.
  The Diff Gear Axle's boss is again the rod's only stop along its axis; its float the other
  way is open ([DC-22](specs/009-Design-Completion.md#fastened-joints)). The L3 Lap Collar `#730-003` is
  withdrawn, and its number is not reused: its ears stood in the way of the belt over the L3 tube. The
  tube is bolted through Diff Body A's spigot instead, as at the End Arm Hub, by two M2 × 25 socket-head
  screws (C-640, new) on washers, with washers and nuts under the tube. It is drilled 2.2 in place through
  the spigot's holes once `SpanGauge_L3`, unchanged, has set the span
  ([008.1](specs/008-Assembly.md#0081-tube-spans) steps 8–10). The belt slot's mouth leaves no room beside
  it for an M3, and the joint policy now lets a sliding end be bolted through. The Diff Cover `#730-004` is
  reshaped as a glove over the Diff Gear Axle, the Split Gear and the code disk (the user's sketches): it
  ends halfway down Diff Body B's barrel, and its hood is open underneath to the collar's cut edge. The
  clamp across its split is removed: each half is held by two radial M2 × 8 screws into M2 nuts slid into
  new side slots in Diff Body B's barrel wall (`#730-002`, `revised`), so the three M2 × 10 screws and half
  B's three nuts leave the bill. J5's reader is unchanged.
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework) is reopened (user, 2026-11-09): the stage-2
  tooth counts, and the parts that realize them, are in question again.

  **Round 4** (user review, 2026-11-09; register #28c): the Diff Cover `#730-004` is remodelled as one
  smooth shell. Its back is round in plan over the Diff Gear Axle. Its front is a cylinder about J5 that
  holds the code disk, with no flat and no cut for the disk. Its top is level from the +X end back over
  the axle. Between the two, each profile blends from the one to the other level by level, so the cap's
  rim runs on level to the cylinder and the stem runs straight out to it. Its stem now comes down Diff Body B's barrel to the shoulder, and its lower
  edges come down onto the collar and its cone, so the gears no longer show from −X. The halves close
  on each other, half A's tongue in half B's groove along the top and the +X end, and the bosses are
  gone. Each half is held by two M2 × 5 countersunk screws (C-641, new), flush in the stem's skin,
  into nuts that go in through windows in Body B's bevel relief and slide round to seats in the barrel's
  wall (`#730-002`, `revised`); they replace four of the M2 × 8 (C-634). No cap is fitted over Body B's
  Ø8 wire hole: the cover leaves a hole over it, and HD's `HDI-940-002` cap was the J5 reader's housing,
  which half B already replaces.

  **Round 5** (user review, 2026-11-09; register #28c): the wires are routed through the Diff Cover.
  They come up the CF rod's bore into a gallery over the Diff Gear Axle's back, and run from it in
  channels grooved into half B and closed by half A's face, so half A comes off without disturbing
  them: the tool wires back through the cap and down a spine on the split to Diff Body B's Ø8 wire
  hole; the detectors' leads forward along the top and round about J5 to the reader; and the emitters'
  legs back along a conduit on half B's outside. The gallery's floor, all on half B, stops the rod,
  which is cut back to 96 mm (C-506), its end flush with the axle's back, and the cover's top stands
  2 mm higher. The cover screws become M2 × 5 socket heads (C-641), seated in bosses on the stems, so
  they take the 1.5 mm hex key the differential's other screws take.

  **Round 6** (user review, 2026-11-10; register #28c and #28d): the wire routes go inside the Diff
  Cover's shape. The tool wires' channel runs down a keel blended into the cover's back instead of a
  spine on the split, and the emitters' legs run back through a tunnel inside half B's reader instead of
  a conduit on its outside. A new Reader Cap (`#730-005`) closes over the emitters on the +X end face,
  held to half B by 2 × M2 × 4 socket-head screws (C-641) into nuts in the half. The cover's screw bosses
  are gone: the skin is flush over the screws, and each head seats 0.5 mm down in it. The cover screws
  become M2 × 4, and Body B's nut pockets move 0.5 mm outward to keep their engagement.

  **Round 7** (user review, 2026-11-10; register #28c): the keel is reshaped. The tool wires' channel
  follows the keel's outside instead of the cap's inside: level under the roof, then one straight run
  down the back, and it is wider, 5 × 5 mm instead of 3.5 × 4.5 mm. The keel is a half-round bead on
  half B's side, filleted into the shell, instead of a box shared by the halves; half A keeps only a lip
  that closes the channel's open side, held by a tongue in a groove in the keel down the straight run.

  **Round 8** (user review, 2026-11-10; register #28c): the channel and the keel are smoothed. The
  channel no longer steps up in height at the top's corner and turns evenly round its bends, and the
  keel's outside no longer ripples. The channel's mouth opens out through the stem's wall to the size
  of Body B's Ø8 wire hole, across the split, where it was a 5 × 5 mm opening on half B's side only.

  **Round 9** (user review, 2026-11-10 to 2026-11-12; register #28c): the mouth is reshaped and the keel
  rebuilt. Seen from the side, the channel's walls run level out of the wire hole from its top and its
  foot and turn up into the run down the back, where the top wall dipped below the hole's top before
  it. Its sides funnel out to the hole at 45°, where half A closed half the hole within the stem's
  wall. The keel is one section lofted along the channel and filleted onto the cover: a C round the
  channel, closed on half A's side by its lip, that turns to an O round the funnel, so the bead carries
  half A's side of the funnel and is round either side of the split there, where half A's lip stood
  as a rib over a separate dome. Seen from behind, its foot is level and its U even either side of
  the split, and no ridge or groove stands where the halves meet on it. The fillet is the same on both
  halves and as wide as each side of the bead stands out of the cover, up to 6 mm, so the bead's
  sides do not stand as steep walls over the cap's rim, and along the top it runs on from the cap's
  rounded edge, where it ended in a notch. Under the mouth the keel's foot sweeps in to the stem's
  skin at the stem's foot, where it ran on below the stem onto Body B's collar. Along the top the
  keel's crest is the cover's top, and its section is flat across the split there, so the cap's flat
  top runs out level onto it and it narrows to its round section down the back, where a ridge rose
  out of the top. The halves' faces stand at the press
  clearance, where they stood at the slip one ([007.2 § Print fits](specs/007.2-Printed-Parts.md)).

  **The parallel gripper's pinion on review** (user review, 2026-11-13; register #34): the Pinion Bearing
  EXT could not be fitted. It goes in nose first through both MR128s, and the spacer it carried at its
  nose's root since CR-3A20 was wider than their bore. The spacer goes back onto the Pinion Gear as its
  collar, grown to the inner race's diameter, and the key between the two parts shrinks so that the
  collar keeps a 1 mm wall round its recess. The Static Finger's seats are unchanged: once the EXT is
  bolted to the pinion, its collar and the pinion's hold both bearings against the shoulder between
  them.

  **The claw's grip tubes on review** (user review, 2026-11-14; register #36): each finger's tube runs
  from the tip's round over the whole arc and down the shank, almost to the housing, rather than over
  the arc alone. Its lower groove moves to the shank with its end, and the claw's tubing grows to match
  ([007.1 C-810](specs/007.1-Parts-Catalog.md#8-consumables-and-tooling)).

  **The whole-robot assembly on review** (user review, 2026-11-14 to 2026-11-17): `robot_assembly.scad`
  no longer places the parts one by one. It draws every group's assembly whole, the base, the Main Pivot,
  the Arm Body, the External Gear stack, the End Arm, the differential, the Tool Interface Body with a
  gripper, and the harness's board stack, each through entry points its own file now offers a parent,
  and carries each into place by a feature it shares with the group it stands on (the file's WHAT PLACES
  WHAT). Everything from J2 up is lifted onto the printed base stack's L1 (THE ARM'S RISE), the wrist is
  posed so that the tool points where the CAD's does (THE POSE), and the six belts are drawn on their
  routes, which echo their lengths and how far each band stands off its belt's plane (THE BELTS).
  `tour.rs` composes the robot's view from the groups' views, so the robot's sidecar names only its own
  parts, and exports the robot's parts in parallel. Drawn whole, the robot showed belts its parts could
  not carry; the paragraphs below record what changed for them.

  **The belts' clearances on review** (user review, 2026-11-14; register #13 and #13a): J3's two C-303
  belts ran into the Arm Body's ±X pillars and passed too close to the Axis Intersection halves'
  posts and the differential motors. The pillars' inner faces are relieved off the belts' backs, with
  the four K1 slots, the Pivot Stator Holder's ear slots and the Stator Balancers moved out behind them
  ([`arm_body_outline.scad`](Hardware/Models/200-ArmBody/arm_body_outline.scad)); the halves' posts are
  relieved the same way; and the Ex Gear Mount's two motors move out along y
  (`520-001_ExGearMount.scad` § THE MOTORS MOVED OUT). Each clearance is asserted. The stage-1 belts run
  on two lanes between the Arm Body's plates
  ([`arm_body_plates.scad`](Hardware/Models/200-ArmBody/arm_body_plates.scad), new), on which the motor
  pulleys are set and, through `#430-002`'s raised counterbore floor, the External pulleys' bands. The
  upper belt's strand crosses over column D, so the lower lane drops with its plates, B's and C's plates
  stand back from the belts with the Belt Directors' shanks lengthened to match, and the webs' belt slot's
  floor is lowered off the lower belt's back (`200-001_ArmBody.scad`, "The lanes", owns each move).
  Nothing may stand on D's top, so the Idler Plug is turned over: it screws up into D's lower plate on a
  printed thread, held by preload and a detent whose two sprung arms click into grooves under the plate,
  and its tube ends inside the upper plate ([004.1](specs/004.1-Joints.md#arm-body-and-end-arm) row 13a;
  [008.5](specs/008-Assembly.md#0085-arm-body) steps 8–10). Its M2 × 20 bolt, its nut and its two washers
  leave the bill.

  **The belts' closures on review** (user review, 2026-11-15): each belt's length now follows from the
  route `robot_assembly.scad` places, not from a centre distance back-solved from the previous version's
  belts ([007.1 § Cut lengths](specs/007.1-Parts-Catalog.md#cut-lengths)). J3's two C-303 belts are cut
  from open-length stock and closed by the original build's laced link: each end is folded into an eye
  and bound with thin Kevlar, and the eyes are laced with thick Kevlar, which tensions the belt
  ([§ The loop joint](specs/007.1-Parts-Catalog.md#the-loop-joint)). The joint policy now allows a drop
  of cyanoacrylate on the link's knots and nowhere else
  ([004.1 § Joint policy](specs/004.1-Joints.md#joint-policy)), so C-802 returns, and the Kevlar is
  catalogued as C-812 and C-813. A link cannot pass a pulley or a director, so it must stay inside one
  clear straight stretch over its joint's whole travel
  ([§ Where the joint runs](specs/007.1-Parts-Catalog.md#where-the-joint-runs)). C-303's has one, and its
  link is centred in it rather than at mid-span. C-302's has none, so its two belts are bought as welded
  loops, one sized to each stage-1 route and both tensioned by the Ex Gear Mount's jacks, and
  [DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio) is reopened for what those loops leave
  open. C-301's has none either, and how it is closed is open under
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework). The Arm Body's belt slot is opened
  outboard, its ceiling and the posts E1 and E2 taken away, so that the lower loop slips into it, and
  DC-22 gains a bench check of columns C and D without them. [008.9](specs/008-Assembly.md#0089-belts)
  is rewritten for the loops and the links;
  [009.1 Test 2.2](specs/009.1-Performance-Characterization-Protocol.md#test-22-belt-centre-distances)
  checks the built centre distances against the model's before the belts are cut; and
  [009.2](specs/009.2-Test-Build-Manifest.md) holds back only C-302's loops and C-301's stock.

  **Stage 2's bands on review** (user review, 2026-11-14 to 2026-11-19): the robot assembly found that
  the 80T inputs splay both C-301 belts into the End Arm Hub's channel walls, and that each input's band
  stands off its Internal pulley's ([DC-12](specs/009-Design-Completion.md#wrist-pulley-rework) records
  both findings and keeps the tooth counts open). The hub's channels' outer walls now follow the splayed
  strands (`420-001_EndArmHub.scad` § THE STRANDS). The bands are aligned at both ends: `revised` cuts the
  differential's CF rod shorter, which brings the End Pulley's band onto the Internal Inner Pulley's
  (`diff_params.scad`), and the Internal Outer Pulley's band drops onto the Diff Shaft Pulley's (user,
  2026-11-18). Its slotted hub runs further up (`421-001_InternalOuterPulley.scad` § THE DROP), the
  stainless tube is longer at its lower end
  ([C-507](specs/007.1-Parts-Catalog.md#cut-schedule-and-stock-quantities)), and the Cap's MR128 pocket
  and the face under the pulley drop with it into a recess (`420-002_EndArmHubCap.scad` § THE DROP).

  **The Internal Outer Pulley's set screws on review** (user review, 2026-11-19; register #16): their
  revised holes, lowered so that the nut traps' ribs stand inside the top face, broke into the tooth band
  and opened a groove in it. They rise to stand a wall's width over the band, which THE DROP's longer hub
  leaves room for (`421-001_InternalOuterPulley.scad`, FITS).

  **The End Arm's tie rods and J3's bearings on review** (user review, 2026-11-19; register #14 and
  #18): the four M3 tie rods passed the End Arm Hub's wall line to line, tangent to its bore, and the
  6807 journals they run through left no room for a wall round a slip hole. J3's two 6807s become 6808s
  ([C-402](specs/007.1-Parts-Catalog.md#4-bearings)), whose larger bore leaves the New Belt Pulley room
  inside its journals (`410-002_NewBeltPulley.scad` § THE BEARINGS), and the rods move out to the radius
  `420-001_EndArmHub.scad` § THE RODS owns, at slip in every part they pass and with every wall round
  them 1 mm or more, so the guards that excused the thin walls are gone and DC-22's bench check of the
  rods in the hub's wall is withdrawn. The Cap's nut traps and bosses and the pulley's and the code disk's
  holes follow the rods; the halves' pockets and the shim take the 6808, and the 6807 Shim is renamed
  Bearing Shim. The code disk's hub grows to the 6808's inner race and stands taller, so the disk clears
  half B by more than it did (`410-003_EndArmCodeDisk.scad` § THE BEARINGS), and J3's reader is to follow
  the disk ([DC-23](specs/009-Design-Completion.md#encoder-reader-boards)). The rods are lengthened to keep
  their thread in their jam nuts ([008.7](specs/008-Assembly.md#0087-end-arm-hub) steps 15 and 17). The
  End Arm Hub Cap becomes the hub's whole bottom face: it carries the bottom plate, the slot the hub's
  foot keys in and the L3 clamp's lower bracket, and two corner bolts beside the L3 tube hold it to the
  hub with the rods (`420-001_EndArmHub.scad` § THE CAP'S BAND, and
  [007.2](specs/007.2-Printed-Parts.md)'s rows #420-001 and #420-002). The foot stops short enough that
  the Cap keeps its wall between each rod's nut and the slot.

  **The inner channel's strakes on review** (user review, 2026-11-19; register #15): the strake slots in
  `#421-002` and `#430-002` left a few tenths of a millimetre to the journal and to each part's MR128
  seat. They move in and stop blind short of each MR128, so that every wall round them is 1 mm or more
  (`421-002_InternalInnerPulley.scad` and `430-002_ExternalInnerPulley.scad`, THE BLIND SLOTS). The
  strakes are cut shorter and are trapped between the two pulleys' blind slot ends instead of between the
  Pulley Spacers ([004.1](specs/004.1-Joints.md#arm-body-and-end-arm) row 15;
  [008.7](specs/008-Assembly.md#0087-end-arm-hub) steps 12, 18 and 19). `#430-002`'s slots hold them less
  deep, so [DC-22](specs/009-Design-Completion.md#fastened-joints) gains a bench check of their bearing
  stress there.

  **The wire harness on review** (user review, 2026-11-17 to 2026-11-18; register #29 and #29a–#29c):
  the board stack is placed for the first time, by a new `harness_assembly.scad` that the robot
  assembly sets on the L2 tube. The PCB Brackets move up the tube, so that the Motor Control Board is
  centred on the tube's exposed span with its driver end toward J2, and `SpanGauge_L2`'s tab moves with
  them ([008.10](specs/008-Assembly.md#00810-wire-harness) step 7). The Fan Bracket is placed on the
  board and turned so that the fan blows onto it, and two M3 × 10 screws
  ([C-609](specs/007.1-Parts-Catalog.md#6-fasteners)) hold it to the board, driven before the board goes
  on the tube: 008.10's steps 5 (Fan) and 6 (Fan Bracket) are new, the later steps are renumbered, and
  register rows #29a to #29c record the boards', the bracket's and the fan's joints. The PCB Bracket's
  end face is cut back off the board beside the flats it seats on, which clears a clash of a few
  hundredths there (`800-006_PCBBracket.scad`, SEAT).

  **The encoder readers on review** (user review, 2026-11-15 to 2026-11-19; register #8b): each joint's
  code track is written once, in `encoder_tracks.scad` (new), which the code disks and the readers both
  read; no slit moves. `photo_reader.scad` (new) is the standard reader that every joint's is to be built
  from, and J2's is: the Arm Body's encoder flap is its emitter side, in place of the reference's holes,
  and `#822` B is its detector side and tongue, screwed up under the flap, so `#822` A is not printed. The
  Pivot Code Disk's hub is lengthened to lift the disc into that reader's slot, and its four screws
  become countersunk, flush in its flat face, on pegs moved onto its spokes in two pairs, with the Main
  Pivot's nut slots opening to ±Y (`300-002_PivotCodeDisk.scad`, FASTENING and LIFT). J1's shroud `#821`
  is revised and drawn in the base assembly: its plate is screwed to the Main Pivot's −Y face, its body to
  the plate by two M2 screws in place of the nails, and its beams stand on the code track
  (`shroud_base.scad`, MOUNT); its probes follow. The opto boards the readers wire to are opened as
  [DC-23](specs/009-Design-Completion.md#encoder-reader-boards): their supplier, an LED plug and one
  standard mounting. A J2 board stand was drawn on the Arm Body under this review and withdrawn.
  [C-703](specs/007.1-Parts-Catalog.md#7-electronics-and-wiring) now says where the board's gerbers are
  and how to order it, and 005 and 007 point to it.

  **The whole robot's clash check on review** (user review, 2026-11-21): the robot is now checked whole,
  in two poses, by `Hardware/Models/robot-clash.rs` (new), which builds its manifest from the groups'
  own and reports the joins between groups and the parts a pose turns past each other; its header owns
  how. `robot_assembly.scad` gains the poses (THE POSE): `straight`, and `curled`, J2 to J4 at half
  their travel. J2's drive is now carried on the Main Pivot's cap, J2's motor is the Arm Body's with its
  coupler, and the L2 tube is drawn with the Arm Body's section from its socket's floor. Rather than
  take exceptions, the findings were fixed in the parts: the Main Pivot's countersinks sit square to
  their cones and its strakes and the Flex Spline Attach's notches are relieved (DC-16's interferences
  close); the Axis Intersection Half's L2 socket drops onto the tube's axis; the External Gear's
  revised band carries J3's C-303 belts; the Tool Interface Body's fits, servo pocket and pinch bolts
  are redrawn, and its M1 traps keep a 1 mm wall to S1; and the PCB Bracket's opening follows the L2
  tube's corners (`800-006_PCBBracket.scad`, REVISED). Body A's spigot sat 0.4665 mm below the L3
  tube's axis. The revised End Arm Hub now lowers its plug, counterbore and clamp by that much onto
  Body A's axis, so the tube runs on both spigots and nothing in the differential moves
  ([004](specs/004-Mechanical-Architecture.md#differential-interface); `420-001_EndArmHub.scad` § THE
  L3 AXIS). The Cap's lower bracket K2 is left 1.38 thick and its edges are rounded 1.0. The Roll Body
  now has the four M1 bolt holes its STEP mate assumed. They stand on one circle between its side-wall
  windows, and the Tool Interface Body's M1 holes and nut traps move to match (`911-001_RollBody.scad`
  § THE M1 BOLTS; [004.1](specs/004.1-Joints.md) row 32b). Four 0.3 mm seats under the ring bear on the
  body's flange plate, and the traps are sunk to 1 mm short of the plate's far face, so that step 23's
  M2 × 16 socket head bolts take the whole nut. The step now fits no washers, which would leave the heads
  too close under the Span Mount ([008.11](specs/008-Assembly.md#00811-tool-interface--gripper) step 23).
  The tool assembly draws the bolts and their nuts. The two side traps ran 0.95 mm into the servo pocket
  S1's front, where S1 was cut the pads' width and they broke 0.37 mm through its wall. The pads start
  3 mm behind the servo's front face, so S1's front is now cut to the case's outline, which leaves each
  trap 1.1 mm of wall (`900-001_ToolInterfaceBody.scad`, user, 2026-12-09). [007.1](specs/007.1-Parts-Catalog.md) C-504 now gives
  the Arm Body's L2 socket floor as the model has it, 37.516 mm from J2 (11.017 deep), so the L2 chain is
  339.016 mm. The eleven strakes on the J1, J2 and J3 motors' flats (`#300-003`, `#300-004`, `#300-006`,
  `#511-003`) are cut from a new, narrower strip,
  [C-510](specs/007.1-Parts-Catalog.md#c-510--carbon-fibre-strip-125--325), in place of C-501 with
  chamfered edges, so they need no work but cutting to length (user, 2026-11-29). The base's strakes stay
  on C-501. The Main Pivot's S1 and S2 slots and the three Ex Gear Mount S1 slots that take strakes
  narrow to the new strip at press, and the Mount's fourth slot, under the End Cap's wire notch, which
  takes no strake, is filled (user, 2026-11-30). Under each of the Ex Gear Motor End Cap's three strake bridges, two cheeks key its strake at press
  before it is pinched, so it enters the Mount's slot ([008.8](specs/008-Assembly.md#0088-external-gear)
  step 4). The models take the strip's section from `c101_motor.scad` alone.

  **Nut traps and thin walls** (2026-12-09 to 2026-12-10): every hex trap now turns a flat, not a corner,
  to the nearest wall it could break into, except a side slot, whose sides take the flats (user,
  2026-12-09). The clamp ears' nuts on the L2 Tube Collar and the L2 Elbow Collar turn flat-up (1.00 →
  1.45 mm under the ear's top), and the Tool Interface Body's side M1 traps turn 30° to face S1 (1.03 →
  1.36 mm). `clamp_ears_cut()` now checks every wall round an ear's nut whatever its turn, so the joints demo's
  flanged clamp lengthens from 16 to 20 mm to hold its two screws, and the demo's countersink probe
  measures the cone's clearance along its normal. The Diff End
  Pulley takes the Diff Shaft Pulley's rim from one shared module: 8.0 mm tall (was 10.25), with a 6.5 mm
  band for the 6 mm belt, on the same belt centreline; its rod pins move to 11.5 mm from the rod's tip,
  and the drill jig follows ([008](specs/008-Assembly.md) step 16). A census of the remaining traps found
  four walls under 1 mm, now closed: the Ex Gear Motor End Cap's four M3 traps move in from the motor's
  31.0 mm square to 29.0, since the screws meet only the Ex Gear Mount's printed holes, whose holes and
  bosses follow (0.07 → 1.48 mm to the ring under the 6810); the Wave Gen Coupler's grub screw becomes
  M2, so its nut pocket moves in clear of the foot, grip and roof (an M3 nut there would cut into the
  shaft); the Flex Spline Cap's traps move 0.15 mm outward (0.85 → 1.00 mm to the bore); and the Spacer
  Tube Collar takes one centred M3 clamp screw instead of two, whose nuts stood 0.05 mm apart. The Base
  Clamp's B2 trap and B3 counterbore open out through its wall, where the reference left a thin lip that
  carried nothing (user, 2026-12-10). The `robot-previous` render passes again: its two axis checks now
  measure against the axis the revised parts are cut about, since previous keeps the reference's
  offsets.

  **One L3 clamp at both ends** (2026-12-11): Diff Body A now holds the L3 tube exactly as the End Arm Hub
  does (user, 2026-12-11), and one file, `Hardware/Models/l3_clamp.scad` (new), owns the clamp for both.
  The two side-by-side M2 × 25 screws (C-640, withdrawn) give way to 2 × M3 × 30
  ([C-625](specs/007.1-Parts-Catalog.md#6-fasteners), 2 → 4) in line on the tube's axis, 8 and 20 mm from
  its end, between two brackets of Body A's own, one on a pad under its base and one on a pad on its top
  face ([004.1](specs/004.1-Joints.md#links-l2-and-l3) row 21). Body A's spigot runs on 12 mm, so the
  tube laps it 26 mm (was 14) and its cut length is unchanged. Both spigots are now solid: the hub's bore
  and Body A's belt slot are filled, since nothing ran through either and the stage-2 belts run beside the
  tube, which closes DC-22's open belt-route item. The angle shroud `#824`'s foot sits on the lower
  bracket's pad, 1.53 mm higher, with its beams where they were. Body A prints base down, so each pad
  meets the part across a layer line that the brackets' load would peel (user, 2026-12-11): `#824`'s two
  screws now run through the whole of Body A into crush-rib traps in the upper bracket's pad and hold both
  in compression, as M2 × 30 ([C-644](specs/007.1-Parts-Catalog.md#6-fasteners), new) in place of
  M2 × 10 (C-639, withdrawn); the side-slot traps go. The 2.2 mm drill leaves the tool list
  ([008.1](specs/008-Assembly.md#0081-tube-spans) steps 8–10, [008.6](specs/008-Assembly.md#0086-differential)
  step 23). The `previous` configurations are unchanged.

  **Smaller changes** (2026-11-14 to 2026-11-20): `Hardware/Models/README.md` states where a view puts
  bearings and fasteners, in the group of the parts they touch and never in a group of their own, and
  the base view's bearings join the groups that carry them. The group assemblies, and the parts the
  robot assembly reads, gain the functions it needs: each group's parts and drawing module, the belts'
  pulleys and bands, and the differential's pose and tool seat. `gt2_pulley.scad` gives a pulley's
  pitch radius and how far a belt's back stands off its pitch line, `tube_collar.scad` gives the
  collar's frame as a matrix, and `tool_assembly.scad` places the Tool Interface Body, which the robot
  assembly draws. The changed groups' views, render probes and clash records follow their parts.
- **Driver:** serviceability: a robot that is maintained has to come apart.
- **Status:** `[TBD]` until every register row is fastened
  ([DC-22](specs/009-Design-Completion.md#fastened-joints)).
- **Re-derive:** 007, 007.1 §6 and §8, 007.2, and 008 as each interface is replaced.

### CR-3A22: One Diff Shaft Pulley on a hex key, and Diff Body A on one outline

- **Affects:** [004 §Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [004.1](specs/004.1-Joints.md#differential-j4-j5) row 25,
  [007 §7.6](specs/007-Bill-of-Materials.md#0076-differential),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [007.2](specs/007.2-Printed-Parts.md#printed-parts),
  [008 §8.6](specs/008-Assembly.md#0086-differential) step 13,
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework),
  `Hardware/Models/700-Differential/` (`diff_params.scad`, `720-001_DiffGearShaft.scad`,
  `720-004_DiffShaftPulley.scad`, `730-001_DiffBodyA.scad`, `render.json`, and the views of all three
  parts and the assembly).
- **Was:** [CR-3A18](#cr-3a18-wrist-pulleys-re-cut-to-the-specified-tooth-counts)'s `#720-004` was an 80T
  ring keyed over the Diff Gear Shaft's own 40T GT2 band as a spline, clocked by a master tooth and held
  by one M2 × 10 cone-point set screw. Diff Body A's opened chamber was add-on geometry: a lower plate
  hulled out to two square posts standing 1.5 mm past the Ø60 top plate, a pad over each post, sharp
  corners where the arm met the plates, and a ring of sliver fins round the top plate's rim where K2's
  pad drew the plate in.
- **Now:** The shaft's band in `config="revised"` is a plain 21.5 mm hex key that passes the 6705's bore,
  with a cone dimple in each flat, and `#720-004` is one 80T pulley with a hex bore that goes on at any
  of six angles, held by three M2 × 10 cone-point set screws 120° apart
  ([C-633](specs/007.1-Parts-Catalog.md#6-fasteners) 1 → 3, [C-604](specs/007.1-Parts-Catalog.md#6-fasteners)
  80 → 82). Diff Body A's lower plate, posts and top plate end on the measured Ø60, the arm blended into
  both plates; each post's inner face continues the end-stop pockets' outer arc, and the lower plate
  carries matching windows under the pockets. The fins are gone, and `render.json` counts the top
  plate's rim to keep them gone. `config="previous"` and its `dist` gates are unchanged.
- **Driver:** The user's review of DC-12's parts (2026-12-14): the pulley read as one pulley over
  another, and Diff Body A's changes looked crude.
- **Status:** `[Specified]`; DC-12 stays reopened on its own question.
- **Re-derive:** Print `#720-001`, `#720-004` and `#730-001` from `config="revised"`. 007 §7.6 and
  007.1 §6 carry the two extra screws and nuts.

### CR-3A23: C-301 as welded loops, on a split Diff Body A and an adjustable L3 collar

- **Affects:** [004 §Wrist and differential](specs/004-Mechanical-Architecture.md#wrist-and-differential-j4j5),
  [004 §Differential interface](specs/004-Mechanical-Architecture.md#differential-interface),
  [004.1](specs/004.1-Joints.md) (the joint policy, and rows 18, 18a, 21, 28b and 28e, new),
  [007 §7.6](specs/007-Bill-of-Materials.md#0076-differential),
  [007 §7.7](specs/007-Bill-of-Materials.md#0077-end-arm-hub) and the aggregate,
  [007.1 §3](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys),
  [C-505](specs/007.1-Parts-Catalog.md#c-505--braided-carbon-fibre-square-tube-075),
  [007.1 §6](specs/007.1-Parts-Catalog.md#6-fasteners),
  [007.2](specs/007.2-Printed-Parts.md#printed-parts),
  [008 §8.1](specs/008-Assembly.md#0081-tube-spans) steps 6–10,
  [008 §8.6](specs/008-Assembly.md#0086-differential) steps 1, 13 and 23,
  [008 §8.9](specs/008-Assembly.md#0089-belts) steps 7–8 (new),
  [008 §8.12](specs/008-Assembly.md#00812-firmware-configuration-and-calibration) step 1,
  [DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio),
  [DC-12](specs/009-Design-Completion.md#wrist-pulley-rework),
  [DC-22](specs/009-Design-Completion.md#fastened-joints),
  [009.2](specs/009.2-Test-Build-Manifest.md),
  `Hardware/Models/` (`l3_clamp.scad`, `robot_assembly.scad`, `200-ArmBody/tube_collar.scad`;
  `400-EndArm/420-001_EndArmHub.scad`, `420-002_EndArmHubCap.scad`, `420-005_L3HubCollar.scad` (new),
  `endarm_assembly.scad`; `700-Differential/730-001_DiffBodyA.scad`, `730-006_DiffBodyALowerPlate.scad`
  (new), `730-007_L3BodyACollar.scad` (new), `730-004_DiffCover.scad`, `diff_assembly.scad`;
  `800-Harness/photo_shroud.scad`; both groups' `render.json`, views and clash records; `PART-INDEX.md`).
- **Was:** C-301 was cut to 780 mm (390T) of open-length belt for a joint that did not fit it: no laced
  link fits its run, and a welded loop could neither be fitted, since Diff Body A's lower plate, arm, top
  plate and post closed a ring round the Diff Shaft Pulley's loop, nor tensioned, since nothing moved
  C-301's centres. L3's tube (C-505, 242.0 mm) was held at both ends by
  [CR-3A21](#cr-3a21-bonded-joints-replaced-with-fasteners)'s bolted sandwich: two brackets each side of
  the tube, the hub's and the Cap's at the hub and two of Body A's own at Body A, and 2 × M3 × 30
  ([C-625](specs/007.1-Parts-Catalog.md#6-fasteners)) on washers at each end through holes drilled in
  the tube at its gauged span. Body A was one part, its web open at its sides beside the arm, and the
  T-1 packages' legs ran out in a groove in its ceiling through a pass in the web. DC-12 stood reopened on
  whether the 80T inputs are kept, and on how C-301 is closed.
- **Now:** C-301 is two welded 368T (736 mm) loops, bought whole like C-302's
  ([C-301](specs/007.1-Parts-Catalog.md#3-belts-and-pulleys)), their supplier open under DC-3.
  - **Diff Body A is split** (user, 2026-12-15). Everything below the open middle's floor is the bolt-on
    Diff Body A Lower Plate `#730-006`, after the End Arm Hub Cap's precedent, keyed by the web's foot in
    a pocket and by each post's lap into a rebate in its rim, a knob mid-arc in each rebate standing in a
    V-notch in the lap, and held by `#824`'s two M2 × 30 screws; it seats J4's 6703. The web is filled
    at its sides, rounded at the chamber, and its end runs on one arc about J4 clear of the T-1 seats, so
    the packages' legs lie along the ceiling and the pass and groove go.
  - **L3 takes L2's flanged split clamp collar at both ends** (user, 2026-12-16), and nothing passes
    through the tube. At the hub, the L3 Hub Collar `#420-005`, its flange screwed to the front face by
    2 × M2 × 16 ([C-602](specs/007.1-Parts-Catalog.md#6-fasteners) 24 → 26). At Body A, the L3 Body A
    Collar `#730-007`, its flange closed over the tube's end so that the belts' pull reaches the tube in
    bearing, and set off Body A's step face by four captive push-pull adjusters, M2 × 12
    ([C-601](specs/007.1-Parts-Catalog.md#6-fasteners) 2 → 6), into nuts in Body A's side bosses and the
    lower plate's wings ([C-604](specs/007.1-Parts-Catalog.md#6-fasteners) 82 → 88, with the hub
    collar's two). The adjusters set L3's span ±2 mm and C-301's tension together, and hold Body A
    square to the tube. The collars' clamps take 4 × M3 × 10
    ([C-609](specs/007.1-Parts-Catalog.md#6-fasteners) 15 → 19) and their nuts, in place of the
    brackets' four nuts. The brackets, the M3 × 30 through-bolts (C-625 4 → 0, the claw gripper's two
    alone) and their washers ([C-613](specs/007.1-Parts-Catalog.md#6-fasteners) 16 → 12) go, and the
    tube is no longer drilled. C-505 is cut 237.4 mm: the stops' 243.0 mm less the collar's back wall
    and its nominal gap.
  - **Fitting and tension.** The loops go on with the hub's Cap and Body A's lower plate off. Each
    adjuster's nut is trapped in a slot running up, toward Body A's top face, the nut's flats on its
    sides: the bosses' slots open on Body A's top face, and the upper adjusters' slots and holes in the
    plate's wings open to the plate's top face, so their nuts go in from there before the plate goes on,
    and the plate comes off J4 past their screws, with the adjusters in and the loops slack, and leaves
    the nuts on them. The four
    adjusters tension both loops; L3's span then moves with the tension and is written into `LinkLengths` from
    the build ([008.9](specs/008-Assembly.md#0089-belts) steps 7–8). An S-curve tensioner of a
    screw-set outside and inside idler was built and rejected as too large and too far from the end arm,
    and a sliding clamp tensioned by a jack against a pinned stop collar was built and superseded.
  - DC-12 closes, the 80T inputs kept. Printed parts: 83 distinct, 125 pieces (was 80 and 122).
- **Driver:** DC-12: C-301 had no closure, and no laced link fits its run.
- **Status:** `[Specified]` but for the 368T loops' supplier
  ([DC-3](specs/009-Design-Completion.md#wrist-reduction-ratio)); the adjusters' hold under load is a
  [DC-22](specs/009-Design-Completion.md#fastened-joints) bench check.
- **Re-derive:** Print `#420-001`, `#420-002`, `#420-005`, `#730-001`, `#730-006` and `#730-007` from
  `config="revised"`. Cut C-505 to 237.4 mm and do not drill it. 007 §7.6 and §7.7 and 007.1 §6 carry
  the fastener counts; `MANIFEST.csv` is regenerated with `manifest.rs`.
