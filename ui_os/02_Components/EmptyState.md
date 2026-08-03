# 02_EmptyState.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Provide clear, actionable feedback when there is no data to display (e.g., no saved books, empty search results, no downloads).

---

## Structure
Stacked vertically from top to bottom:
1. Icon or Minimal Illustration
2. Title
3. Description
4. Call to Action (CTA) Button (Optional, but recommended)

---

## Alignment
All elements must be strictly **Center Aligned** horizontally and vertically within the available view space.

---

## Colors
Icon/Illustration: `Text Secondary` (or `Primary Light` for soft background circles).
Title: `Text Primary`
Description: `Text Secondary`

---

## Typography
Title: `Section Title` (22 / SemiBold)
Description: `Supporting Text` (14 / Regular)
Maximum lines for description: 3

---

## Icons
Library: Lucide Icons
Size: Hero (28) or an expanded container (maximum 120x120 for illustrations).
Color: `Text Secondary`

---

## Spacing & Layout
Icon to Title Gap: 24
Title to Description Gap: 16
Description to CTA Gap: 32
Side Margins: 24 (Screen Padding)

---

## Motion
Entrance Animation: Fade + Slide Up.
Duration: Default (200ms).
Curve: easeOut.

---

## Rules
- Never present a completely blank screen to the user.
- The description must clearly state *why* the view is empty and *what* to do next.
- Avoid placing blame on the user in the copy.
- The CTA must be an `Outlined Button` unless it is the core primary action of the app.

---

## Flutter Implementation
- Use a `Column` wrapped in a `Center` or constrained to `MainAxisAlignment.center`.
- Apply horizontal padding using `AppSpacing`.
- Reference `AppTypography.sectionTitle` and `AppTypography.supportingText`.
- Only use components defined in the UI OS.