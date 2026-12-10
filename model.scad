// Example model created from the OpenSCAD project template.
//
// The parameters below appear in OpenSCAD's Customizer. Replace them and the
// geometry with your own project, or point MODEL at another .scad file in the
// Makefile.

include <BOSL2/std.scad>

/* [Size] */
width = 50;          // [10:1:200]
depth = 30;          // [10:1:200]
thickness = 6;       // [1:0.5:50]

/* [Features] */
hole_diameter = 4.5; // [1:0.5:20]
corner_radius = 3;   // [0:0.5:15]

module model() {
    difference() {
        cuboid(
            [width, depth, thickness],
            rounding = corner_radius,
            edges = "Z",
            anchor = BOT
        );
        cyl(d = hole_diameter, h = thickness + 0.2, anchor = BOT);
    }
}

model();
