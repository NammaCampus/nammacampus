# 05_upload.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 3-patterns

---

## Purpose
Provide a seamless, step-by-step experience for users to contribute academic resources (e.g., PDFs, Notes) to the platform.

---

## Layout Structure
Follows strict vertical alignment[cite: 3]:
1. **Top App Bar:** Left-aligned Title ("Upload Resource")[cite: 3, 8].
2. **File Picker Zone:** Dashed border container or prominent Primary Button to select files.
3. **Metadata Form:** Inputs for Title, Subject (Filter Chips/Dropdown), and Semester[cite: 3].
4. **Bottom Action:** Full-width "Submit Upload" Primary Button anchored above the safe area[cite: 3].

---

## State Colors (Strictly Enforced)
- **Upload Completed:** `Success` (#6FCF97)[cite: 1].
- **Incomplete Upload / Missing Info:** `Warning` (#F4A261)[cite: 1].
- **Failed Upload:** `Error` (#EB5757)[cite: 1].

---

## Spacing & Grid
- **Screen Margins:** Horizontal 24, Top 16, Bottom 24[cite: 3, 7].
- **Section Gap (Picker to Form):** 32[cite: 7].
- **Form Input Gap:** 16 (Gap Between Inputs)[cite: 7].
- **Input Internal Padding:** 16[cite: 7].

---

## Typography & Radius
- **Form Labels:** `Supporting Text` (14 / Regular)[cite: 8].
- **Input Text:** `Body` (16 / Regular)[cite: 8].
- **Input Borders:** Radius 12 (`AppRadius.inputs`)[cite: 6].

---

## Motion & Loading
- **File Processing:** Use a subtle Progress Spinner (`Primary` color) inside the button or next to the file name; do not freeze the entire UI[cite: 5].
- **Success State Transition:** Fast (150ms) scale animation replacing the form with the `EmptyState` component configured for a "Success" message (Center Aligned)[cite: 3, 5].

---

## Flutter Implementation
- Wrap the main content in a `SingleChildScrollView` to prevent keyboard overflow issues[cite: 3].
- Use `SafeArea` to ensure the bottom submit button does not overlap home indicators[cite: 3].
- Use `AppColors.success`, `AppColors.warning`, and `AppColors.error` for validation feedback[cite: 1].
- Inputs must strictly use `AppRadius.inputs` (12px) and `AppColors.border` for their unselected outlines[cite: 1, 6].