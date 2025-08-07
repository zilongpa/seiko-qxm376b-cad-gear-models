include <BOSL2/std.scad>
include <BOSL2/gears.scad>

gear_thickness = 2.5;
gear_outer_diameter = 68.25;
gear_outer_radius = gear_outer_diameter / 2;
gear_teeth = 48;
gear_mod = gear_outer_diameter / (gear_teeth + 2);
lid_height = 9.15;
lid_thickness = 1.75;
lid_outer_diameter = 24.2;
lid_width = 17.3;
wall_thickness = 1.5;
pillar_height = 11.0;
pillar_outer_diameter = 10.7;
pillar_inner_diameter = 6.4;
cube_width = 4.5;
cube_length = 8.5;
stick_width = 1.23;
stick_length = 1.9;
stick_height = 11.43;
socket_inner_diameter = 4.8;
socket_outer_diameter = 6.5;
socket_height = 4.0;
hole_diameter = 2.2;
extra_space_diameter = hole_diameter * 2.5;

difference(){
union(){
    difference() {
  union() {
    difference() {
      union() {
        up(gear_thickness / 2) {
          spur_gear(mod=gear_mod, teeth=48, thickness=gear_thickness, pressure_angle=14.5, $fn=256);
        }
        intersection() {
          cylinder(h=lid_height, r=lid_outer_diameter / 2, $fn=256);
          cube([lid_width, gear_outer_diameter, (lid_height + gear_thickness) * 2], center=true);
        }
      }
      down(1) {
        intersection() {
          cylinder(h=lid_height - lid_thickness + 1, r=lid_outer_diameter / 2 - wall_thickness, $fn=256);
          cube([lid_width - wall_thickness * 2, gear_outer_diameter, (lid_height + gear_thickness) * 2], center=true);
        }
      }
    }
    down(pillar_height - lid_height) {
      cylinder(h=pillar_height - lid_thickness / 2, r=pillar_outer_diameter / 2, $fn=256);
    }
  }
  cylinder(h=(lid_height + gear_thickness) * 2, r=pillar_inner_diameter / 2, $fn=256, center = true);

  translate([-9.3, 0, 0]) {
    cuboid([cube_width, cube_length, 50], rounding=1, $fn=128);
  }
  translate([9.3, 0, 0]) {
    cuboid([cube_width, cube_length, 50], rounding=1, $fn=128);
  }

}

translate([-7.0, -stick_length / 2, lid_height - 0.01]) {
  cube([stick_width, stick_length, stick_height + 0.01]);
}

translate([7.0 - stick_width, -stick_length / 2, lid_height - 0.01]) {
  cube([stick_width, stick_length, stick_height + 0.01]);
}

translate([0, -8.5, lid_height-0.01]) {
    difference(){
        cylinder(h=socket_height+0.01, r=socket_outer_diameter / 2, $fn=256);
    cylinder(h=100, r=socket_inner_diameter / 2, $fn=256);
        }
}
translate([0, 8.5, lid_height-0.01]) {
    difference(){
        cylinder(h=socket_height+0.01, r=socket_outer_diameter / 2, $fn=256);
    cylinder(h=100, r=socket_inner_diameter / 2, $fn=256);
        }
}
}
  translate([0, -8.5, 0]) {
    cylinder(h=100, r=hole_diameter / 2, $fn=256);
  }
  translate([0, -8.5, -0.01]) {
    cylinder(h=lid_height-lid_thickness+0.01, r=extra_space_diameter / 2, $fn=256);
  }
}