include <BOSL2/std.scad>

module cutouts() {
    ls50tha();
    b600a();
    drains();
}

module topLeft() {
    difference() {
        #right(split/2)
            up(height/4)
                cuboid([split,width,height/2], rounding=15, except=[RIGHT,BOTTOM]);
        if(!$preview) {
            cutouts();
        }
    }
}

module bottomLeft() {
    difference() {
        #right(split/2)
            down(height/4)
                cuboid([split,width,height/2], rounding=15, except=[RIGHT,TOP]);
        if(!$preview) {
            cutouts();
        }
    }
}

module topRight() {
    difference() {
        #right(split+(length-split)/2)
            up(height/4)
                cuboid([length-split,width,height/2], rounding=15, except=[LEFT,BOTTOM]);
        if(!$preview) {
            cutouts();
        }
    }
}


module bottomRight() {
    difference() {
        #right(split+(length-split)/2)
            down(height/4)
                cuboid([length-split,width,height/2], rounding=15, except=[LEFT,TOP]);
        if(!$preview) {
            cutouts();
        }
    }
}
