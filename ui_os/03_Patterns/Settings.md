# 04_settings.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 3-patterns

---

## Purpose
Provide a structured, easy-to-navigate interface for users to manage application preferences, account details, and view legal/app information.

---

## Layout Structure
Follow the strict vertical alignment rules[cite: 3]:
1. **Top App Bar:** Left-aligned Title ("Settings")[cite: 3, 8].
2. **Settings Groups:** Categorized list blocks (e.g., "Account", "Preferences", "About").
3. **List Items:** Row layout consisting of Leading Icon + Label + Trailing Widget (Toggle/Chevron).

---

## Spacing & Grid
- **Screen Margins:** Horizontal 24, Top 16, Bottom 24[cite: 3, 7].
- **Section Gap (Group to Group):** 32[cite: 7].
- **Group Title to First Item:** 16[cite: 7].
- **Grouped List Items Gap:** 16 (Spacing between items in the same category)[cite: 7].

---

## Typography & Colors
- **Group Titles:** `Card Title` (18 / SemiBold), Color: `Text Primary`[cite: 1, 8].
- **Item Labels:** `Body` (16 / Regular), Color: `Text Primary`[cite: 1, 8].
- **Item Descriptions (Optional):** `Supporting Text` (14 / Regular), Color: `Text Secondary`[cite: 1, 8].
- **Icons:** Color: `Text Secondary`, Size: 20[cite: 1, 4].

---

## Interactive Elements
- **Toggles (Switches):** Active state must use `Primary` color; inactive uses `Disabled` / `Text Secondary`[cite: 1].
- **Navigation Items:** Use a right-facing Chevron icon (Size 16, Color `Text Secondary`) to indicate a new screen will open[cite: 1, 4].
- **Destructive Actions:** "Delete Account" must use `Error` color for both text and icon[cite: 1].

---

## Motion
- **Page Transitions:** Fade + Slide (200ms)[cite: 5].
- **Toggles:** Fast scale/slide micro-interaction (150ms)[cite: 5].

---

## Flutter Implementation
- Use a `ListView` or `SingleChildScrollView` wrapped around a `Column`[cite: 3].
- Do not use default Material dividers; rely on the 16px grouped list whitespace[cite: 7].
- Build custom `ListTile` equivalents to strictly control the 8px icon-to-text gaps and maintain exact `AppTypography` usage[cite: 7, 8].