include <BOSL2/std.scad>
include <BOSL2/joiners.scad>

module focusDial() {
    length=32.2;
    diameter=49+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2))
            children();
}

module focusThread() {
    length=15+tolerance;
    diameter=42+tolerance;

    color_this("DimGray")
        cyl(h=length, r=(diameter/2))
            children();
}

module helicalFocus() {
    focusDial()
        attach(TOP, BOTTOM) focusThread();
}
