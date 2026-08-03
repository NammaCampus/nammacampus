# 01_Accessibility.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 6-checklists

---

## Purpose
Ensure the application is inclusive, readable, and highly usable for all students, meeting WCAG AA standards.

---

## 1. Color & Contrast
- [ ] **WCAG AA Compliance:** Does all text meet the minimum WCAG AA contrast ratio against its background[cite: 1]?
- [ ] **State Indicators:** Is color never used as the *only* visual indicator of state[cite: 1]?
- [ ] **Pairing:** Are all colored states (Success, Warning, Error) paired with an Icon, Text, or Badge to ensure clarity for colorblind users[cite: 1]?
- [ ] **Backgrounds:** Is the app background set to `#F7F8FC` (never pure white) to reduce eye strain[cite: 1]?

---

## 2. Typography & Readability
- [ ] **Alignment:** Are all paragraphs and long-form text strictly left-aligned[cite: 3, 8]? (Center alignment is only for empty/error/success states).
- [ ] **Capitalization:** Are you avoiding ALL CAPS for paragraphs[cite: 8]?
- [ ] **Scaling:** Can the text scale dynamically based on the user's OS accessibility settings without breaking the layout?
- [ ] **Hierarchy:** Are there a maximum of 2 font weights per screen to avoid cognitive overload[cite: 8]?

---

## 3. Touch Targets & Spacing
- [ ] **Hit Areas:** Do all interactive elements (buttons, chips, icons) have a minimum touch target size of 48x48 logical pixels?
- [ ] **Spacing:** Is there adequate padding (minimum 16px) between grouped interactive elements to prevent accidental taps[cite: 7]?
- [ ] **Safe Areas:** Is all content kept clear of the device status bar and home indicator[cite: 3]?

---

## 4. Motion & Focus
- [ ] **Reduce Motion:** Does the app respect the user's OS "Reduce Motion" preference[cite: 5]?
- [ ] **Purposeful Animation:** Is every animation directly improving usability rather than just acting as decoration[cite: 5]?
- [ ] **Focus Management:** When a dialog or bottom sheet opens (Level 3 elevation), is the background content properly dimmed, and does screen reader focus move to the new surface[cite: 2]?

---

## 5. Flutter Implementation
- [ ] Wrap custom touchable widgets with `Semantics` to provide clear `label`, `hint`, and `button` properties.
- [ ] Set `excludeFromSemantics: true` on purely decorative Lucide Icons[cite: 4] to reduce screen reader noise.