# Projekt: Smart-Home Hilfe-/Ruf-Buzzer (Weihnachtsgeschenk)

## Ziel
Ein Set aus mehreren (2–3) großen, haptischen Ruf-Buzzern für verschiedene Räume (z. B. Wohnzimmer, Schlafzimmer, Bad/Kinderzimmer), die über Zigbee/Home Assistant Benachrichtigungen (inkl. Raum & Aktion) aufs Handy senden.

### Geplante Tastenbelegung pro Buzzer
- **1× drücken:** Kleiner Nachschub (Wasser, Kaffee, Snack etc.)
- **2× drücken:** Verstärkung / Hände voll (High-Priority Notification)
- **Lang drücken:** Auszeit / Schichtwechsel

## Vorhandene Hardware
- **Taster:** EG STARTS 4 Zoll (100 mm) Big Dome 12V LED Arcade-Leuchttaster mit Mikroschalter (Rot)
  - Montageloch: Ø 24 mm (im CAD: 24,5 mm)
  - Außendurchmesser Zierring: ~98–100 mm
- **Funk-Modul:** Sonoff Zigbee-Taster (SNZB-01 [43×43×16 mm] oder SNZB-01P [Ø 45×17,7 mm])

## Technischer Stand & Entscheidungen
- **Verkabelung:** Zwei Litzen parallel an die Kontakte des kleinen SMD-Tasters auf der Sonoff-Platine löten und an `COM` + `NO` des Arcade-Mikroschalters anschließen. Die Sonoff-Platine bleibt in ihrem Originalgehäuse (kleine Kerbe für Kabel).
- **LED:** Die eingebaute 12V-LED bleibt unangeschlossen, um die 3V-Knopfzelle des Sonoff nicht leerzusaugen.
- **3D-Gehäuse (`buzzer_housing.scad`):**
  - Parametrisches OpenSCAD-Pultgehäuse (leicht konisch, ohne Supports auf dem Kopf druckbar).
  - Vorne abgeschrägte Aussparung (66 × 22 × 1,6 mm) für eine gravierte Plakette (Holz/Schiefer/Acryl).
  - Schraubbarer Bodendeckel (4× M3 Senkkopf) mit Halterung für den Sonoff (umschaltbar zwischen `SNZB-01P` und `SNZB-01`), Ringen für M12-Unterlegscheiben als Gewicht und Vertiefungen für Gummifüße.

## Offene Aufgaben / Nächste Schritte
1. OpenSCAD-Modell nach dem Ausmessen der realen Hardware ggf. feintunen und als STL (`body` + `lid`) exportieren.
2. Home-Assistant-Automation für mehrere Buzzer einrichten (Single/Double/Long Press + Actionable Notifications zur Rückbestätigung).
3. Design & Text für die gravierten Raum-Plaketten und eine gravierte „Service-Level-Agreement“-Karte als Beilage erstellen.
