$fn=360;
$slop = 0.2;

/* [Size] */
width = 40;           //
depth = 200;          // 
thickness = 5;       //

/* [Features] */
hole_diameter = 4.5; // [1:0.5:20]
corner_radius = 4.5;   // [0:0.5:15]


/* [Joiners] */
dovetail_width = width/2;
dovetail_height = thickness;
dovetail_slide = depth;

/* [Wirehole] */
wirehole_diameter = dovetail_width + 1; //
wirehole_height = thickness + dovetail_height;

/* [Screw Holes see github.com/BelfrySCAD/BOSL2/wiki/screws.scad for reference] */
screw_spec = "M5";
screw_length = thickness*2;
screw_counterbore_depth = thickness;
screw_head = "flat";
screw_space_to_edge = 6;



/* Socket Mount */
bulb_hook_width = 8.5;
bulb_hook_depth = 26;
bulb_hook_thickness = 1.5;

screwhole_y1 = 5;
screwhole_y2 = 17;

clamping_thread_diameter = dovetail_width - 5;
clamping_thread_y_offset = 15;

socket_mount_width = width;
socket_mount_depth = bulb_hook_depth + clamping_thread_diameter + 2*clamping_thread_y_offset;
socket_mount_thickness = dovetail_height + 10; // Example value, replace with actual desired thickness


clamping_thread_length = socket_mount_thickness - dovetail_height;
clamping_screw_length = socket_mount_thickness - dovetail_height + 2;


y_position_bulb_hook = 10;


/* Clamping Screw */
head_d = socket_mount_width / 2 ;
head_h = 4;
n_ridges = socket_mount_width / 2;
ridge_w = 1.6;
ridge_d = 1.0;