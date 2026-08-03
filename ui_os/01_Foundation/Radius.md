# 04_Radius.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED

---

## Purpose

Define all corner radius values used across the application.

---

## Radius Scale

4  → Small Elements

8  → Chips

12 → Inputs

16 → Cards (Default)

20 → Bottom Sheets

24 → Dialogs

999 → Pill Buttons

---

## Component Radius

Cards          → 16

Buttons        → 999

Text Fields    → 12

Search Bar     → 16

Filter Chips   → 8

Bottom Sheet   → 20

Dialogs        → 24

Bottom Nav     → 20

Avatar         → Circle

PDF Thumbnail  → 12

---

## Rules

- Use 16 as the default radius.
- Never mix multiple radii on the same component.
- Use pill radius only for buttons.
- Keep corners soft and consistent.
- Avoid sharp edges.

---

## Flutter

Create `AppRadius`.

Never hardcode radius values.

---

## Figma

Use Variables.

Do not create local radius values.

---

## AI Rules

- Reuse only these radius values.
- Never invent new radii.
- Keep the interface visually consistent.