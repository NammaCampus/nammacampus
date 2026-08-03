# 07_SearchBar.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Provide a primary, highly visible input for users to search across resources, subjects, and campus data.

---

## Colors
Background: `Surface`[cite: 1]
Border: `Border`[cite: 1]
Placeholder Text: `Text Secondary`[cite: 1]
Input Text: `Text Primary`[cite: 1]

---

## Typography
Input Text: `Body` (16 / Regular)[cite: 8]
Placeholder: `Body` (16 / Regular) or `Supporting Text` (14 / Regular)[cite: 8]
Alignment: Left Aligned[cite: 3, 8]

---

## Icons
Library: Lucide Icons[cite: 4]
Leading Icon: Search (Size 20, Color: `Text Secondary`)[cite: 4]
Trailing Icon (Optional): Clear/Close or Filter (Size 20, Color: `Text Secondary`)[cite: 4]

---

## Spacing & Layout
Internal Padding: 16 (Horizontal and Vertical)[cite: 7]
Icon to Text Gap: 8[cite: 7]
Width: Full Width (spanning available space minus the 24px screen margin)[cite: 3, 7]

---

## Radius & Elevation
Radius: 16 (Strictly for Search Bar)[cite: 6]
Search Bar Elevation: Level 0 (No shadow, rely on the border)[cite: 2]
Search Suggestions (Dropdown/Sheet): Level 2[cite: 2]

---

## Interaction & Motion
Focus State: Change border color from `Border` to `Primary`[cite: 1].
Animation: Fast (150ms) fade transition on the border color[cite: 5].

---

## Rules
- Always provide a clear visual indicator when the search input is focused.
- The search bar must always include a leading search icon to establish context.
- When text is entered, reveal a trailing "X" icon to allow users to quickly clear the input.
- Never place the search bar under the status bar; always respect safe areas[cite: 3].

---

## Flutter Implementation
- Build using a `TextField` wrapped in consistent theming.
- Apply `AppRadius.searchBar` (16px) using `OutlineInputBorder`[cite: 6].
- Use `AppColors` for the `fillColor`, `enabledBorder`, and `focusedBorder`[cite: 1].
- For active search suggestions floating over content, wrap the suggestion container in `AppElevation.level2`[cite: 2].