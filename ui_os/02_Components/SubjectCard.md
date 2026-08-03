# 08_SubjectCard.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Display subject information clearly, allowing users to browse and select their academic courses or modules.

---

## Colors
Background (Default): `Surface`[cite: 1]
Background (Selected): `Primary Light`[cite: 1]
Border: `Border`[cite: 1]

---

## Typography
Title: `Card Title` (18 / SemiBold)[cite: 8]
Description/Metadata: `Supporting Text` (14 / Regular)[cite: 8]
Title Limits: Maximum 2 lines with ellipsis (...)[cite: 8]
Description Limits: Maximum 3 lines with ellipsis (...)[cite: 8]
Alignment: Left Aligned[cite: 3, 8]

---

## Spacing & Layout
Padding (Inside): 16[cite: 7]
Gap Between Cards: 16[cite: 7]
Width: Full Width (for vertical lists)[cite: 3]

---

## Radius & Elevation
Radius: 16 (Default for Cards)[cite: 6]
Elevation: Level 1[cite: 2]
Rule: Prefer borders before shadows. If using a shadow, use only one and never stack them[cite: 2].

---

## Icons (Optional)
Library: Lucide Icons[cite: 4]
Size: 20 (Standard for Cards)[cite: 4]
Color: `Text Secondary` or `Primary`[cite: 1, 4]

---

## Motion
Interaction: Fade (Background color transition on tap/select)[cite: 5]
Duration: Default (200ms)[cite: 5]
Curve: easeOut[cite: 5]

---

## Rules
- Horizontal scrolling is explicitly permitted for Subject Cards if they are grouped into categories (e.g., by Semester)[cite: 3].
- Never overcrowd the card; content must receive more attention than colors or decorative elements[cite: 1, 3].
- Always pair icons with text labels when displaying metadata like credits or semester[cite: 1, 4].

---

## Flutter Implementation
- Use a `Container` wrapped in an `InkWell` or `GestureDetector`.
- Apply `AppRadius.card` (16) and `AppElevation.level1`[cite: 2, 6].
- Apply internal padding using `AppSpacing` (16px)[cite: 7].
- Enforce line limits on Text widgets using `maxLines: 2` and `overflow: TextOverflow.ellipsis`[cite: 8].