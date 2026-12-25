$fn=36;
w=1.2;

topper();
module topper() {
    x1=75-1;
    x2=90-1;
    x1a=225;
    x2a=210;
    t=5;
    y=68;
    z1=9;
    z2=16.8;
    cx=68;
    cy=46;
    cz=11;
    b=1;
    r=28/2;
    br=(y-4*r)/3;

    difference() {
        union() {
            hull() {
                translate([0,y-0.01,0]) cube([x1,0.01,z2]);
                translate([0,0,0]) cube([x2,0.01,z2]);
            }
            translate([0,0,z1]) hull() {
                translate([0,y-0.01,0]) cube([x1a,0.01,z2-z1]);
                translate([0,0,0]) cube([x2a,0.01,z2-z1]);
            }
            hull() {
                translate([x1a-t,y-0.01,0]) cube([t,0.01,z2]);
                translate([x2a-t,0,0]) cube([t,0.01,z2]);
            }
        }
        translate([b,0,b]) cube([cx,cy,cz]);
        translate([b+6,0,-1]) cube([cx-2*6,cy,cz]);
        translate([b+cx/2,0,0]) cylinder(h=z2,r=15);

        translate([x1+r,y-r-br,z2-7]) union() {
            vote(r);
            translate([0,-2*r-br,0]) vote(r);
            translate([br+41,0,0]) {
                vote(r);
                translate([0,-2*r-br,0]) vote(r);
                translate([br+41,0,0]) {
                    vote(r);
                    translate([0,-2*r-br,0]) vote(r);
                }
            }
        }
    }
}
module vote(r=r) {
    x=41;
    translate([0,0,-5]) cylinder(h = 20, r = r-3);
    cylinder(h = 20, r = r);
    translate([0,-r,0]) cube([x-r,2*r,20]);
}

// lid();
module tray1() {
    b=1;
    bw=3;
    x=123;
    y=153;
    z=14+bw;
    r=10;
    difference() {
        hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-bw]) hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-0.8]) cube([x,y,z]);
        translate([bw,bw,b]) tray_rounded([x-2*bw,(y-2*bw)/2-w/2,z], r=r-bw);
        translate([bw,bw+(y-2*bw)/2+w/2,b]) tray_rounded([x-2*bw,(y-2*bw)/2-w/2,z], r=r-bw);
    }
}
module tray2() {
    b=1;
    bw=3;
    x=123;
    y=153;
    z=14+bw;
    r=10;
    difference() {
        hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-bw]) hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-0.8]) cube([x,y,z]);
        xt=x-2*bw;
        yt=y-2*bw;
        ot=5;
        translate([bw,bw,b]) difference() {
            tray_rounded([xt,yt,z], r=r-bw);
            translate([0,yt/2-w/2-ot,0]) cube([xt,w,z]);
            translate([xt/2-w/2+ot,yt/2-w/2-ot,0]) cube([w,yt,z]);
        }
    }
}
module tray3() {
    b=1;
    bw=3;
    x=123;
    y=153;
    z=10.3+bw;
    r=10;
    difference() {
        hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-bw]) hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-0.8]) cube([x,y,z]);
        xt=x-2*bw;
        yt=(y-2*bw-2*w)/3;
        ot=5;
        translate([bw,bw,b]) union() {
            tray_rounded([xt,yt,z], r=r-bw);
            translate([0,yt+w,0]) tray_rounded([xt,yt,z], r=r-bw);
            translate([0,yt+w+yt+w,0]) tray_rounded([xt,yt,z], r=r-bw);
        }
    }
}
module tray4()
{
    b=1;
    bw=3;
    x=123;
    y=153;
    z=25;
    r=10;
    og=6*(28/2+0.1)+11.5;
    rg=12.9;
    difference() {
        hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-bw]) hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([0,0,z-0.8]) cube([x,y,z]);
        translate([x,og,z]) sphere(r=rg);

        od=20;
        ot1y=(y-2*bw)/2;
        ot1x=(x-2*bw-od)/2;
        translate([0,0,b]) difference() {
            union() {
                translate([bw,bw+ot1y+b/2,0]) tray_rounded([ot1x-b,ot1y-b/2,z], r=r-bw);
                translate([bw+ot1x,bw+ot1y+b/2,0]) tray_rounded([od,ot1y-b/2,z], r=r-bw);
                translate([bw+ot1x+od+b,bw+ot1y+b/2,0]) tray_rounded([ot1x-b,ot1y-b/2,z], r=r-bw);
            }
            translate([x,og,z]) sphere(r=rg+b*2);
        }
        translate([0,0,b]) translate([bw,bw,0]) tray_rounded([26.5+2*(r-bw),ot1y-b/2,z], r=r-bw);
        translate([26.5+2*(r-bw)+b,0,b]) translate([bw,bw,0]) tray_rounded([26.5+2*(r-bw)-6.5,ot1y-b/2,z], r=r-bw);
        translate([(26.5+2*(r-bw)+b)+26.5+2*(r-bw)-6.5+b,0,b]) translate([bw,bw,0]) tray_rounded([26.5+2*(r-bw),ot1y-b/2,z], r=r-bw);
    }
}
module lid() {
    b=1;
    bw=3;
    x=123;
    y=153;
    z=bw+1;
    r=10;
    og=6*(28/2+0.1)+11.5;
    rg=12.9;
    difference() {
        hull() {
            translate([bw,bw,0]) cube_rounded([x-2*bw,y-2*bw,z], r=r-bw);
            translate([0,0,bw]) cube_rounded([x,y,z-bw], r=r);
        }
        translate([x,og,0]) cylinder(h=z,r=rg);
    }
}

// tokens2();
module tokens2() {
    y=153;
    z=63.4;
    s=28;
    m=10;
    x=m+28+m+28+m;
    b=1;
    difference() {
        cube([x,y,z]);
        // tokens
        translate([m,m,b]) union() {
            cube([28,20,100]);
            translate([0,20+m,0]) {
                cube([28,30.5,100]);
                translate([0,30.5+m,0]) {
                    cube([28,50,100]);
                }
            }            
            translate([m+28,0,0]) {
                cube([28,37,100]);
                translate([(28-24.8)/2,37+m,0]) {
                    cube([24.8,24,100]);
                    translate([(24.8-32)/2,24+m,0]) {
                        cube([32,22,100]);
                    }
                }
            }
        }
    }
}
module tokens1() {
    y=153;
    t=0.1;
    r=28/2+t;
    rh=30/2;
    h=cos(30)*r;
    z=63.4;
    b=1;
    ox=0.8;

    o=6*r+h;
    difference() {
        union() {
            hull() {
                translate([0,o,0]) cube([4*r+ox,y-o,z]);
                translate([r,5*r+2*ox,0]) cylinder(h=z, r=r);
                translate([3*r+ox,5*r+2*ox,0]) cylinder(h=z, r=r);
            }
            translate([r+ox/2,0,0]) cube([2*r,y,z]);
            hull() {
                translate([r,r,0]) cylinder(h=z, r=r);
                translate([3*r+ox,r,0]) cylinder(h=z, r=r);
                translate([r,3*r+ox,0]) cylinder(h=z, r=r);
                translate([3*r+ox,3*r+ox,0]) cylinder(h=z, r=r);
            }
        }
        oz=3.5;
        translate([0,0,b]) union() {
            cylinder(h=z, r=r+oz);
            translate([4*r+ox,0,0]) cylinder(h=z, r=r+oz);
            translate([0,4*r+1.5*ox,0]) resize([2*r,2*r+ox+2*oz,z]) cylinder(h=z, r=r+oz);
            translate([4*r+ox,4*r+1.5*ox,0]) resize([2*r,2*r+ox+2*oz,z]) cylinder(h=z, r=r+oz);

            translate([r,r,0]) cylinderplus(h=z, r=r);
            translate([3*r+ox,r,0]) cylinderplus(h=z, r=r);
            translate([r,3*r+ox,0]) cylinderplus(h=z, r=r);
            translate([3*r+ox,3*r+ox,0]) cylinderplus(h=z, r=r);
            translate([r,5*r+2*ox,0]) cylinderplus(h=z, r=r);
            translate([3*r+ox,5*r+2*ox,0]) cylinderplus(h=z, r=r);
            translate([h+2*r+ox/2,7*r+18.5,0]) rotate([0,0,-90]) union() {
                translate([sin(30)*r,-h,-5]) rotate([0,0,90]) cylinder(h=z, r=rh, $fn=6);
                cylinder(h=z, r=rh, $fn=6);
                translate([0,-2*h,0]) cylinder(h=z, r=rh, $fn=6);
                translate([sin(30)*r+r,-h,0]) cylinder(h=z, r=rh, $fn=6);
            }
            intersection() {
                translate([w,w,0]) cube([4*r-2*w,y-2*w,z]);
                translate([2*r+ox/2,10*r-2,0]) rotate([0,0,-90]) union() {
                    cylinder(h=z, r=rh, $fn=6);
                    translate([0,-2*h,0]) cylinder(h=z, r=rh, $fn=6);
                    translate([0,2*h,0]) cylinder(h=z, r=rh, $fn=6);
                    translate([-r,0,0]) {
                        cylinder(h=z, r=rh, $fn=6);
                        translate([0,-2*h,0]) cylinder(h=z, r=rh, $fn=6);
                        translate([0,2*h,0]) cylinder(h=z, r=rh, $fn=6);
                    }
                }
            }
            rg=12.9;
            translate([0,6*r+11.5,rg]) {
                sphere(r=rg);
                cylinder(h=z, r=rg);
            }
            translate([4*r+ox,6*r+11.5,rg]) {
                sphere(r=rg);
                cylinder(h=z, r=rg);
            }

        }
    }
}
module cylinderplus(h,r) {
    translate([0,0,-5]) cylinder(h=h, r=r-5);
    cylinder(h=h, r=r);
}

module cube_rounded(v, r=3, center=false){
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