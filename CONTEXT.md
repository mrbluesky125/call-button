# Projekt: Smart-Home Hilfe-/Ruf-Buzzer (Weihnachtsgeschenk)

## Ziel
Ein Set aus **3 großen, haptischen Ruf-Buzzern** für **Schlafzimmer**, **Kinderzimmer** und **Mobil** (tragbar), die über **Zigbee2MQTT (MQTT)** / Home Assistant Benachrichtigungen (inkl. Raum, Priorität & Actionable Notifications zur Rückbestätigung) auf Android-Smartphones senden.

### Tastenbelegung pro Buzzer
- **1× drücken (`single`):** Kleiner Nachschub (Wasser, Kaffee, Snack etc.)
- **2× drücken (`double`):** Verstärkung / Hände voll (High-Priority Notification über eigenen Android-Kanal `buzzer_urgent`)
- **Lang drücken (`long`):** Auszeit / Schichtwechsel

## Hardware
- **3× Taster:** EG STARTS 4 Zoll (100 mm) Big Dome 12V LED Arcade-Leuchttaster mit Mikroschalter (Rot)
  - Montageloch: Ø 24 mm (im CAD: `24,5 mm`)
  - Außendurchmesser Zierring: ~98–100 mm
- **3× Funk-Modul:** Sonoff Zigbee-Taster **`SNZB-01P`** (rund, Ø 45 × 17,7 mm, CR2477, separater externer Pairing-/Reset-Taster)
- **Befestigung:** 4× M3×10/12 Senkkopfschrauben (DIN 965) + **M3 Einschmelzmuttern** (z. B. Ruthex M3×5,7; Kernloch `4,0 mm`)
- **Standfestigkeit:** 4× Ø 10 mm Gummifüße; M12-Unterlegscheibenstapel (oder KFZ-Klebegewichte) für *Schlafzimmer* & *Kinderzimmer*, ohne Zusatzgewicht für *Mobil*

## Technischer Stand & Repo-Struktur
- **Verkabelung:** Zwei dünne flexible Litzen parallel an die schließenden Kontakte des SMD-Haupttasters (`S2`) auf der Sonoff-Platine löten (vorher Knopfzelle entnehmen & Zugentlastung per Heißkleber setzen) und an `COM` + `NO` des Arcade-Mikroschalters anschließen. Die 12V-LED bleibt unangeschlossen.
- **3D-Gehäuse ([`housing.scad`](housing.scad)):**
  - Parametrisches OpenSCAD-Pultgehäuse (leicht konisch, komplett ohne Supports auf dem Kopf druckbar; lichte Innenhöhe aktuell `67,5 mm` bei `total_height = 75 mm`, nach Vermessung einfach anpassbar).
  - 4 stabile, supportfreie Seitenwand-Schraubdome mit 45°-Anlaufschräge für **M3-Einschmelzmuttern** (`4,0 mm` + Einführfase).
  - Sauber getrennte Ecken-Gummifüße und seitliche Senkkopfschrauben (freier Zugang zum Batteriewechsel).
  - Vorne abgeschrägte, supportfreie Plaketten-Aussparung (`66,6 × 22,6 × 1,6 mm` mit 45°-Rahmenfase) passend zu `engraving/plaques.svg`.
  - Schraubbarer Bodendeckel mit `SNZB-01P`-Halterung (`sonoff_y = 35,5 mm`), umschaltbarem `weight_mode` (`"washers"`, `"wheel_weights"`, `"none"` für `MOBIL`) sowie `section`- und `fit_test`-Modi.
- **Gravur-Vorlagen (`engraving/`) & 3D-Druck-Alternative ([`plaques.scad`](plaques.scad)):**
  - [`engraving/plaques.svg`](engraving/plaques.svg): 3 maßhaltige Raum-Plaketten (`66 × 22 mm`) für **`SCHLAFZIMMER`**, **`KINDERZIMMER`** und **`MOBIL`** (Rot = Schnitt, Schwarz = Gravur).
  - [`plaques.scad`](plaques.scad): Parametrische OpenSCAD-Alternative zum 3D-Drucken aller 3 Plaketten (erhaben für 1× Filamentwechsel, vertieft oder flächenbündig für AMS/MMU; wahlweise mit kompakter Legende oder nur großem Raumnamen).
  - [`engraving/sla_card.svg`](engraving/sla_card.svg): A6-„Service-Level-Agreement“-Karte (`105 × 148 mm`) als Geschenkbeilage.
  - [`engraving/README.md`](engraving/README.md): Layer-Legende, Material- und Klebehinweise.
- **Home Assistant (`homeassistant/`):**
  - [`homeassistant/buzzer_automation.yaml`](homeassistant/buzzer_automation.yaml): Zentrale Zigbee2MQTT-Automation (`trigger: mqtt`) für alle 3 Buzzer + Android High-Priority-Notifications + Rückbestätigungs-Push zurück ans Handy + Batterie-Warnung (`< 20 %`).
  - [`homeassistant/SETUP.md`](homeassistant/SETUP.md): Schritt-für-Schritt-Anleitung für Zigbee2MQTT-Topics und Android-Kanal `buzzer_urgent`.

## Nächste Schritte (Welle B)
1. Reale Taster-Einbautiefe & Mikroschalter-Ausladung vermessen → bei Bedarf `total_height` in `housing.scad` anpassen.
2. `part = "fit_test"` (15 Min.) drucken und Toleranzen (Tasterloch, `SNZB-01P`, M3-Einschmelzmutter, Plakette) prüfen.
3. Prototyp 1 drucken (`body` + `lid`), mit `buzzer_automation.yaml` über Zigbee2MQTT testen.
4. Buzzer 2 & 3 drucken (für `MOBIL` mit `weight_mode = "none"`), löten, montieren, Plaketten gravieren/drucken & einkleben, SLA-Karte erstellen und verpacken.
