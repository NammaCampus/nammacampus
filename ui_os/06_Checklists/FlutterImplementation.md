# 02_FlutterImplementation.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 6-checklists

---

## Purpose
Ensure all Flutter code strictly adheres to the NammaCampus design tokens, preventing UI tech debt and maintaining a single source of truth.

---

## 1. Colors & Theming
- [ ] **No Hardcoded HEX:** Are all colors referencing `AppColors` or `context.colorScheme` rather than inline HEX strings[cite: 1]?
- [ ] **Theme Enforced:** Is the app strictly operating in light theme, ensuring no dark mode styles are generated[cite: 1]?
- [ ] **Backgrounds:** Is the main application background set to the `Background` token (`#F7F8FC`) instead of pure white[cite: 1]?

---

## 2. Typography
- [ ] **TextTheme Usage:** Is all text using predefined styles (e.g., Display, Section Title, Body) rather than hardcoded font sizes or weights[cite: 8]?
- [ ] **Strict Limits:** Are Card Titles limited to a maximum of 2 lines, and Descriptions limited to 3 lines, with ellipsis applied for overflow[cite: 8]?
- [ ] **Font Family:** Is the app exclusively using the Inter font family with no italics or underlines[cite: 8]?

---

## 3. Spacing, Layout & Grid
- [ ] **8pt Grid:** Are all margins, paddings, and gaps strictly using `AppSpacing` constants (multiples of 8)[cite: 7]?
- [ ] **Safe Areas:** Is `SafeArea` correctly implemented to keep content out of the device status bar and home indicator[cite: 3]?
- [ ] **Screen Layout:** Does the screen follow the correct hierarchy (Top App Bar → Primary Action → Main Content → Secondary Content → Bottom Navigation)[cite: 3]?
- [ ] **Scrolling:** Is vertical scrolling properly handled globally (e.g., `SingleChildScrollView`), and are nested vertical scroll views entirely avoided[cite: 3]?

---

## 4. Components & Shapes
- [ ] **Radius:** Are all corner radii using `AppRadius` constants (e.g., 16 for default cards, 999 for buttons, 12 for inputs) instead of manual double values[cite: 6]?
- [ ] **Elevation:** Are shadows defined exclusively via `AppElevation` (Levels 0-3), and are inline `BoxShadow` declarations completely eliminated[cite: 2]?
- [ ] **Icons:** Are all icons pulled from the `AppIcons` class using the Lucide Icons library, utilizing standard sizes (16, 20, 24, 28) and 2px stroke width[cite: 4]?

---

## 5. Motion & States
- [ ] **Animation Tokens:** Do all custom animations reference `AppMotion` for durations (max 400ms) and curves (default `easeOut`)[cite: 5]?
- [ ] **Loading States:** Are skeleton loaders used for content blocks to maintain layout structures instead of blocking the UI with full-screen spinners[cite: 5]?