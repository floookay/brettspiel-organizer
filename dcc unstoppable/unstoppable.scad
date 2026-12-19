// $fn = 36;
$fn = 360;

bx=200.5;
by=258;
bz=87;

// cx=98.5;
cz=63;
csz=71;

b=0.8;   // wall box
wb=0.86;   // wall box (2 lines 0.4mm nozzle)
wbp=1.27;   // wall box plus (4 lines 0.4mm nozzle)
cx=(bx-3*wb)/2;
wc=1.27;   // wall card seperator
wr=wb; // wall radius
wrt=12; // wall radius top


// crawler();
// floors();
// upgrades();
// tokencontainer((bx-2)/6);
cuplid();

module crawler() {
    x=bx;
    z=b+csz;
    left = [
        4,  // donut
        4,  // carl
        4,  // katia
        4,  // imani
        4,  // prepotente
        4,  // archie
        4,  // upcoming
        4,  // upcoming
        4,  // upcoming
        4,  // upcoming
    ];
    left_offset = [
        for (o = 0, i = 0; i < len(left); o = o+left[i], i = i+1) o + wc*i
    ];
    y=left_offset[len(left_offset)-1] + left[len(left)-1] + 2*wb;
    right = [
        16, // starting
        15,  // byoc
        4,  // upcoming
        4,  // upcoming
    ];
    right_offset = [
        for (o = 0, i = 0; i < len(right); o = o+right[i], i = i+1) o + wc*i
    ];

    csy=7.35;

    echo("crawler", y);
    difference() {
        cube_rounded([x,y,z]);
        // left
        for(i = [0 : len(left) - 1]) {
            translate(v = [wb,left_offset[i]+wb,b]) cube([cx, left[i], z]);
        }
        translate([wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 4*y, r = 1, $fn=6, center=true);
        translate([wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.5);
        translate([wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }

        // right
        for(i = [0 : len(right) - 1]) {
            translate(v = [wb+cx+wb,right_offset[i]+wb,b]) cube([cx, right[i], z]);
        }
        translate([wb+cx+wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,(y-csy-wb-wc)*2]) cylinder(h = 10, r = 1, $fn=6, center=true);
        translate([wb+cx+wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.45);
        translate([wb+cx+wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }
        translate([wb+cx+wb,y-wb-csy,b]) cube([(cx-wc)/2,csy,z]);
        translate([x-(cx-wc)/2-wb,y-wb-csy,b]) cube([(cx-wc)/2,csy,z]);
    }
}

module floors() {
    x=bx;
    z=b+csz;
    left = [
        3,  // stairs
        9,  // additional
        14, // floor 1
        15, // floor 2
        20, // floor 3
        14, // floor 4
    ];
    left_offset = [
        for (o = 0, i = 0; i < len(left); o = o+left[i], i = i+1) o + wc*i
    ];
    y=left_offset[len(left_offset)-1] + left[len(left)-1] + 2*wb;
    f=((y-wb*2)-4*wc)/5;
    right = [
        f,  // floor 5
        f,  // floor 6
        f,  // floor 7
        f,  // floor 8
        f,  // floor 9
    ];
    right_offset = [
        for (o = 0, i = 0; i < len(right); o = o+right[i], i = i+1) o + wc*i
    ];

    echo("floors", y);
    difference() {
        cube_rounded([x,y,z]);
        // left
        for(i = [0 : len(left) - 1]) {
            translate(v = [wb,left_offset[i]+wb,b]) cube([cx, left[i], z]);
        }
        translate([wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 4*y, r = 1, $fn=6, center=true);
        translate([wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.5);
        translate([wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }

        // right
        for(i = [0 : len(right) - 1]) {
            translate(v = [wb+cx+wb,right_offset[i]+wb,b]) cube([cx, right[i], z]);
        }
        translate([wb+cx+wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 10, r = 1, $fn=6, center=true);
        translate([wb+cx+wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.45);
        translate([wb+cx+wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }
    }
}

module upgrades() {
    x=bx;
    z=b+csz;
    left = [
        16+6,  // upgrades
        6+4, // level 1
        8+4, // level 2
    ];
    left_offset = [
        for (o = 0, i = 0; i < len(left); o = o+left[i], i = i+1) o + wc*i
    ];
    y=left_offset[len(left_offset)-1] + left[len(left)-1] + 2*wb;
    right = [
        7+4, // level 3
        6+5, // level 4
        6+4.7,  // level 5
        6+4,  // level 6
    ];
    right_offset = [
        for (o = 0, i = 0; i < len(right); o = o+right[i], i = i+1) o + wc*i
    ];

    echo("upgrades", y);
    difference() {
        cube_rounded([x,y,z]);
        // left
        for(i = [0 : len(left) - 1]) {
            translate(v = [wb,left_offset[i]+wb,b]) cube([cx, left[i], z]);
        }
        translate([wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 4*y, r = 1, $fn=6, center=true);
        translate([wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.5);
        translate([wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }

        // right
        for(i = [0 : len(right) - 1]) {
            translate(v = [wb+cx+wb,right_offset[i]+wb,b]) cube([cx, right[i], z]);
        }
        translate([wb+cx+wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 10, r = 1, $fn=6, center=true);
        translate([wb+cx+wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.45);
        translate([wb+cx+wb+cx/2,wb,z-30]) union() {
            rotate([-90,0,0]) resize([cx,cx/3,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
            translate([-cx/2,0,0]) cube([cx,y-2*wb,z]);
        }
    }
}

echo(by - (53.15 + 83.07 + 48.26)); // 73.52 -> 70
t=70;


module tokencontainer(h=30) {
    z=b+csz;
    r=10;
    o=t/2;
    difference() {
        cube_chamfered([t,z,h],r=r);
        translate([wbp,wbp,wbp]) cube_chamfered([t-2*wbp,z-2*wbp,h-2*wbp],r=r-wbp);
        translate([-10,z/4,wbp]) cube([20,z/2,h-2*wbp]);
    }
}

module cuplid() {
    z=5;
    r2=70/2;
    r1=r2+0.3;
    difference() {
        translate([0,0,-0.6]) cylinder(h = z, r1=r1+wb, r2=r2+wb);
        cylinder(h = z, r1=r1, r2=r2);
        translate([-r2/2,-r2-10,0]) cube([r2,r2*2+20,z]);
        rotate([0,0,90]) translate([-r2/2,-r2-10,0]) cube([r2,r2*2+20,z]);
    }
}

module hexcorner(h,r) {
    cylinder(h = h, r = r, $fn=6, center=true);
    translate([r,0,0]) difference() {
        cylinder(h=h, r=wrt/cos(30)/2, center=true);
        translate([wrt/cos(30)*cos(60), wrt/cos(30)*sin(60), 0]) cylinder(h=h, r=wrt, center=true);
    }
    mirror([1,0,0]) translate([r,0,0]) difference() {
        cylinder(h=h, r=wrt/cos(30)/2, center=true);
        translate([wrt/cos(30)*cos(60), wrt/cos(30)*sin(60), 0]) cylinder(h=h, r=wrt, center=true);
    }
}
module translate_polar(r, a) {
    translate([r*cos(a), r*sin(a), 0]) children();
}

module cube_chamfered(v, r=2*wb, center=false){
    difference() {
        cube(v);
        rotate([0,0,45]) cube([r,r,v[2]*2+2],center=true);
        translate([v[0],0,0]) rotate([0,0,45]) cube([r,r,v[2]*2+2],center=true);
        translate([v[0],v[1],0]) rotate([0,0,45]) cube([r,r,v[2]*2+2],center=true);
        translate([0,v[1],0]) rotate([0,0,45]) cube([r,r,v[2]*2+2],center=true);
    }
}

module cube_rounded(v, r=wb, center=false){
    translate(center==true ? [r-v[0]/2,r-v[1]/2,-v[2]/2] : [r,r,0])
    union(){
        cylinder(h = v[2], r = r);
        translate(v = [0,v[1]-2*r,0]) cylinder(h = v[2], r = r);
        translate(v = [v[0]-2*r,v[1]-2*r,0]) cylinder(h = v[2], r = r);
        translate(v = [v[0]-2*r,0,0]) cylinder(h = v[2], r = r);
        translate(v = [-r,0,0]) cube([v[0],v[1]-2*r,v[2]]);
        translate(v = [0,-r,0]) cube([v[0]-2*r,v[1],v[2]]);
    }
}
module tray_rounded(v, r=3, center=false){
    translate(center==true ? [r-v[0]/2,r-v[1]/2,-v[2]/2] : [r,r,0])
    translate(v = [0,0,r]) hull(){
        cylinder(h = v[2]-r, r = r);
        sphere(r = r);
        translate(v = [0,v[1]-2*r,0]) cylinder(h = v[2]-r, r = r);
        translate(v = [0,v[1]-2*r,0]) sphere(r = r);
        translate(v = [v[0]-2*r,v[1]-2*r,0]) cylinder(h = v[2]-r, r = r);
        translate(v = [v[0]-2*r,v[1]-2*r,0]) sphere(r = r);
        translate(v = [v[0]-2*r,0,0]) cylinder(h = v[2]-r, r = r);
        translate(v = [v[0]-2*r,0,0]) sphere(r = r);
    }
}