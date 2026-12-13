$fn = 36;

bx=201;
by=258;
bz=87;

cx=98;
cz=63;
csz=71;

b=0.8;   // wall box
wb=2;   // wall box
wc=1.6;   // wall card seperator
wm=bx-2*cx-2*wb;    // wall midsection
wr=wb; // wall radius
wrt=12; // wall radius top


crawler();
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
    ];
    right = [
        15, // starting
        2,  // stairs
        10,  // byoc
    ];
    y=36;


    difference() {
        cube_rounded([x,y,z]);
        // left
        left_offset = [
            for (o = 0, i = 0; i < len(left); o = o+left[i], i = i+1) o + wc*i
        ];
        echo(left_offset);
        for(i = [0 : len(left) - 1]) {
            translate(v = [wb,left_offset[i]+wb,b]) cube([cx, left[i], z]);
        }
        translate([wb+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 4*y, r = 1, $fn=6, center=true);
        translate([wb+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.5);
        translate([wb+cx/2,wb,z]) rotate([-90,0,0]) resize([cx,cx*0.8,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);

        // right
        right_offset = [
            for (o = 0, i = 0; i < len(right); o = o+right[i], i = i+1) o + wc*i
        ];
        echo(right_offset);
        for(i = [0 : len(right) - 1]) {
            translate(v = [wb+cx+wm,right_offset[i]+wb,b]) cube([cx, right[i], z]);
        }
        translate([wb+cx+wm+cx/2,0,0]) rotate([90,0,0]) resize([cx*0.6,30,4*y]) cylinder(h = 4*y, r = 1, $fn=6, center=true);
        translate([wb+cx+wm+cx/2,0,z]) rotate([-90,0,0]) hexcorner(h = 4*y, r = z*0.45);
        translate([wb+cx+wm+cx/2,wb,z]) rotate([-90,0,0]) resize([cx,cx*0.8,y-2*wb]) cylinder(h = y-2*wb, r = 1, $fn=6);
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