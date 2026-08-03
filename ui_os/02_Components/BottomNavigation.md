# 01_BottomNavigation.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Define the primary bottom navigation bar for top-level app destinations.

---

## Structure
- Minimum 3, Maximum 5 destinations.
- Icon + Text Label layout.
- Icons must always be horizontally centered above the label.

---

## Colors
Background: `Surface`
Selected Item: `Primary`
Unselected Item: `Text Secondary`

---

## Typography
Label: `Caption` (12 / Medium)
Alignment: Center

---

## Icons
Library: Lucide Icons (Outline style, 2px stroke)
Size: 24
Selected Color: `Primary`
Unselected Color: `Text Secondary`

---

## Spacing & Layout
Top Padding: 12
Bottom Padding: Device Safe Area
Icon to Label Gap: 4 (Micro Gap)
Distribution: Space evenly across the full width.

---

## Borders & Elevation
Elevation: Level 2
Radius: 20 (Top-Left and Top-Right corners only)
Border: None (rely on elevation for separation)

---

## Motion & Interaction
Active State Transition: Fade color change.
Animation Duration: Default (200ms)
Animation Curve: easeOut
Never use heavy shifting or bubbling animations.

---

## Rules
- Never hide the bottom navigation on top-level screens.
- Hide bottom navigation on detail screens, forms, or full-screen dialogs.
- Labels must be single-line; avoid long words that require truncation.
- Never use horizontal scrolling within the navigation bar.

---

## Flutter Implementation
- Build using a custom widget to ensure exact matching of spacing and radius rules.
- Wrap content with `SafeArea(bottom: true, top: false)`.
- Apply `AppElevation.level2` and `AppRadius.bottomNav` (20px top corners).
- Reference `AppColors`, `AppSpacing`, and `AppTypography`.