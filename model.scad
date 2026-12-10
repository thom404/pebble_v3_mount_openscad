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


$fn=360;

/* [Constants] */
printer_slop = 0.2; // [0:.05:5]

$slop = printer_slop;

/* [Body] */
width = 40;           // [0:1:500]
depth = 85;          // [0:1:500]
thickness = 5;       // [0:1:50]
corner_radius = 4.5;   // [0:0.5:15]


/* [Joiners] */
dovetail_width = width*.66;
dovetail_height = thickness; // [0:1:50]
dovetail_slide = depth;
dovetail_taper_angle = 2; // [0:.1:4]

/* [Wirehole] */
wirehole_diameter = dovetail_width + 1; //
wirehole_height = thickness + dovetail_height;

/* [Screw Holes see github.com/BelfrySCAD/BOSL2/wiki/screws.scad for reference] */
screw_spec = "M5";
screw_length = thickness*2;
screw_counterbore_depth = thickness;
screw_head = "flat";
screw_space_to_edge = 6;

/* [wire Channel] */
wire_diameter = 5; // [0:0.1:15]


module  joinWallplateAndDovetail() {
        union() {
            translate([0, 0, thickness])
                maleDovetail();

            cuboid(
                [width, depth, thickness],
                rounding = corner_radius,
                edges = "Z",
                anchor = BOT
            );
        }
}

module screws() {
    union() {
    translate([width/2 - screw_space_to_edge, depth/2 - screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([-width/2 + screw_space_to_edge, depth/2 - screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([-width/2 + screw_space_to_edge, -depth/2 + screw_space_to_edge, thickness*2 ])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([width/2 - screw_space_to_edge, -depth/2 + screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);
    }
}


module maleDovetail() {
    dovetail("male", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor = BOT, taper=dovetail_taper_angle);
}


module wallplate() {

    wire_z = thickness+dovetail_height-wire_diameter/3;

    difference() {
        joinWallplateAndDovetail();
        screws();
        wire_bundle([[0,-depth/2 -1,wire_z], [0,0,wire_z], [0,depth/2+1,wire_z]], rounding=10, wires=1, wirediam=wire_diameter);
    }
}

module base_stl() {
    import(file = "./imports/obj_2_Bottom.stl");
}

base_stl();


wallplate();