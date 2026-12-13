// #821 Photointerrupter Shroud (Base): what its body (A) and plate (B) share.
// No part and no top-level geometry. Both parts take their x span, the nail
// row that pins them together in "previous", the screws that replace the
// nails in "revised", and where the plate's screws stand from here; each
// part's header owns the rest. Frame: the reference's, the code disk's axis
// parallel to y through (x 0, z -shroud_disk_r()).
//
// MOUNT. The plate's underside (z = 0) stands on the Main Pivot's -Y face
// (#300-001, in its own frame), its two M3 screws in that face's H6 holes and
// nut traps, PIVOT_HOLE_Z above the pivot's base. The pivot stands on the
// Base Long's top face, as the Base Code Disc (#100-002) does, so the disk's
// axis lies the face's apothem below the plate: 32.5 in the reference, the
// revised pivot's side_apothem() in "revised". In "revised" the plate's
// screws stand where S1's mid-plane is the disc's (shroud_screw_y()).

SHROUD_X  = [-11.462, 20.533];     // both parts' x span
NAIL_Y    = -3.500;                // N1, the #19 nails through both parts ("previous")
NAILS     = [12.012, 3.107, -4.941];
NAIL_D    = 1.500;
BODY_SCREWS = [12.012, -4.941];    // S2, "revised": M2 screws through A into nuts in B, on NAIL_Y
SLOT_MID_Y  = -12.500;             // #821 A's S1, the disk slot's mid-plane
PIVOT_HOLE_Z = 15.000;             // #300-001 SIDE_Z[0]: H6 above the pivot's base
PIVOT_APOTHEM = 32.500;            // #300-001 APOTHEM: its side faces' in the reference
PIVOT_BODY_Z  = 10.000;            // #300-001 BODY_Z[0]: the flat faces start here; below, the J1 drum (D2) is tangent to them
DISC_H    = 1.600;                 // #100-002 F1, code_disc_height()
TRACK_R   = 44.475;                // #100-002 C1, the code slits' centre radius

// The pivot's and the disc's values are restated, not `use`d: both sources
// include BOSL2, and a `use` of either from a file that does not include it
// draws BOSL2's warnings (and the pivot's, an assertion) into every render.
// The clash check of the base assembly is what catches a drift: the disc
// out of the slot's centre or the plate off the face.
//
// The disk's axis below the plate's underside: the pivot face's apothem, as
// #300-001's side_apothem() gives it (the revised faces stand FIT_SLIP back).
function shroud_disk_r(cfg) = PIVOT_APOTHEM - fit_clearances(cfg)[0];
// The plate's screw holes' y (#821 B H1): the reference's, or in "revised"
// PIVOT_HOLE_Z above the disc's mid-plane less S1's.
function shroud_screw_y(cfg) = cfg == "previous" ? 1.898
    : SLOT_MID_Y + PIVOT_HOLE_Z - DISC_H / 2;
// The plate's y where the pivot's flat face begins, above its J1 drum.
function shroud_face_y(cfg) = PIVOT_BODY_Z - PIVOT_HOLE_Z + shroud_screw_y(cfg);
function shroud_track_r() = TRACK_R;
function shroud_disc_h() = DISC_H;
// For an assembly, which draws the screws: the plate's screws' x (#821 B H1,
// on #300-001's SIDE_Y_X), and the body's screws' x and y (S2).
function shroud_plate_screw_x() = [15.533, -8.462];
function shroud_slot_mid_y() = SLOT_MID_Y;
function shroud_body_screw_x() = BODY_SCREWS;
function shroud_body_screw_y() = NAIL_Y;
