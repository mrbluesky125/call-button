// =========================================================
// 100mm Arcade Big-Dome Buzzer Gehäuse (Sonoff SNZB-01P)
// =========================================================
// Optimiert für 3 Buzzer: SCHLAFZIMMER, KINDERZIMMER, MOBIL
// - 4x M3 Einschmelzmuttern (z. B. Ruthex M3x5,7) in stabilen,
//   supportfreien Seitenwand-Schraubdomen
// - Sauber getrennte Ecken-Gummifüße & seitliche M3-Schrauben
//   (Schrauben bleiben für Batteriewechsel jederzeit zugänglich)
// - Kollisionsfreier Innenraum für 100mm Arcade-Taster + SNZB-01P
// - Supportfreie Plaketten-Aussparung mit 45°-Rahmenfase
// - Gewichts-Modi: M12-Scheibenstapel, KFZ-Klebegewichte oder "none" (MOBIL)

// --- WAS SOLL ANGEZEIGT / EXPORTIERT WERDEN? ---
// Optionen:
//   "preview"  -> Explosionsansicht (Gehäuse + Boden)
//   "section"  -> Querschnitt (Y-Z-Ebene) zum Prüfen von Taster- & Sonoff-Freigang
//   "body"     -> Gehäuse druckfertig auf dem Kopf (komplett ohne Supports)
//   "lid"      -> Bodendeckel inkl. Sonoff-Halter & optionalen Gewichtshaltern
//   "fit_test" -> 15-Minuten-Passungstest (Tasterloch, Sonoff-Ring, Plaketten-Ecke)
part = "preview";

// --- SONOFF MODELL WÄHLEN ---
// Optionen: "SNZB-01P" (rund, Ø45x17,7mm), "SNZB-01" (eckig, 43x43x16mm), "none"
sonoff_model = "SNZB-01P";
sonoff_tol   = 0.6;    // Spiel für angenehmen Sitz (0.4 = strammer, 0.8 = lockerer)

// --- GEWICHTSHALTER IM BODEN ---
// Optionen:
//   "washers"       -> 2 Türme für je bis zu 6x M12 DIN-125 Scheiben (Schlaf-/Kinderzimmer)
//   "wheel_weights" -> Flacher Rahmen vorne für selbstklebende KFZ-Auswuchtgewichte
//   "none"          -> Ohne Gewichts-Halter (empfohlen für den tragbaren MOBIL-Buzzer)
weight_mode    = "washers";
washer_od      = 24.5; // DIN 125 M12 Scheibe = 24 mm (+ 0.5 mm Spiel)
weight_ring_h  = 16.0; // Höhe für bis zu 6 gestapelte M12-Scheiben pro Seite

// --- HAUPTMASSE (in mm) ---
// Hinweis: Sobald die realen EG STARTS 100mm Taster da sind, Einbautiefe
// unter der 4mm Deckplatte messen und ggf. nur total_height anpassen!
// Lichte Innenhöhe = total_height - top_t - lid_t (bei 75 mm -> 67,5 mm)
top_size      = 120;   // Breite & Tiefe oben (Taster-Zierring ist ~98-100 mm)
base_size     = 136;   // Breite & Tiefe unten
total_height  = 75;    // Gesamthöhe (67,5 mm lichte Innenhöhe)
wall_t        = 3.5;   // Wandstärke
top_t         = 4.0;   // Stärke der Deckplatte
lid_t         = 3.5;   // Stärke der Bodenplatte
r_top         = 14;    // Eckenradius oben
r_base        = 18;    // Eckenradius unten

// --- TASTER-AUSSCHNITT ---
button_hole_d = 24.5;  // Standard-Arcade-Gewinde (24 mm + 0.5 mm Spiel)

// --- GRAVUR-PLAKETTE (Vorderseite -Y) ---
// Passend zu engraving/plaques.svg (Plaketten-Nennmaß: 66 x 22 mm, Eckenradius 1,5 mm)
enable_plaque = true;
plaque_w      = 66.0;  // Nennbreite der Plakette
plaque_h      = 22.0;  // Nennhöhe der Plakette
plaque_r      = 1.5;   // Eckenradius der Plakette
plaque_tol    = 0.6;   // Gesamtes Spiel (+0,3 mm je Seite -> Tasche 66,6 x 22,6 mm)
plaque_depth  = 1.6;   // Tiefe der Aussparung (exakt bündig für 1,6 mm Laseracryl)
plaque_bevel  = true;  // 45°-Rahmenfase -> komplett supportfrei beim Überkopf-Druck

// --- SCHRAUBEN (M3 EINSCHMELZMUTTERN) & GUMMIFÜSSE ---
// Für Ruthex M3x5,7 Einschmelzmuttern: 4.0 mm (für direktes M3-Einschrauben: 2.75 mm)
screw_hole_d     = 4.0;
screw_hole_depth = 12.0; // Ausreichend Tiefe für M3x10 / M3x12 Senkkopfschrauben
boss_od          = 10.0; // Kräftige Wandstärke (3 mm umlaufend) für Einschmelzmuttern
boss_h           = 16.0; // Höhe des senkrechten Schraubdoms über lid_t
boss_ramp_h      = 14.0; // 45°-Anlaufschräge (~36°) zur Seitenwand -> 100% supportfrei
lid_clearance    = 0.35; // Umlaufendes Spiel für den Bodendeckel
foot_d           = 10.5; // Vertiefung für Ø 10 mm Gummifüße
foot_depth       = 0.8;

$fn = 64;

// --- BERECHNETE WERTE ---
slope_ang = atan2((base_size - top_size) / 2, total_height);
plaque_z  = total_height / 2; // Vertikal mittig an der Vorderseite
sonoff_y  = 35.5;             // Weit hinten (+Y) für maximalen Freigang zum Arcade-Taster

function inner_w_at(z) =
    (base_size - 2 * wall_t) - ((base_size - top_size) * (z / (total_height - top_t)));

lid_w    = inner_w_at(lid_t) - 2 * lid_clearance;
lid_r    = max(1, r_base - wall_t - lid_clearance);

// 4 Gummifüße ganz außen in den Ecken (maximale Kippsicherheit)
foot_pos = lid_w / 2 - lid_r - 1.5;

// 4 Schraubdome an den linken/rechten Seitenwänden (~9,3 mm Abstand zu den Gummifüßen!)
boss_x   = lid_w / 2 - boss_od / 2 - 3.2;
boss_y   = 32.0;

// =========================================================
// HILFSMODULE
// =========================================================

module rounded_rect_2d(w, h, r) {
    r_clamped = min(r, min(w, h) / 2 - 0.01);
    offset(r = r_clamped)
        square([w - 2 * r_clamped, h - 2 * r_clamped], center = true);
}

module rounded_square_slice(size, r) {
    rounded_rect_2d(size, size, r);
}

module tapered_box(w_bot, r_bot, w_top, r_top, h) {
    hull() {
        linear_extrude(height = 0.01)
            rounded_square_slice(w_bot, r_bot);
        translate([0, 0, h - 0.01])
            linear_extrude(height = 0.01)
                rounded_square_slice(w_top, r_top);
    }
}

// Ein an die Seitenwand angeformter, supportfreier Schraubdom
module wall_screw_boss(sx, sy) {
    // 1. Senkrechter Schraubdom + Steg bis in die Seitenwand
    hull() {
        translate([sx * boss_x, sy * boss_y, lid_t])
            cylinder(d = boss_od, h = boss_h);
        translate([sx * (base_size / 2), sy * boss_y, lid_t])
            cylinder(d = boss_od, h = boss_h);
    }
    // 2. Supportfreie 36°-Anlaufschräge (wird beim Überkopf-Druck zuerst gedruckt)
    hull() {
        translate([sx * boss_x, sy * boss_y, lid_t + boss_h - 0.1])
            cylinder(d = boss_od, h = 0.1);
        translate([sx * (base_size / 2), sy * boss_y, lid_t + boss_h - 0.1])
            cylinder(d = boss_od, h = 0.1);
        translate([sx * (base_size / 2), sy * boss_y, lid_t + boss_h + boss_ramp_h])
            cylinder(d = 2.0, h = 0.1);
    }
}

// Plaketten-Aussparung im lokalen Koordinatensystem (Y=0 Außenfläche, +Y ins Gehäuse)
module plaque_cutout() {
    pw = plaque_w + plaque_tol;
    ph = plaque_h + plaque_tol;
    pr = plaque_r + plaque_tol / 2;
    bevel = plaque_bevel ? plaque_depth * 1.1 : 0;

    // Orientierung: 2D-Rechteck in X-Z-Ebene, extrudiert entlang +Y (nach innen)
    rotate([-90, 0, 0]) {
        // Konischer Übergang von Außenfläche (z_loc=0) zum flachen Sitz (z_loc=plaque_depth)
        hull() {
            translate([0, 0, -0.01])
                linear_extrude(height = 0.01)
                    rounded_rect_2d(pw + 2 * bevel, ph + 2 * bevel, pr + bevel);
            translate([0, 0, plaque_depth - 0.01])
                linear_extrude(height = 0.01)
                    rounded_rect_2d(pw, ph, pr);
        }
        // Überstand nach außen (-Y), damit die schräge Außenwand sauber geschnitten wird
        translate([0, 0, -3.0])
            linear_extrude(height = 3.01)
                rounded_rect_2d(pw + 2 * bevel, ph + 2 * bevel, pr + bevel);
    }
}

// =========================================================
// HAUPTMODULE
// =========================================================

module housing_body() {
    difference() {
        union() {
            // Äußere Hülle minus Innenraum
            difference() {
                tapered_box(base_size, r_base, top_size, r_top, total_height);
                translate([0, 0, -0.1])
                    tapered_box(
                        base_size - 2 * wall_t, max(1, r_base - wall_t),
                        top_size - 2 * wall_t,  max(1, r_top - wall_t),
                        total_height - top_t + 0.1
                    );
            }

            // 4 stabile, an die Seitenwände angeformte Schraubdome (supportfrei)
            intersection() {
                tapered_box(base_size, r_base, top_size, r_top, total_height);
                union() {
                    for (sx = [-1, 1], sy = [-1, 1]) {
                        wall_screw_boss(sx, sy);
                    }
                }
            }
        }

        // 1. Montageloch für den 100mm Arcade-Taster
        translate([0, 0, total_height - top_t - 1])
            cylinder(d = button_hole_d, h = top_t + 2);

        // 2. Bohrungen + Einführfase für M3 Einschmelzmuttern in den 4 Domen
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * boss_x, sy * boss_y, lid_t - 0.1])
                cylinder(d = screw_hole_d, h = screw_hole_depth + 0.1);
            // Kleine 0,8 mm Einführfase zentriert die Einschmelzmutter beim Einpressen
            translate([sx * boss_x, sy * boss_y, lid_t - 0.05])
                cylinder(d1 = screw_hole_d + 0.9, d2 = screw_hole_d, h = 0.85);
        }

        // 3. Aussparung für gravierte Plakette an der Vorderseite (-Y)
        if (enable_plaque) {
            y_surf = -(base_size / 2 - ((base_size - top_size) / 2) * (plaque_z / total_height));
            translate([0, y_surf, plaque_z])
                rotate([-slope_ang, 0, 0])
                    plaque_cutout();
        }
    }
}

module sonoff_holder() {
    h  = 11.0; // Höhe der Haltewand (sicherer Halt, leicht für Batteriewechsel entnehmbar)
    wt = 2.2;  // Wandstärke der Halterung

    if (sonoff_model == "SNZB-01P") {
        // Runder Sonoff SNZB-01P (Ø 45 x 17,7 mm, CR2477)
        d_in = 45.0 + sonoff_tol;
        difference() {
            cylinder(d = d_in + 2 * wt, h = h);
            translate([0, 0, -0.1])
                cylinder(d = d_in, h = h + 0.2);
            // Vorne (-Y): Kabelauslass Richtung Arcade-Taster
            translate([0, -(d_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
            // Hinten (+Y): Griffmulde & Sicht/Zugang zum externen Pairing-Taster
            translate([0, (d_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
        }
    } else if (sonoff_model == "SNZB-01") {
        // Eckiger Sonoff SNZB-01 (43 x 43 x 16 mm)
        w_in = 43.0 + sonoff_tol;
        r_in = 5.0;
        difference() {
            linear_extrude(height = h)
                rounded_square_slice(w_in + 2 * wt, r_in + wt);
            translate([0, 0, -0.1])
                linear_extrude(height = h + 0.2)
                    rounded_square_slice(w_in, r_in);
            translate([0, -(w_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
            translate([0, (w_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
        }
    }
}

module weight_holders() {
    if (weight_mode == "washers") {
        // 2 Gewichtstürme vorne links & rechts (je bis zu 6x M12 DIN 125 Scheiben).
        // Mitte (X ∈ [-16, +16]) bleibt komplett frei für den Arcade-Mikroschalter!
        // Tipp: Scheiben mit einem Punkt Heißkleber gegen Klappern sichern.
        for (x = [-30, 30]) {
            translate([x, -28, lid_t])
                difference() {
                    cylinder(d = washer_od + 3.6, h = weight_ring_h);
                    translate([0, 0, -0.1])
                        cylinder(d = washer_od, h = weight_ring_h + 0.2);
                }
        }
    } else if (weight_mode == "wheel_weights") {
        // Flacher Kleberahmen vorne (-Y) für selbstklebende KFZ-Auswuchtgewichte (5g/10g Riegel)
        // Bleibt weit weg von der Sonoff-Antenne im hinteren Bereich (+Y).
        translate([0, -34, lid_t])
            difference() {
                linear_extrude(height = 3.0)
                    rounded_rect_2d(84, 26, 4);
                translate([0, 0, -0.1])
                    linear_extrude(height = 3.2)
                        rounded_rect_2d(80, 22, 2.5);
            }
    }
}

module bottom_lid() {
    difference() {
        union() {
            // Grundplatte
            linear_extrude(height = lid_t)
                rounded_square_slice(lid_w, lid_r);

            // Sonoff-Halterung im hinteren Bereich (+Y)
            if (sonoff_model != "none") {
                translate([0, sonoff_y, lid_t])
                    sonoff_holder();
            }

            // Optionaler Gewichtshalter vorne (-Y)
            weight_holders();
        }

        // 4x Durchgangsloch + Senkung für M3 Senkkopfschrauben (DIN 965) an den Seiten
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * boss_x, sy * boss_y, -0.1])
                cylinder(d = 3.4, h = lid_t + 0.2);
            translate([sx * boss_x, sy * boss_y, -0.01])
                cylinder(d1 = 6.4, d2 = 3.4, h = 1.9);
        }

        // 4x flache Vertiefungen für Ø 10 mm Gummifüße ganz außen in den Ecken
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * foot_pos, sy * foot_pos, -0.01])
                cylinder(d = foot_d, h = foot_depth + 0.01);
        }
    }
}

// 15-Minuten-Passungstest nach Eintreffen der Hardware:
// Prüft (1) Ø 24,5 mm Tasterloch, (2) SNZB-01P Sitz, (3) Plaketten-Ecke, (4) M3 Einschmelzmutter
module fit_test_piece() {
    // 1. Tasterloch-Platte + 1 Test-Schraubdom mit 4,0 mm Loch für M3 Einschmelzmutter
    translate([-35, 0, 0]) {
        difference() {
            union() {
                linear_extrude(height = top_t)
                    rounded_rect_2d(46, 46, 5);
                translate([15, 15, top_t])
                    cylinder(d = boss_od, h = 10);
            }
            // Tasterloch
            translate([-4, -4, -0.1])
                cylinder(d = button_hole_d, h = top_t + 0.2);
            // M3 Einschmelzmutter-Testloch
            translate([15, 15, top_t + 1])
                cylinder(d = screw_hole_d, h = 10);
            translate([15, 15, top_t + 9.2])
                cylinder(d1 = screw_hole_d, d2 = screw_hole_d + 0.9, h = 0.85);
        }
    }

    // 2. Kurzer Sonoff-Testring (6 mm hoch)
    translate([22, 0, 0]) {
        intersection() {
            union() {
                cylinder(d = 54, h = 1.6);
                translate([0, 0, 1.55])
                    sonoff_holder();
            }
            translate([0, 0, 0])
                cylinder(d = 60, h = 7.6);
        }
    }

    // 3. Plaketten-Passungstest (komplette Breite 66+tol, Höhe 22+tol)
    translate([-5, -50, 0]) {
        difference() {
            linear_extrude(height = wall_t)
                rounded_rect_2d(plaque_w + 12, plaque_h + 10, 3);
            translate([0, 0, wall_t - plaque_depth])
                linear_extrude(height = plaque_depth + 0.2)
                    rounded_rect_2d(plaque_w + plaque_tol, plaque_h + plaque_tol, plaque_r + plaque_tol / 2);
        }
    }
}

// =========================================================
// RENDER-AUSWAHL
// =========================================================

if (part == "body") {
    // Druckfertig auf dem Kopf (komplett ohne Supports!)
    translate([0, 0, total_height])
        rotate([180, 0, 0])
            housing_body();
} else if (part == "lid") {
    bottom_lid();
} else if (part == "fit_test") {
    fit_test_piece();
} else if (part == "section") {
    // Querschnitt durch X=0 (zeigt Taster-Loch, Plakette, Sonoff-Freigang & Innenhöhe)
    difference() {
        union() {
            color("DimGray") housing_body();
            color("SlateGray") bottom_lid();
            // Angedeuteter Sonoff SNZB-01P (Ø 45 x 17,7 mm) zur visuellen Kollisionsprüfung
            if (sonoff_model == "SNZB-01P") {
                color("WhiteSmoke", 0.9)
                    translate([0, sonoff_y, lid_t + 0.2])
                        cylinder(d = 45.0, h = 17.7);
            }
        }
        translate([0, -100, -10])
            cube([100, 200, 120]);
    }
} else {
    // Vorschau (Explosionsansicht)
    color("DimGray") housing_body();
    translate([0, 0, -26])
        color("SlateGray") bottom_lid();
}
