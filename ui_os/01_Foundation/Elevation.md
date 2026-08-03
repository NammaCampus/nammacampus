# 05_Elevation.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED

---

## Purpose

Define elevation and shadow rules.

---

## Elevation Levels

Level 0 → No Shadow

Level 1 → Cards

Level 2 → Floating Components

Level 3 → Dialogs & Bottom Sheets

---

## Shadow Style

Soft

Low Opacity

Large Blur

No Hard Shadows

---

## Components

Cards → Level 1

Bottom Navigation → Level 2

FAB → Level 2

Dialogs → Level 3

Bottom Sheet → Level 3

Search Suggestions → Level 2

---

## Rules

- Prefer borders before shadows.
- Use only one shadow per component.
- Never stack multiple shadows.
- No colored shadows.
- No heavy shadows.
- Shadows should support depth, not decoration.

---

## Flutter

Define shadows in `AppElevation`.

Never create inline `BoxShadow`.

---

## Figma

Use Effect Styles.

Never create local shadows.

---

## AI Rules

- Reuse elevation levels.
- Never invent new shadows.
- Maintain consistent depth throughout the app.