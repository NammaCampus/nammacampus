# 08_Grid.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED

---

## Purpose

Define the layout structure used across every screen.

---

## Grid System

8pt Grid

All spacing, sizing, and positioning must follow the 8pt grid.

---

## Screen Layout

Top App Bar

↓

Primary Action

↓

Main Content

↓

Secondary Content

↓

Bottom Navigation

---

## Margins

Horizontal

24

Top

16

Bottom

24

---

## Width

Cards

Full Width

Buttons

Full Width (Primary)

Content

Aligned to Screen Padding

---

## Safe Areas

Always respect device safe areas.

Never place content under the status bar or home indicator.

---

## Alignment

Default

Left Aligned

Center alignment only for:

- Splash
- Empty State
- Success State
- Error State

---

## Scrolling

Vertical by default.

Horizontal scrolling only for:

- Subject Cards
- Resource Carousel
- Categories

Never nest vertical scrolling.

---

## Rules

- One primary action per screen.
- Maintain a clear visual hierarchy.
- Keep section order consistent.
- Do not overcrowd the viewport.
- Every screen must be usable with one thumb.

---

## Flutter

Use consistent layout widgets.

Prefer `Padding`, `SafeArea`, `Expanded`, and `SingleChildScrollView`.

Avoid hardcoded positions.

---

## Figma

Use Auto Layout.

Apply constraints correctly.

Never manually align repeated elements.

---

## AI Rules

- Follow this layout on every screen.
- Reuse the same structure.
- Never invent new grids.
- Build screens from existing components only.