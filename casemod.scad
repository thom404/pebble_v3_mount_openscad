include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>
include <parameters.scad>
include <BOSL2/wiring.scad>

// Example model created from the OpenSCAD project template.
//
// The parameters below appear in OpenSCAD's Customizer. Replace them and the
// geometry with your own project, or point MODEL at another .scad file in the
// Makefile.

/* [Spacing] */
// // Space between stl imports
// space_between_imports = 100; // [0:1:200]



/* [Special variables] */
printer_slop = 0.2; // [0:.05:5]
number_of_segments = 360; // [0:1:360]


$fn=number_of_segments;
$slop = printer_slop;

module import_case() {
    import(file = "./Housing.stl");
}


stl_offset = 21.7;
caseL = 118;
// fwd(stl_offset)
// left(stl_offset + caseL/2)
//     import_case();

module respeaker_light() {

    platine_L = 86;
    platine_B = 35;
    platine_H = 13;

    cable_cutout_l = 40;

    cuboid([platine_L,platine_B,platine_H], anchor=BOT);
    left(platine_L/2+cable_cutout_l/2)
        recolor("red")
        cuboid([cable_cutout_l,platine_B,13], anchor=BOT, );
}

respeaker_light();
