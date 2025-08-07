include <BOSL2/std.scad>
include <BOSL2/gears.scad>

gear_thickness = 4.0;
gear_outer_diameter = 68.25;
gear_outer_radius = gear_outer_diameter / 2;
gear_teeth = 48;
gear_mod = gear_outer_diameter / (gear_teeth + 2);
lid_height = 13.40;
lid_thickness = 1.5;
wall_thickness = 1.35;
wall_inner_radius = gear_outer_radius - 4.75;
protrusion_thickness = 1.5;
protrusion_length = 2.75;
bottom_thin_pillar_outer_diameter = 10.25;
bottom_thin_pillar_inner_diameter = 6.4; // 6.8
upper_pillar_height = 11.10;
upper_pillar_outer_diameter = 12.25;
upper_pillar_inner_diameter = 10;
bottom_fat_pillar_height = 3.7;
bottom_thin_pillar_height = 10.0;
left_hole_diameter = 3.0;
bottom_hole_diameter = 2.0;
cube_width = 4.5;
cube_length = 8.5;
stick_width = 1.23;
stick_length = 1.9;
stick_height = 11.43;

difference() {
  union() {
    difference() {
      union() {
        up(gear_thickness / 2) {
          spur_gear(mod=gear_mod, teeth=48, thickness=gear_thickness, pressure_angle=14.5, $fn=256);
        }
        cylinder(h=lid_height, r=wall_inner_radius + wall_thickness, $fn=256);
      }
      down(1) {
        cylinder(h=lid_height - lid_thickness + 1, r=wall_inner_radius, $fn=256);
      }
    }
    up(lid_height - bottom_fat_pillar_height - lid_thickness - 1) {
      cylinder(h=bottom_fat_pillar_height + 1, r=upper_pillar_outer_diameter / 2, $fn=256);
    }

    up(lid_height - bottom_fat_pillar_height - lid_thickness - bottom_thin_pillar_height) {
      cylinder(h=bottom_thin_pillar_height + 1, r=bottom_thin_pillar_outer_diameter / 2, $fn=256);
    }

    up(lid_height - 1) {
      cylinder(h=upper_pillar_height + 1, r=upper_pillar_outer_diameter / 2, $fn=256);
    }
  }
  union() {
    up(lid_height - bottom_fat_pillar_height - lid_thickness - bottom_thin_pillar_height - 1) {
      cylinder(h=bottom_thin_pillar_height + 3, r=bottom_thin_pillar_inner_diameter / 2, $fn=256);
    }
    up(lid_height - bottom_fat_pillar_height - lid_thickness) {
      cylinder(h=bottom_fat_pillar_height + lid_thickness + upper_pillar_height + 1, r=upper_pillar_inner_diameter / 2, $fn=256);
    }
  }
  translate([-25, 0, 0]) {
    cylinder(h=100, r=left_hole_diameter / 2, $fn=256);
  }
  translate([0, -9, 0]) {
    cylinder(h=100, r=bottom_hole_diameter / 2, $fn=256);
  }
  translate([-8.2, 8, 0]) {
    cuboid([cube_width, cube_length, 50], rounding=0.5, $fn=128);
  }
  translate([8.2, 8, 0]) {
    cuboid([cube_width, cube_length, 50], rounding=0.5, $fn=128);
  }
}

translate([-protrusion_thickness / 2, wall_inner_radius - protrusion_length - 0.01, 0]) {
  cube([protrusion_thickness, protrusion_length + 0.01, lid_height]);
}

translate([-5.9, 6.75, lid_height - 0.01]) {
  cube([stick_width, stick_length, stick_height + 0.01]);
}

translate([5.9 - stick_width, 6.75, lid_height - 0.01]) {
  cube([stick_width, stick_length, stick_height + 0.01]);
}
