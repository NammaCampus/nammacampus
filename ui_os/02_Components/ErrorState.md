# 03_ErrorState.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Provide clear, actionable feedback when something goes wrong (e.g., network failure, server error, failed upload).

---

## Structure
Stacked vertically from top to bottom:
1. Error Icon 
2. Title
3. Error Description
4. Recovery Action (Button)

---

## Alignment
All elements must be **Center Aligned** horizontally and vertically[cite: 3].

---

## Colors
Icon: `Error` (#EB5757)[cite: 1]
Title: `Text Primary`[cite: 1]
Description: `Text Secondary`[cite: 1]

---

## Typography
Title: `Section Title` (22 / SemiBold)[cite: 8]
Description: `Supporting Text` (14 / Regular)[cite: 8]
Maximum lines for description: 3[cite: 8]

---

## Icons
Library: Lucide Icons[cite: 4]
Size: Hero (28)[cite: 4]
Color: `Error`[cite: 4]

---

## Spacing & Layout
Icon to Title Gap: 16[cite: 7]
Title to Description Gap: 16[cite: 7]
Description to Button Gap: 32[cite: 7]
Horizontal Screen Margins: 24[cite: 3, 7]

---

## Buttons
Primary Action (e.g., "Try Again"): Use `Primary Button` or `Secondary Button`[cite: 1].
Destructive Action (e.g., "Delete Anyway"): Use `Danger Button`[cite: 1].

---

## Motion
Entrance Animation: Fade[cite: 5].
Duration: Default (200ms)[cite: 5].

---

## Rules
- Never leave the user in a dead end; always provide a recovery action (e.g., Retry, Go Back).
- Keep error messages human-readable (never show raw system crash logs to the user).
- Do not overuse the `Error` color; keep it restricted to the icon and specific danger actions[cite: 1].

---

## Flutter Implementation
- Use a `Column` constrained to `MainAxisAlignment.center`.
- Implement `AppSpacing` for all vertical gaps[cite: 7].
- Use `AppColors.error` explicitly for the icon[cite: 1].
- Wrap the description in `Text` with `TextAlign.center`.