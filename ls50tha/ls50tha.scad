include <BOSL2/std.scad>

include <etalon.scad>
include <helical_focus.scad>

module lenseCap() {
    length=4;
    diameter=85+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2), anchor=BOTTOM)
            children();
}

module lenseFront() {
    length=20.5;
    diameter=82.5+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2), anchor=BOTTOM, chamfer2=5)
            children();
}

module barrel() {
    length=178.7;
    diameter=70.1+tolerance;

    color_this("white")
        cyl(h=length, r=(diameter/2), anchor=BOTTOM)
            children();
}

module clamShell() {
    length=50+tolerance;
    diameter=89.7+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2), anchor=BOTTOM, chamfer=((89.7-70.05)/2)-5.5, chamfang=75)
            children();
}

module ls50tha() {
    back(50)
        right(35)
            rotate([90,0,0])
                rotate([0,90,0])
                    lenseCap()
                        attach(TOP, BOTTOM) lenseFront()
                            attach(TOP, BOTTOM) barrel() {
                                attach(TOP, BOTTOM) etalon()
                                    attach(TOP, BOTTOM) helicalFocus();
                                down(50+(tolerance/2)+7)
                                    attach(TOP, BOTTOM)
                                        clamShell()
                                        if (mount_dovetail) {
                                            position(BACK)
                                                fwd(5)
                                                    dovetail(anchor=FRONT);
                                        }
                            }
}

module drains() {
    translate([length/2,0,height/2])
        ycopies(l=width, n=ceil(width/25))
            rotate([90,0,90])
                cylinder(h=length+2, d=2, center=true);

    translate([length/2,0,height/2])
        xcopies(l=length, n=ceil(length/25))
            rotate([90,0,0])
                cylinder(h=width+2, d=2, center=true);

    translate([length/2,0,-(height/2)])
        ycopies(l=width, n=ceil(width/25))
            rotate([90,0,90])
                cylinder(h=length+2, d=2, center=true);

    translate([length/2,0,-(height/2)])
        xcopies(l=length, n=ceil(length/25))
            rotate([90,0,0])
                cylinder(h=width+2, d=2, center=true);
}
