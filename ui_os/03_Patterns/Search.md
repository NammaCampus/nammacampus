# 03_search.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 3-patterns

---

## Purpose
Define the dedicated search experience, allowing users to find specific resources, subjects, or documents efficiently without layout shifts.

---

## Layout Structure
Follow the strict screen layout rules[cite: 3]:
1. **Top Container:** `SearchBar` component (autofocused if navigated from home).
2. **Quick Filters:** Horizontal scrolling row of `FilterChip` components (e.g., "All", "Question Papers", "Books")[cite: 3].
3. **Content Area:** 
   - *Default State:* Recent searches or popular tags.
   - *Active Typing:* Search suggestions list floating with Level 2 elevation[cite: 2].
   - *Submitted State:* Vertical list of `SubjectCard` or Resource items.

---

## Spacing & Grid
- **Screen Margins:** Horizontal 24, Top 16 (respecting Safe Area)[cite: 3, 7].
- **Search Bar to Filters Gap:** 16[cite: 7].
- **Filters to Results Gap:** 24[cite: 7].
- **Results List Item Gap:** 12[cite: 7].

---

## Typography & Colors
- **Section Titles (e.g., "Recent Searches"):** `Card Title` (18 / SemiBold)[cite: 8].
- **Result Text:** `Text Primary`[cite: 1].
- **Placeholder/Empty Text:** `Text Secondary`[cite: 1].

---

## Empty & Error States
- **No Results:** Must display the `EmptyState` component strictly center-aligned[cite: 3]. The description must clearly state no matches were found for the specific query.
- **Network Failure:** Display the `ErrorState` component with a retry button[cite: 3].

---

## Motion
- **Entering Search:** Page Transition uses Fade + Slide (200ms)[cite: 5].
- **Results Loading:** Use Skeleton Loading (shimmer effect) mimicking the exact result cards; never use full-screen spinners here[cite: 5].

---

## Flutter Implementation
- Use `SafeArea` at the root[cite: 3].
- Keep the `SearchBar` static at the top within a `Column`, and wrap the results area in an `Expanded` containing a `ListView.builder` or `CustomScrollView`.
- Apply `AppSpacing.horizontal` (24px) to keep the search bar aligned with the screen padding[cite: 7].