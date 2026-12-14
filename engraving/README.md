# Gravur-Vorlagen (`engraving/`)

Alle SVG-Dateien sind im **1:1-Millimetermaßstab** angelegt und direkt kompatibel mit **LightBurn**, **xTool Creative Space**, **Inkscape** und **LaserGRBL**.

## Farbcodierung (Layer)

| Farbe | Hex | Bedeutung | Modus in LightBurn / xTool |
| :--- | :--- | :--- | :--- |
| **Rot** | `#FF0000` | Außenkontur (Schnitt) | **Cut / Line** |
| **Schwarz** | `#000000` | Text & Rahmen (Gravur) | **Engrave / Fill** (Linien wahlweise *Score/Line*) |

> **Tipp vor dem Lasern:** Falls deine Laser-Software SVG-Schriften nicht direkt übernimmt oder sich die Schriftart verschiebt, öffne die SVG kurz in Inkscape, wähle alles aus (`Strg+A`) und wandle Text in Pfade um (`Pfad → Objekt in Pfad umwandeln` / `Strg+Umschalt+C`).

## Enthaltene Dateien

### 1. `plaques.svg` – 3× Raum-Plaketten (`66,0 × 22,0 mm`, Eckenradius `1,5 mm`)
- **`SCHLAFZIMMER`**
- **`KINDERZIMMER`**
- **`MOBIL`**
- Passend exakt in die Plaketten-Aussparung von `../housing.scad` (`66,6 × 22,6 × 1,6 mm` inkl. `0,3 mm` Spiel je Seite).
- **Material-Empfehlung:**
  - *Favorit:* **1,6 mm Zweischicht-Laseracryl** (z. B. Schwarz matt / Gold oder Schwarz matt / Silber) – sitzt exakt bündig in der `1,6 mm` tiefen Aussparung.
  - *Alternative:* **2–3 mm geöltes Hartholz / Sperrholz** (z. B. Walnuss, Eiche) – steht leicht erhaben vor.
- **Montage:** Mit dünnem doppelseitigem Montageband (z. B. 3M 467MP / 300LSE) oder wenigen Punkten Gel-Sekundenkleber in die saubere Aussparung kleben.
- **3D-Druck-Alternative:** Falls die Plaketten statt per Laser lieber 3D-gedruckt werden sollen (z. B. zweifarbig mit Filamentwechsel oder AMS/MMU), liegt direkt im Hauptverzeichnis [`../plaques.scad`](../plaques.scad).

### 2. `sla_card.svg` – Service-Level-Agreement-Karte (A6: `105 × 148 mm`, Eckenradius `4 mm`)
- Beilage für das Weihnachtsgeschenk im Postkarten-/A6-Format.
- **Material-Empfehlung:** 3 mm Sperrholz/Walnuss (hell/dunkel graviert), 2–3 mm Zweischicht-Acryl oder Schiefer-Platte (dort roten Schnitt-Layer einfach deaktivieren!).
- Die Texte (z. B. Datum `24.12.2026` oder Formulierungen) lassen sich direkt im SVG mit jedem Texteditor oder in Inkscape/LightBurn anpassen.
