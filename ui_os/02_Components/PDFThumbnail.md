# 06_PDFThumbnail.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Display a visual preview or standardized placeholder for downloadable and viewable PDF documents (e.g., Question Papers, Books, Lab Manuals).

---

## Structure
1. Aspect Ratio Container (Standardized to standard document proportions, e.g., 3:4).
2. Preview Image (if available) OR Center Icon (if no preview).
3. Resource Type Badge or Icon overlay (Optional, for quick identification).

---

## Colors
Background (No Preview): `Disabled` (#F3F4F6) or `Surface` (#FFFFFF)[cite: 1].
Border: `Border` (#D9E2F2)[cite: 1].

**Resource Category Accents (Use for icons/badges):**
Question Papers: `#8B5CF6`[cite: 1]
Assignments: `#F59E0B`[cite: 1]
Lab Manuals: `#10B981`[cite: 1]
Books: `#EF4444`[cite: 1]

---

## Radius & Elevation
Radius: 12 (Strictly for PDF Thumbnails)[cite: 6].
Elevation: Level 0 (No Shadow)[cite: 2].
Always use borders instead of shadows to define the thumbnail edge[cite: 2].

---

## Icons
Library: Lucide Icons[cite: 4].
Size: 24 (Primary) for center placeholder, 16 (Small) for overlay badges[cite: 4].
Color: Match the specific Resource Color or use `Text Secondary` for generic files[cite: 1, 4].

---

## Spacing & Layout
Padding (Inside placeholder): 16[cite: 7].
Maintain strict 8pt grid alignment for any nested overlays[cite: 3].

---

## Motion
Loading State: Use Skeleton animation (Fade/Shimmer) filling the exact 3:4 bounding box[cite: 5].

---

## Rules
- Never stretch or distort the PDF preview image; use `BoxFit.cover` or center alignment.
- If a generated preview fails, gracefully fall back to the centered Lucide Icon placeholder.
- Maintain a consistent aspect ratio across all lists and grids to avoid messy UI alignments.

---

## Flutter Implementation
- Wrap the image or placeholder in `ClipRRect` using `AppRadius.pdfThumbnail` (12px)[cite: 6].
- Wrap the `ClipRRect` in a `Container` with a border defined by `AppColors.border`[cite: 1].
- Use `AspectRatio` widget to ensure the 3:4 (or preferred) document ratio remains stable regardless of screen size.