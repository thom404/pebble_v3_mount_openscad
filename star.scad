include <BOSL2/std.scad>
include <BOSL2/screws.scad>
// DeltaPlus99,  ver. 1.0, 2020-07-12
//

size=5;
type="T";    // F-fat , T-thin
  echo ("size=",size,type);

side=6*size;                              // edge - wall of frame
thickness=2.0+0.2*size;                   // thickness - wall of frame
mini=0.01;
radius4=side/2-thickness/sqrt(2)-mini;          // ex.r.hole (square walls)
radius3=side/2/sqrt(3)-thickness/sqrt(3)-mini;  // ex.r.hole (triangular walls)
//  echo(radius4=radius4, radius3=radius3);

heightP4=32*size;                // height - top part of point 4
heightP3=16*size;                // height - top part of point 3
heightM=1.5*size;                // height - middle part of point (M)
heightB=1.5*thickness;           // height - bottom part of point (B)
  echo(h_BM=heightB+heightM);

t_thickness=0.44;            // thickness - wall of point - top part - T
b_thickness=0.78;            // thickness - wall of point - bottom parts - B M
foot_height=0.8;             // height - foot of point
foot_width=2.8;              // width - foot of point
handle_w0=6.8;               // width - handle (max)
handle_r0=2.4;               // in.r.hole in handle (max)
handle_h0=heightM*3/4;       // height - handle

sideF=side/2*(1+sqrt(2));                              // edge of frame /2
sideP= type=="F" ? side+heightM*2*(sqrt(2)-1) : side;  // edge od point

handle_w=min(handle_w0,(side-2*thickness/sqrt(2))/3);
handle_r=min(handle_r0,handle_w/2/sqrt(2));
//  echo(handle_r=handle_r);
handle_h= size>=0 ? handle_h0 : 0.0;
//  echo(handle_h=handle_h);
handle_a=45;

translate([0,0,sideF])
// frame();
translate([size*10,0,-heightP3/2 + foot_height])
!point3();
translate([size*17,0,0])
point4();
translate([size*24,0,0])
pointH();
//


module point3() {    //  ==================  triangular point - 3  ============
rT=sideP/sqrt(3);
hT=heightP3;                // top
hM=heightM;                 // medium
hB=heightB;                 // bottom
rBM=radius3;
rM=rBM+0.13;                //  experience
rB=rBM+0.13-heightB/11;     //  experience
  echo(h_A=heightB,delta=rM-rB,rM-rBM,rB-rBM);
t_fn3=t_thickness*2;
b_fn3=b_thickness*2;
t_fn6=t_thickness*2/sqrt(3);
b_fn6=b_thickness*2/sqrt(3);
f_fn6=foot_width*2/sqrt(3);
union() {
translate([0,0,hB+hM+mini+mini])
  difference() {
    cylinder(hT,rT,0,$fn=3);
    cylinder(hT*(rT-t_fn3)/rT,rT-t_fn3,0,$fn=3);
  }
translate([0,0,hB+mini])
  difference() {
    intersection() {
      cylinder(hM,rM*2,rT,0,$fn=3);
      cylinder(hM,rM,rT,0,$fn=6);
    }
    intersection() {
      cylinder(hM,rM*2-b_fn3,rT-b_fn3,$fn=3);
      cylinder(hM,rM-b_fn6,rT-b_fn6,$fn=6);
    }
  }
*translate([0,0,hB+mini])
  difference() {
    c63(hM,rM,rT);
    c63(hM,rM-b_fn6,rT-b_fn3);
  }
difference() {
  cylinder(hB,rB,rM,$fn=6);
  cylinder(hB,rB-b_fn6,rM-b_fn6,$fn=6);
}
*hull() {
translate([0,0,hB+hM]) cylinder(w_min,r=rT,$fn=3);
translate([0,0,hB]) cylinder(w_min,r=rM,$fn=6);
}
difference() {
cylinder(hB,rB-b_fn6-mini,rB-b_fn6-mini+(rM-rB)/hB*foot_height,$fn=6);
threaded_rod(d=(rB-b_fn6-mini)*sqrt(2+sqrt(2))-1, l=hB, pitch=foot_height/3, internal=true, anchor=BOT, $slop=0.1, $fn=360);
// !cylinder(foot_height,r=rB-f_fn6,$fn=6);
}
}
*fwd(30)
    difference()
    {
        threaded_rod(d=(rB-b_fn6-mini)*sqrt(2+sqrt(2))-1, l=hB, pitch=foot_height/3, internal=false, anchor=BOT, $fn=360);
        fwd(1)
            cuboid([7,1.2,hB], anchor=BOT);

        back(1)
            cuboid([7,1.2,hB], anchor=BOT);
    }

}
//point3();


module point4() {    //  ======================  square point - 4  ============
rT=sideP/sqrt(2);
hT=heightP4;                // top
hM=heightM;                 // medium
hB=heightB;                 // bottom
rBM=radius4;
rM=rBM+0.10;                //  experience
rB=rBM+0.10-heightB/11;     //  experience
  echo(h_A=heightB,delta=rM-rB,rM-rBM,rB-rBM);
t_fn4=t_thickness*sqrt(2);
b_fn4=b_thickness*sqrt(2);
t_fn8=t_thickness*2/sqrt(2+sqrt(2));
b_fn8=b_thickness*2/sqrt(2+sqrt(2));
f_fn8=foot_width*2/sqrt(2+sqrt(2));
rotate(45)
union() {
translate([0,0,hB+hM+mini+mini])
  difference() {
    cylinder(hT,rT,0,$fn=4);
    cylinder(hT*(rT-t_fn4)/rT,rT-t_fn4,0,$fn=4);
  }
translate([0,0,hB+mini])
  difference() {
    intersection() {
      cylinder(hM,rM*sqrt(2),rT,$fn=4);
      cylinder(hM,rM,rT,$fn=8);
    }
    intersection() {
      cylinder(hM,rM*sqrt(2)-b_fn4,rT-b_fn4,$fn=4);
      cylinder(hM,rM-b_fn8,rT-b_fn8,$fn=8);
    }
  }
*translate([0,0,hB+mini])
  difference() {
    c84(hM,rM,rT);
    c84(hM,rM-b_fn8,rT-b_fn4);
  }
difference() {
  cylinder(hB,rB,rM,$fn=8);
  cylinder(hB,rB-b_fn8,rM-b_fn8,$fn=8);
}
*hull() {
  translate([0,0,hB+hM]) rotate(45) cylinder(w_min,r=rT,$fn=4);
  translate([0,0,hB]) cylinder(w_min,r=rM,$fn=8);
}
difference() {
cylinder(hB,rB-b_fn8-mini,rB-b_fn8-mini+(rM-rB)/hB*foot_height,$fn=8);
threaded_rod(d=(rB-b_fn8-mini)*sqrt(2+sqrt(2))-1, l=hB, pitch=foot_height/3, internal=true, anchor=BOT, $slop=0.2, $fn=360);
// cylinder(foot_height,r=rB-f_fn8,$fn=8);
}
}

*fwd(30)
    difference()
    {
        threaded_rod(d=(rB-b_fn8-mini)*sqrt(2+sqrt(2))-1, l=hB, pitch=foot_height/3, internal=false, anchor=BOT, $slop=0.2, $fn=360);
        
        fwd(2)
            cuboid([7,1.2,hB], anchor=BOT);

        back(2)
            cuboid([7,1.2,hB], anchor=BOT);
    }

}

//point4();


module pointH() {    //  =========================  top point - H  ============
rT=sideP/sqrt(2);
hT=heightP4;                // top
hM=heightM;                 // medium
hB=heightB;                 // bottom
rBM=side/sqrt(2)-thickness;
rM=rBM+0.05;                //  experience
rB=rBM+0.05-heightB/11;     //  experience
  echo(h_A=heightB,delta=rM-rB,rM-rBM,rB-rBM);
//cut_h=(cut_thickness+(rBM-rM)/sqrt(2))/(1+(r-rM)/sqrt(2)/hM);

t_fn4=t_thickness*sqrt(2);
b_fn4=b_thickness*sqrt(2);
f_fn4=foot_width*sqrt(2);
difference() {
rotate(45)
union() {
translate([0,0,hB+hM+mini+mini])
  difference() {
    cylinder(hT,rT,0,$fn=4);
    cylinder(hT*(rT-t_fn4)/rT,rT-t_fn4,0,$fn=4);
  }
translate([0,0,hB+mini])
  difference() {
    cylinder(hM,rM,rT,$fn=4);
    cylinder(hM,rM-b_fn4,rT-b_fn4,$fn=4);
  }
difference() {
  cylinder(hB,rB,rM,$fn=4);
  cylinder(hB,rB-b_fn4,rM-b_fn4,$fn=4);
}
*hull() {
  translate([0,0,hB+hM]) cylinder(w_min,r=rT,$fn=4);
  translate([0,0,hB]) cylinder(w_min,r=rM,$fn=4);
}
difference() {
cylinder(foot_height,rB-b_fn4-mini,rB-b_fn4-mini+(rM-rB)/hB*foot_height,$fn=4);
//  cylinder(foot_height,r=rB-f_fn4,$fn=4);
rotate(-45)
  cylinder(foot_height,r=rB,$fn=4);
}
}
x=handle_w+0.40;    //  experience
z=hB++handle_h+side/2*tan(handle_a)+0.00;
for (n=[0:3]) {
  rotate(n*90)
    rotate([90,0,0])
    linear_extrude(x,center=true) {
      polygon([[0,0],[z/tan(handle_a),0],[0,z]]);
    }
}
rotate(45)
  cylinder(hB+hM+hT,r=handle_r*sqrt(2),$fn=4);
}
}
//pointH();


module wall3() {    //  ====================  triangular wall - 3  ============
b=side/sqrt(3);
translate([b,0,thickness/2])
rotate(180)
difference() {
  cylinder(thickness,r=b,center=true,$fn=3);
  cylinder(thickness+2*mini,r=radius3,center=true,$fn=6);
}
//color("Blue")
*translate([b,0,heightB])
  rotate([0,180,0])
  point3();
}
//wall3();

module wall3B(angle) {
rotate(angle)
  translate([side/2,side/2,-sideF])
  rotate(-atan(sqrt(2)),[-1,1,0])
  rotate(45)
  wall3();
}
//wall3B(0);
module wall3T(angle) {
rotate(angle)
  translate([side/2,side/2,sideF])
  rotate(atan(sqrt(2))+180,[-1,1,0])
  rotate(-135)
  wall3();
}
//wall3T(0);

module wall4() {    //  ========================  square wall - 4  ============
b=side/2;
translate([b,0,thickness/2])
difference() {
  cube([side,side,thickness],center=true);
  cylinder(thickness+2*mini,r=radius4,center=true,$fn=8);
}
//color("Yellow")
*translate([b,0,heightB])
  rotate([0,180,0])
  point4();
}
//wall4();

module wall4B(angle){
rotate(angle)
  translate([side/2,0,-sideF])
  rotate([0,-45,0])
  wall4();
}
//wall4B(0);
module wall4M(angle){
rotate(angle)
  translate([sideF,0,-side/2])
  rotate([0,-90,0])
  wall4();
}
//wall4M(0);
module wall4T(angle){
rotate(angle)
  translate([sideF,0,side/2])
  rotate([0,-135,0])
  wall4();
}
//wall4T(0);


module handle0(angle) {    //  ==================  top handle - H  ============
rotate(angle)
translate([side/2,0,0]) {
  translate([-thickness/sqrt(2),-side/2,-thickness/sqrt(2)])
    cube([thickness/sqrt(2),side,thickness/sqrt(2)]);
  translate([-thickness/sqrt(2),-handle_w/2,0])
    cube([thickness/sqrt(2),handle_w,handle_h]);
  translate([0,-handle_w/2,handle_h])
    rotate([0,-(180-handle_a),0])
      cube([side/2/cos(handle_a),handle_w,thickness]);
}
}
//handle0(0);


module frame() {    //  ==================================  frame  ============
h=side/2*(1+sqrt(2));
translate([-side/2,0,-sideF])
  wall4();
*translate([side/2,0,side/2*(1+sqrt(2))])       //  top
  rotate([0,180,0])
  wall4();
*translate([0,0,side/2*(1+sqrt(2))-heightB])    //  top
  pointH();
for (n=[0:3]) wall4B(n*90);
for (n=[0:7]) wall4M(n*45);
for (n=[0:3]) wall4T(n*90);
for (n=[0:3]) wall3B(n*90);
for (n=[0:3]) wall3T(n*90);
translate([0,0,sideF])
difference() {
  intersection() {
    for (n=[0:3]) handle0(n*90);
    cube([2*side,2*side,2*handle_h+(side-handle_w)*tan(handle_a)],center=true);
  }
  cylinder(2*side,r=handle_r*sqrt(2),$fn=4);
}
}
//frame();

//  ========================================================  end  ============
//  ===========================================================================



//  =====================================================  add-on  ============

module c63(h,a,b) {
aX=a/2;
aY=a*sqrt(3)/2;
bX=b/2;
bY=b*sqrt(3)/2;
points=[[a,0,0],[aX,aY,0],[-aX,aY,0],[-a,0,0],[-aX,-aY,0],[aX,-aY,0],
  [b,0,h],[-bX,bY,h],[-bX,-bY,h]];
faces=[[0,1,2,3,4,5],[6,1,0],[6,7,1],[7,2,1],[7,3,2],[7,8,3],
  [8,4,3],[8,5,4],[8,6,5],[6,0,5],[6,8,7]];
polyhedron(points,faces);
}
//c63(heightM,radius3,sideP/sqrt(3));

module c84(h,a,b) {
c=a/sqrt(2);
points=[[a,0,0],[c,c,0],[0,a,0],[-c,c,0],[-a,0,0],[-c,-c,0],[0,-a,0],[c,-c,0],
  [b,0,h],[0,b,h],[-b,0,h],[0,-b,h]];
faces=[  [0,1,2,3,4,5,6,7],[8,1,0],[8,9,1],[9,2,1],[9,3,2],[9,10,3],
  [10,4,3],[10,5,4],[10,11,5],[11,6,5],[11,7,6],[11,8,7],[8,0,7],[8,11,10,9]];
polyhedron(points,faces);
}
//c84(heightM,radius4,sideP/sqrt(2));




//  ======================================================  notes  ============

//  ============  other handle  ============
module handle_() {
t=thickness*(1/sqrt(2)+sqrt(2));  //  thickness (diagonal)
w=2*thickness*3/2;                //  szerokosc uchwytu

translate([0,0,side*(1+sqrt(2))-thickness/sqrt(2)])
intersection() {
  difference() {
    cylinder(side-thickness*sqrt(2)+t,side-thickness*sqrt(2)+t,0,$fn=4);
    cylinder(side-thickness*sqrt(2),side-thickness*sqrt(2),0,$fn=4);
  }
  rotate(45)
    union() {
      cube([side*2,w,2*(side+thickness/sqrt(2))],center=true);
      cube([w,side*2,2*(side+thickness/sqrt(2))],center=true);
    }
  cube([side,side,2*(side+thickness/sqrt(2))-2*w/2*sqrt(2)],center=true);
}
//  th (diagonal) = th/sqrt(2)+th*sqrt(2) = th*(1/sqrt+sqrt(2)
//  th (horiz.) = (th/sqrt(2)+th*sqrt(2))/sqrt(2)=th*3/2;
}
//handle_()


//  ============  lighting  ============
//
*translate([0,0,handle_h+1]) {    // size 6
  cylinder(28,d=28,$fn=32);
  translate([0,0,28])
    cylinder(57,d=28,$fn=16);  // E14 white
}
*translate([0,0,handle_h+15]) {    // size 6
  cylinder(28,d=28,$fn=32);
  translate([0,0,28])
    cylinder(43,d=28,$fn=16);  // E14 white without hat
}
*translate([0,0,handle_h+30]) {     // size 6
//translate([0,0,handle_h+13]) {    // size 5
//translate([0,0,handle_h-5]) {     // size 4
  cylinder(35,d=18,$fn=32);
  translate([0,0,35])
    cylinder(26,d=18,$fn=16);  // G9
}
//


//  sin225=sqrt(2-sqrt(2))/2;
//  cos225=sqrt(2+sqrt(2))/2;
//  tan225=sqrt(2)-1;
//  cot225=sqrt(2)+1;

//  4: h=0.707107
//  6: h=0.866025
//  8: h=0.923880

//  heightB < thickness*(1+1/sqrt(2));                        // 1.70711
//  heightB < thickness*2;                                    // 2.0
//  heightB < thickness*(sqrt(3)/sqrt(2)+sqrt(2)/sqrt(3));    // 2.04124

//  radius4=15.6;    // v.1
//  radius3=8.4;     // v.1
//  handle_h=0;      // v.1



// threaded_rod(d=rB-b_fn6-mini+(rM-rB)/hB*foot_height, l=foot_height, pitch=pitch=foot_height/3, internal=true, anchor=BOT);