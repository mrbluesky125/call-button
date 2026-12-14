// =========================================================
// 3D-Druck Raum-Plaketten (Alternative zur Laser-Gravur)
// =========================================================
// Exakt passend für die Plaketten-Aussparung in housing.scad
// (Nennmaß: 66,0 x 22,0 mm, Eckenradius 1,5 mm, Gesamthöhe 1,6 mm).
//
// EMPFOHLENER 2-FARB-DRUCK (auch ohne AMS/MMU!):
//   1. selection = "all", relief_mode = "raised" wählen -> 1 STL exportieren.
//   2. Im Slicer mit 0,20 mm Schichthöhe und "Arachne"-Wandgenerator slicen.
//   3. Bei z = 1,20 mm (Beginn von Schicht 6, direkt nach base_t = 1,0 mm)
//      einen Filamentwechsel (M600 / Pause) einfügen:
//      z. B. Basis Matt-Schwarz -> Text/Rahmen Gold, Silber, Weiß oder Rot.
//   -> Alle 3 Plaketten werden mit nur EINEM Filamentwechsel gedruckt!
//
// FÜR AMS / MMU (komplett glatte, flächenbündige Oberseite):
//   - relief_mode = "flush_ams" nutzen und nacheinander
//     export_layer = "base" und export_layer = "text" als STL exportieren.
//   - Beide STLs zusammen als ein Mehrteil-Objekt im Slicer laden und
//     auf dem Kopf (Text nach unten auf strukturierte PEI-Platte) drucken.

// --- AUSWAHL ---
// Optionen: "all", "schlafzimmer", "kinderzimmer", "mobil", "custom"
selection = "all";

// --- DRUCK-STIL ---
// Optionen:
//   "raised"    -> Erhabener Text & Rahmen (perfekt für 1× Filamentwechsel!)
//   "recessed"  -> Vertiefter Text & Rahmen (Gravur-Optik, auch 1-farbig schick)
//   "flush_ams" -> Flächenbündig für Multi-Color (AMS/MMU) mit export_layer
relief_mode = "raised";

// Nur relevant bei relief_mode == "flush_ams" oder zum Prüfen einzelner Farben:
// Optionen: "all" (Vorschau), "base" (Grundplatte), "text" (Rahmen & Schrift)
export_layer = "all";

// --- TEXT & LEGENDE ---
// Bei einer 0,4 mm Düse unbedingt "Arachne" im Slicer aktivieren (Standard in
// Bambu Studio / OrcaSlicer / PrusaSlicer). Für noch schlichtere, extrem scharfe
// Plaketten (nur großer Raumname) einfach show_legend = false setzen.
show_legend  = true;
legend_text  = "1× Nachschub · 2× SOS · Lang: Pause";
custom_title = "WOHNZIMMER";

// --- SCHRIFTART ---
// Unter Linux/OpenSCAD: "Liberation Sans:style=Bold"
// Unter Windows/macOS ggf. auf "Arial:style=Bold" oder "Helvetica:style=Bold" ändern
font_bold = "Liberation Sans:style=Bold";

// --- ABMESSUNGEN (passend zu housing.scad) ---
plaque_w   = 66.0;   // Breite (Aussparung in housing.scad ist 66,6 mm)
plaque_h   = 22.0;   // Höhe   (Aussparung in housing.scad ist 22,6 mm)
plaque_r   = 1.5;    // Eckenradius
base_t     = 1.0;    // Stärke der Grundplatte (5 Schichten bei 0,20 mm)
relief_t   = 0.6;    // Höhe/Tiefe von Text & Rahmen (3 Schichten bei 0,20 mm)
                     // Gesamthöhe bei "raised" = 1,6 mm (exakt bündig!)

frame_inset    = 1.6;   // Abstand des Zierrahmens zur Außenkante
frame_w        = 0.85;  // Linienbreite Zierrahmen (>= 2 Düsenbreiten für 0,4 mm)
divider_w      = 0.65;  // Linienbreite Trennstrich
bottom_chamfer = 0.3;   // Kleine Fase unten gegen Elefantenfuß (0 = aus)

plate_gap      = 4.0;   // Abstand zwischen den Plaketten bei selection == "all"

$fn = 32;               // Glatte Eckenradien bei schnellem F6-Rendering
text_fn = 16;           // Optimale Kurvenauflösung für Text (schnell & sauber im 3D-Druck)

// =========================================================
// MODULE
// =========================================================

module rounded_rect_2d(w, h, r) {
    r_c = min(r, min(w, h) / 2 - 0.01);
    offset(r = r_c)
        square([w - 2 * r_c, h - 2 * r_c], center = true);
}

// Grundplatte mit optionaler 45°-Unterkantenfase gegen Elefantenfuß
module plaque_plate_3d(h) {
    c = min(bottom_chamfer, h / 2);
    if (c > 0.01) {
        hull() {
            linear_extrude(height = 0.01)
                rounded_rect_2d(plaque_w - 2 * c, plaque_h - 2 * c, max(0.3, plaque_r - c));
            translate([0, 0, c])
                linear_extrude(height = 0.01)
                    rounded_rect_2d(plaque_w, plaque_h, plaque_r);
        }
        translate([0, 0, c - 0.01])
            linear_extrude(height = h - c + 0.01)
                rounded_rect_2d(plaque_w, plaque_h, plaque_r);
    } else {
        linear_extrude(height = h)
            rounded_rect_2d(plaque_w, plaque_h, plaque_r);
    }
}

// 2D-Artwork (Rahmen + Titel + optionale Legende) für eine Plakette
module plaque_artwork_2d(title_str, is_short = false) {
    // 1. Äußerer Zierrahmen
    difference() {
        rounded_rect_2d(plaque_w - 2 * frame_inset, plaque_h - 2 * frame_inset, max(0.5, plaque_r - 0.3));
        rounded_rect_2d(
            plaque_w - 2 * (frame_inset + frame_w),
            plaque_h - 2 * (frame_inset + frame_w),
            max(0.2, plaque_r - 0.3 - frame_w)
        );
    }

    if (show_legend) {
        // 2a. Titel oben + Trennlinie + kompakte Legende unten
        title_size = is_short ? 5.6 : 4.35;
        title_sp   = is_short ? 1.15 : 1.02;

        translate([0, 3.7])
            text(
                title_str,
                size    = title_size,
                font    = font_bold,
                halign  = "center",
                valign  = "center",
                spacing = title_sp,
                $fn     = text_fn
            );

        // Trennlinie
        translate([0, -0.6])
            square([plaque_w - 11.0, divider_w], center = true);

        // Kompakte Legende (fett + 2,2 mm für sauberen 0,4 mm Arachne-Druck)
        translate([0, -4.6])
            text(
                legend_text,
                size    = 2.2,
                font    = font_bold,
                halign  = "center",
                valign  = "center",
                spacing = 0.96,
                $fn     = text_fn
            );
    } else {
        // 2b. Nur großer, maximal scharfer Raumname (vertikal zentriert)
        title_size = is_short ? 7.8 : 4.75;
        title_sp   = is_short ? 1.18 : 1.02;

        translate([0, 0])
            text(
                title_str,
                size    = title_size,
                font    = font_bold,
                halign  = "center",
                valign  = "center",
                spacing = title_sp,
                $fn     = text_fn
            );
    }
}

// Einzelne 3D-Plakette im gewählten Stil
module plaque_3d(title_str, is_short = false) {
    total_t = base_t + relief_t;

    if (relief_mode == "raised") {
        // Grundplatte + erhabener Text/Rahmen (ideal für M600 Filamentwechsel bei z=base_t)
        if (export_layer == "all" || export_layer == "base") {
            color("DimGray")
                plaque_plate_3d(base_t);
        }
        if (export_layer == "all" || export_layer == "text") {
            color("Gold")
                translate([0, 0, base_t - 0.02])
                    linear_extrude(height = relief_t + 0.02)
                        plaque_artwork_2d(title_str, is_short);
        }
    } else if (relief_mode == "recessed") {
        // Vertiefter Text/Rahmen in voller 1,6 mm Platte (Gravur-Look)
        // 2D-Differenz vor linear_extrude -> extrem schnelles F6-Rendering!
        color("DimGray") {
            plaque_plate_3d(base_t);
            translate([0, 0, base_t - 0.01])
                linear_extrude(height = relief_t + 0.01)
                    difference() {
                        rounded_rect_2d(plaque_w, plaque_h, plaque_r);
                        plaque_artwork_2d(title_str, is_short);
                    }
        }
    } else if (relief_mode == "flush_ams") {
        // Flächenbündig für AMS/MMU (Text liegt bündig in den oberen 0,6 mm)
        if (export_layer == "all" || export_layer == "base") {
            color("DimGray") {
                plaque_plate_3d(base_t);
                translate([0, 0, base_t - 0.01])
                    linear_extrude(height = relief_t + 0.01)
                        difference() {
                            rounded_rect_2d(plaque_w, plaque_h, plaque_r);
                            plaque_artwork_2d(title_str, is_short);
                        }
            }
        }
        if (export_layer == "all" || export_layer == "text") {
            color("Gold")
                translate([0, 0, base_t])
                    linear_extrude(height = relief_t)
                        plaque_artwork_2d(title_str, is_short);
        }
    }
}

// =========================================================
// RENDER-AUSWAHL
// =========================================================

step_y = plaque_h + plate_gap;

if (selection == "all") {
    translate([0,  step_y, 0]) plaque_3d("SCHLAFZIMMER", false);
    translate([0,       0, 0]) plaque_3d("KINDERZIMMER", false);
    translate([0, -step_y, 0]) plaque_3d("MOBIL", true);
} else if (selection == "schlafzimmer") {
    plaque_3d("SCHLAFZIMMER", false);
} else if (selection == "kinderzimmer") {
    plaque_3d("KINDERZIMMER", false);
} else if (selection == "mobil") {
    plaque_3d("MOBIL", true);
} else {
    plaque_3d(custom_title, len(custom_title) <= 6);
}
