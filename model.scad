// Example model created from the OpenSCAD project template.
//
// The parameters below appear in OpenSCAD's Customizer. Replace them and the
// geometry with your own project, or point MODEL at another .scad file in the
// Makefile.

include <BOSL2/std.scad>


// module import_part(index) {
//     files = [
//         "/imports/Pebble_V3_A_oben_auf_Profil.stl",
//         "/imports/Pebble_V3_B_senkrechtes_Profil.stl",
//         "/imports/Pebble_V3_C_waagrechtes_Profil_seitlich.stl"
//     ];

//     assert(index-1 >= 0 && index-1 < len(files),
//            str("index out of range: ", index));

//     import(files[index]);
// }



/* [Spacing] */
// Space between stl imports
space_between_imports = 100; // [0:1:200]

module model() {
    import("./imports/Pebble_V3_B_senkrechtes_Profil.stl");

    left(space_between_imports)
        import("./imports/Pebble_V3_A_oben_auf_Profil.stl");


    right(space_between_imports)
        import("./imports/Pebble_V3_C_waagrechtes_Profil_seitlich.stl");

}

model();
