include <BOSL2/std.scad>
include <BOSL2/joiners.scad>

module etalonA() {
    length=43.5;
    diameter=76+tolerance;

    color_this("red")
        cyl(h=length, r=(diameter/2), anchor=BOTTOM)
            children();
}

module etalonB() {
    length=15;
    diameter=43+tolerance;

    color_this("Gold")
        cyl(h=length, r=(diameter/2))
            children();
}

module etalonC() {
    length=59;
    diameter=52+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2))
            children();
}

module etalonD() {
    length=9+tolerance;
    diameter=35+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2))
            children();
}

module dovetail(anchor=CENTER) {
    height=43.8+tolerance;
    length=140+tolerance;
    width=15+tolerance;

    color_this("DimGray")
        cuboid([height,width,length], anchor=anchor)
            children();
}

module etalon() {
    etalonA() {
        right(10) attach(LEFT, BOTTOM) etalonB()
            attach(TOP, BOTTOM) etalonC()
                attach(TOP, BOTTOM) etalonD();
        children();
    }
}
