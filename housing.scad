// =========================================================
// 100mm Arcade Big-Dome Buzzer Gehäuse (mit Sonoff-Halter)
// =========================================================

// --- WAS SOLL ANGEZEIGT / EXPORTIERT WERDEN? ---
// Optionen: "preview", "body" (druckfertig auf dem Kopf), "lid" (Boden inkl. Halter)
part = "preview"; 

// --- SONOFF MODELL WÄHLEN ---
// Optionen: "SNZB-01P" (rund, Ø45mm), "SNZB-01" (eckig, 43x43mm), "none"
sonoff_model = "SNZB-01P";
sonoff_tol   = 0.6;    // Spiel für angenehmen Sitz (0.4 = strammer, 0.8 = lockerer)

// --- HAUPTMASSE (in mm) ---
top_size      = 120;   // Breite & Tiefe oben (Taster-Ring ist ~98-100 mm)
base_size     = 136;   // Breite & Tiefe unten
total_height  = 70;    // Gesamthöhe (62,5 mm lichte Innenhöhe)
wall_t        = 3.5;   // Wandstärke
top_t         = 4.0;   // Stärke der Deckplatte
lid_t         = 3.5;   // Stärke der Bodenplatte
r_top         = 14;    // Eckenradius oben
r_base        = 18;    // Eckenradius unten

// --- TASTER-AUSSCHNITT ---
button_hole_d = 24.5;  // Standard-Arcade-Gewinde (24 mm + 0.5 mm Spiel)

// --- GRAVUR-PLAKETTE (Vorderseite -Y) ---
enable_plaque = true;
plaque_w      = 66;    // Breite der Plakette
plaque_h      = 22;    // Höhe der Plakette
plaque_depth  = 1.6;   // Tiefe der Aussparung
plaque_z      = 35;    // Höhe der Mitte der Plakette

// --- SCHRAUBEN & DETAILS ---
screw_hole_d  = 2.75;  // Kernloch für M3 (für Einschmelzmuttern: 4.0)
boss_od       = 9.0;   // Außendurchmesser der Schraubdome
lid_clearance = 0.35;  // Umlaufendes Spiel für den Bodendeckel
foot_d        = 10.5;  // Vertiefung für Gummifüße
foot_depth    = 0.8;

// --- GEWICHTSHALTER IM BODEN (für M12 Unterlegscheiben) ---
enable_weights = true;
washer_od      = 24.5; // DIN 125 M12 Scheibe = 24 mm
weight_ring_h  = 3.0;

$fn = 64;

// --- BERECHNETE WERTE ---
slope_ang = atan2((base_size - top_size) / 2, total_height);
boss_pos  = top_size / 2 - wall_t - boss_od / 2 - 2.5;
sonoff_y  = 30;        // Versatz nach hinten (+Y), damit der Arcade-Taster in der Mitte Platz hat

function inner_w_at(z) = 
    (base_size - 2 * wall_t) - ((base_size - top_size) * (z / (total_height - top_t)));

// =========================================================
// MODULE
// =========================================================

module rounded_square_slice(size, r) {
    offset(r = r)
        square([size - 2 * r, size - 2 * r], center = true);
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
            // 4 Schraubdome innen
            intersection() {
                tapered_box(base_size, r_base, top_size, r_top, total_height);
                for (x = [-boss_pos, boss_pos], y = [-boss_pos, boss_pos]) {
                    translate([x, y, lid_t])
                        cylinder(d = boss_od, h = total_height - top_t - lid_t + 0.5);
                }
            }
        }

        // 1. Montageloch für den 100mm Arcade-Taster
        translate([0, 0, total_height - top_t - 1])
            cylinder(d = button_hole_d, h = top_t + 2);

        // 2. Kernlöcher für M3-Schrauben in den Domen
        for (x = [-boss_pos, boss_pos], y = [-boss_pos, boss_pos]) {
            translate([x, y, lid_t - 0.1])
                cylinder(d = screw_hole_d, h = 14);
        }

        // 3. Aussparung für gravierte Plakette an der Vorderseite (-Y)
        if (enable_plaque) {
            y_surf = -(base_size / 2 - ((base_size - top_size) / 2) * (plaque_z / total_height));
            translate([0, y_surf, plaque_z])
                rotate([-slope_ang, 0, 0])
                    cube([plaque_w, plaque_depth * 2, plaque_h], center = true);
        }
    }
}

module sonoff_holder() {
    h  = 11.0; // Höhe der Haltewand (sicherer Halt, leicht entnehmbar)
    wt = 2.2;  // Wandstärke der Halterung

    if (sonoff_model == "SNZB-01P") {
        // Runder Sonoff SNZB-01P (45 x 45 x 17.7 mm)
        d_in = 45.0 + sonoff_tol;
        difference() {
            cylinder(d = d_in + 2 * wt, h = h);
            translate([0, 0, -0.1])
                cylinder(d = d_in, h = h + 0.2);
            // Aussparungen vorne (-Y, Kabelauslass) & hinten (+Y, Griffmulde)
            translate([0, -(d_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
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
            // Aussparungen vorne (-Y, Kabelauslass) & hinten (+Y, Griffmulde)
            translate([0, -(w_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
            translate([0, (w_in / 2), h / 2])
                cube([18, wt * 4, h + 1], center = true);
        }
    }
}

module bottom_lid() {
    lid_w = inner_w_at(lid_t) - 2 * lid_clearance;
    lid_r = max(1, r_base - wall_t - lid_clearance);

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

            // Halteringe für Unterlegscheiben (Gewicht) vorne links & rechts
            if (enable_weights) {
                for (x = [-34, 34]) {
                    translate([x, -22, lid_t])
                        difference() {
                            cylinder(d = washer_od + 3.2, h = weight_ring_h);
                            translate([0, 0, -0.1])
                                cylinder(d = washer_od, h = weight_ring_h + 0.2);
                        }
                }
            }
        }

        // 4x Durchgangsloch + Senkung für M3 Senkkopfschrauben
        for (x = [-boss_pos, boss_pos], y = [-boss_pos, boss_pos]) {
            translate([x, y, -0.1])
                cylinder(d = 3.4, h = lid_t + 0.2);
            translate([x, y, -0.01])
                cylinder(d1 = 6.4, d2 = 3.4, h = 1.9);
        }

        // 4x flache Vertiefungen für Gummifüße an den Ecken
        foot_pos = lid_w / 2 - lid_r - 2;
        for (x = [-foot_pos, foot_pos], y = [-foot_pos, foot_pos]) {
            translate([x, y, -0.01])
                cylinder(d = foot_d, h = foot_depth);
        }
    }
}

// =========================================================
// RENDER-AUSWAHL
// =========================================================

if (part == "body") {
    // Druckfertig auf dem Kopf (komplett ohne Supports)
    translate([0, 0, total_height])
        rotate([180, 0, 0])
            housing_body();
} else if (part == "lid") {
    bottom_lid();
} else {
    // Vorschau
    color("DimGray") housing_body();
    translate([0, 0, -22])
        color("SlateGray") bottom_lid();
}
