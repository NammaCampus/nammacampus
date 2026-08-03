# 04_FilterChip.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Allow users to filter content, make selections, or view categorized tags (e.g., semesters, subjects) in a compact horizontal space.

---

## States & Colors
**Unselected State**
Background: `Surface`[cite: 1]
Border: `Border`[cite: 1]
Text/Icon: `Text Secondary`[cite: 1]

**Selected State**
Background: `Primary Light`[cite: 1]
Border: `Primary`[cite: 1]
Text/Icon: `Primary`[cite: 1]

**Special Tag Colors**
Semester: `Primary Light`[cite: 1]
Subject: `Accent`[cite: 1]
New: `Success`[cite: 1]
Trending: `Warning`[cite: 1]

---

## Typography
Text Style: `Supporting Text` (14 / Regular)[cite: 8]
Alignment: Center

---

## Spacing & Layout
Horizontal Padding (Inside): 16[cite: 7]
Vertical Padding (Inside): 8[cite: 7]
Icon to Text Gap: 8[cite: 7]
Gap Between Chips: 8 (Small)[cite: 7]

---

## Radius & Elevation
Radius: 8 (Filter Chips)[cite: 6]
Elevation: Level 0 (No Shadow)[cite: 2]
Always prefer borders over shadows for chips[cite: 2].

---

## Icons (Optional)
Library: Lucide Icons[cite: 4]
Size: 16 (Small) or 20 (Default)[cite: 4]
Never use icons merely for decoration; they must add meaning[cite: 4].

---

## Motion
Interaction: Scale (Bounce effect on tap)[cite: 5]
Transition: Fade (Color change between selected/unselected)[cite: 5]
Duration: Fast (150ms)[cite: 5]

---

## Rules
- Always use horizontal scrolling for a row of filter chips if they exceed screen width[cite: 3].
- Never stack filter chips vertically unless acting as a multi-select grid.
- Color must never be the only indicator of selection; utilize a border or a check icon[cite: 1].

---

## Flutter Implementation
- Do not use the default Material `Chip` without aggressively overriding the styles.
- Build using a `GestureDetector` or `InkWell` wrapping a `Container`.
- Use `AppRadius.chip` (8px) and `AppColors` for states[cite: 1, 6].
- Manage horizontal scrolling with `SingleChildScrollView(scrollDirection: Axis.horizontal)`[cite: 3].