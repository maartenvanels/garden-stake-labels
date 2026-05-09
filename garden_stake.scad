// ============================================
// GARDEN STAKE LABEL
//
// L-profile stake with raised text on the wall.
// Pin keeps full L-profile for rigidity, with
// a taper only at the tip end.
//
// Cross-section (YZ):
//    ___
//   |   |
//   |   |  <- vertical arm (wall, text mounts here)
//   |   |
//   |___|____________
//   |                |  <- horizontal arm (base)
//   |________________|
//        TEXT (raised on outside of wall)
//
// ============================================

/* [Label Text] */
label = "OPRIT";
label2 = "VRIJHOUDEN";       // Optional second line (for long names)
subtitle = "";

/* [L-profile Pin] */
total_length = 255;          // Total stake length (mm)
pin_width = 7;               // Width of horizontal arm (mm)
pin_height = 2;              // Height of horizontal arm (mm)
wall_thickness = 2;          // Thickness of vertical arm (mm)
wall_height = 5;             // Height of vertical arm above base (mm)
tip_length = 30;             // Length of tapered tip (mm)
tip_width = 0.8;             // Width at the very tip (mm)

/* [Text] */
text_size = 20;              // Letter size for single-line label (mm)
subtitle_size = 5;           // Letter size for subtitle (mm)
subtitle_depth = 1.2;        // Depth of subtitle on wall (mm)
text_margin = 1;
text_inset = 1;              // How far text digs into the pin (mm)
font_name = "Arial:style=Bold";

/* [Text Layout] */
multiline_text_size = 15;    // Letter size when two lines (mm)
line_overlap = 0;            // How much line 1 overlaps line 2 (mm) - for letter linking
divider_thickness = 1;       // Thickness of divider line between rows (mm, 0 = off)
divider_y_offset = 0;        // Y shift of divider relative to line 1 baseline (mm)
divider_extra_length = 10;   // Extra divider length past the text (mm)

/* [Quality] */
$fn = 64;

// === COMPUTED ===
char_width = text_size * 0.75;
text_area_length = max(len(label) * char_width + 2 * text_margin, 40);
straight_length = total_length - tip_length;  // Straight section before taper

// === MODULES ===

module l_pin() {
    // --- Horizontal arm ---
    // Straight section (full profile, gives rigidity)
    cube([straight_length, pin_width, pin_height]);
    // Taper only at the tip end
    hull() {
        translate([straight_length, 0, 0])
            cube([0.01, pin_width, pin_height]);
        translate([total_length - 0.01, 0, 0])
            cube([0.01, tip_width, tip_width]);
    }

    // --- Vertical arm (wall) ---
    // Straight section (full profile)
    cube([straight_length, wall_thickness, pin_height + wall_height]);
    // Taper at the tip
    hull() {
        translate([straight_length, 0, 0])
            cube([0.01, wall_thickness, pin_height + wall_height]);
        translate([total_length - 0.01, 0, 0])
            cube([0.01, tip_width, tip_width]);
    }
}

function approx_text_width(s, sz) = len(s) * sz * 0.85;

module label_text() {
    if (label2 == "") {
        // Single line: full text size
        translate([text_margin, -text_inset, 0])
            linear_extrude(height = pin_height + wall_height)
                text(label, size = text_size, font = font_name,
                     halign = "left", valign = "bottom");
    } else {
        // Two lines: line 1 overlaps line 2 so letters touch.
        // No backing plate - the letters themselves form the connection.
        line1_baseline_y = -text_inset + multiline_text_size - line_overlap;

        // Optional divider line between the two rows
        if (divider_thickness > 0) {
            line_x_size = max(approx_text_width(label, multiline_text_size),
                              approx_text_width(label2, multiline_text_size))
                          + 2 * text_margin
                          + divider_extra_length;
            divider_y_center = line1_baseline_y + divider_y_offset;
            translate([0, divider_y_center - divider_thickness / 2, 0])
                cube([line_x_size, divider_thickness, pin_height + wall_height]);
        }

        // Line 1 (top): label
        translate([text_margin, line1_baseline_y, 0])
            linear_extrude(height = pin_height + wall_height)
                text(label, size = multiline_text_size, font = font_name,
                     halign = "left", valign = "bottom");

        // Line 2 (bottom): label2
        translate([text_margin, -text_inset, 0])
            linear_extrude(height = pin_height + wall_height)
                text(label2, size = multiline_text_size, font = font_name,
                     halign = "left", valign = "bottom");
    }
}

module plant_label() {
    color("gold") {
        // Mirror L-pin in Y so the text side faces +Y
        mirror([0, 1, 0]) l_pin();
        label_text();
    }
}

// === RENDER ===
plant_label();
