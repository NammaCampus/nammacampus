# 01_icons.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 5-assets

---

## Purpose
Define the storage, management, and implementation of all icon assets to maintain a single source of truth and optimize app performance.

---

## Asset Source
**Primary Library:** Lucide Icons[cite: 4]
**Fallback:** Material Symbols Outlined[cite: 4]
Rule: Never import random SVGs from the web[cite: 4]. All icons must originate from this approved library.

---

## Styling Rules (Enforced at Asset Level)
- **Stroke Width:** Exactly 2px[cite: 4].
- **Edges:** Rounded[cite: 4].
- **Style:** Outline First[cite: 4].
Never mix filled and outlined icons[cite: 4].

---

## Asset Sizing & Bounding Boxes
Manage and implement icons strictly using these sizes:
- `16x16`: Status indicators and small badges[cite: 4].
- `20x20`: Buttons, Cards, and Inputs (Default)[cite: 4].
- `24x24`: Bottom Navigation and Dialogs[cite: 4].
- `28x28`: Hero elements and Empty States[cite: 4].

---

## Flutter Asset Management
- **Preferred Method:** Use the `lucide_icons` Flutter package to avoid manually managing raw SVG files.
- **Abstraction:** Create a static `AppIcons` class to map all icon references[cite: 4]. 
  *(Example: `static const IconData search = LucideIcons.search;`)*
- **No Rasters:** Never store `.png` or `.jpg` files for UI icons. 
- **Custom Icons:** If a specific academic icon is missing from Lucide and CTO approval is granted[cite: 1], export it as a clean SVG with a 2px stroke and convert it into a Flutter icon font.

---

## Color Application
- Raw SVGs (if used) must always be exported in solid black (`#000000`) with no inline fill/stroke styling.
- Colors must be dynamically applied in Flutter using `AppColors`:
  - Default: `Text Primary`[cite: 1, 4]
  - Selected: `Primary`[cite: 1, 4]
  - Inactive: `Text Secondary`[cite: 1, 4]
  - Danger: `Error`[cite: 1, 4]