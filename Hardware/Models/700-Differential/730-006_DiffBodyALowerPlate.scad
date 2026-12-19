// #730-006 Diff Body A Lower Plate — parametric source ("revised" only).
// Diff Body A's lower plate, made its own part so that a closed C-301 loop can
// be fitted round the Diff Shaft Pulley in Body A's chamber (specs/009 DC-12).
// It carries J4's 6703 on the Diff Gear Shaft's rear journal, the four windows
// under the end-stop pockets, K1's pad with the tie's nuts, and the L3 bosses'
// wings with the L3 Body A Collar's upper adjusters' nuts, and takes the web's
// foot in a pocket in its top face.
//
// 730-001_DiffBodyA.scad § THE LOWER PLATE owns the split, the key and how the
// plate is held: this file draws the plate from there, in Body A's frame, so
// the assemblies place it as they place Body A. Nothing is added to hold it:
// #824's two M2 tie screws draw it on.
//
// FITS (../print_fit.scad): the 6703's seat press, the key's pocket slip, and
// the tie's and the adjusters' screws slip, all as 730-001 states them.
//
// PRINT. On K1's pad's face (z -3.9), the plate's underside 3.9 over the bed
// on support everywhere outside the pad, as Body A printed whole; the pocket,
// the seat and the windows open upward. The tie's two nut traps open onto the
// bed through K1's pad's face, so their lead-ins print first; the adjusters'
// traps and holes open upward onto the split face, each trap's closed end a
// corner of the hex at its foot.

include <diff_params.scad>   // BOSL2, and $fn, so the plate's circle is faceted as Body A's is
use <730-001_DiffBodyA.scad>

diff_body_a_lower_plate();
echo(body_a_lower_plate_box = body_a_lower_plate_box());   // render.rs --verify checks it against the render
