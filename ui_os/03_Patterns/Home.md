# 01_home.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 3-patterns

---

## Purpose
The primary landing screen. It must provide immediate access to search, quick categories, and the most relevant academic resources without overwhelming the user.

---

## Layout Structure
Follows the strict vertical screen layout[cite: 3]:
1. **Top App Bar:** Greeting (Left Aligned) + User Avatar (Right).
2. **Primary Action:** Search Bar.
3. **Secondary Action:** Filter Chips (Horizontal Scroll) for Semesters/Branches.
4. **Main Content:** "Recently Added" or "Continue Reading" (Resource Cards).
5. **Secondary Content:** "Browse by Subject" (Subject Cards in a Horizontal Carousel).
6. **Bottom Navigation:** Always visible[cite: 3].

---

## Spacing & Grid
- **Screen Margins:** Horizontal 24, Top 16, Bottom 24[cite: 3, 7].
- **Section Gap:** 32 between unrelated sections (e.g., Search to Categories)[cite: 7].
- **Item Gap:** 16 between cards, 8 between filter chips[cite: 7].
- **App Bar:** Top to Title is 16, Title to Search is 16[cite: 7].

---

## Typography
Greeting: `Section Title` (22 / SemiBold)[cite: 8]
Section Headers: `Card Title` (18 / SemiBold)[cite: 8]
Subtitle/Hints: `Supporting Text` (14 / Regular)[cite: 8]

---

## Scrolling
- **Main Axis:** Vertical scrolling for the entire screen[cite: 3].
- **Cross Axis:** Horizontal scrolling ONLY for Subject Cards, Resource Carousels, and Filter Chips[cite: 3].
- Never nest vertical scrolling views.

---

## Empty / Loading States
- **Loading:** Use Skeleton Loading (shimmer) matching the exact dimensions of the expected cards. Never use full-screen spinners here.
- **Empty:** If the user has no recent activity, hide the "Continue Reading" section entirely rather than showing an empty state. Keep the layout dense with discoverable content.

---

## Flutter Implementation
- Use a `Scaffold` with a custom `BottomNavigationBar`.
- Body should be `SafeArea(bottom: false)` containing a `SingleChildScrollView`.
- Apply `Padding` of `AppSpacing.screenHorizontal` (24px)[cite: 7].
- Use `Column` with `crossAxisAlignment: CrossAxisAlignment.start` for the main layout.
- Use `SizedBox(height: AppSpacing.sectionGap)` (32px) to separate layout blocks[cite: 7].