# 02_profile.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 3-patterns

---

## Purpose
Display the user's academic identity, account details, and quick access to personal collections (Saved items, Downloads, and Settings).

---

## Layout Structure
Follow the strict vertical alignment rules[cite: 3]:
1. **Top App Bar:** Left-aligned or Center-aligned title ("Profile")[cite: 3].
2. **User Header:** Circular Avatar + Name + Academic Details (Email/ID).
3. **Academic Badges:** Filter Chips indicating Semester and Subject[cite: 1].
4. **Collections Menu:** Vertical list of navigation items (Saved, Downloads, Uploads).
5. **Primary/Danger Actions:** Logout or Edit Profile buttons.

---

## Spacing & Grid
- **Screen Margins:** Horizontal 24, Top 16, Bottom 24[cite: 3, 7].
- **Avatar to Name Gap:** 16[cite: 7].
- **Section Gap (Header to Collections):** 32[cite: 7].
- **List Items Gap:** 12[cite: 7].

---

## Typography
User Name: `Section Title` (22 / SemiBold)[cite: 8]
User Details (Email/ID): `Supporting Text` (14 / Regular)[cite: 8]
Menu Items: `Body` (16 / Regular)[cite: 8]

---

## Colors & Radius
- **Avatar:** Background `Primary Light`, Radius `Circle`[cite: 1, 6].
- **Collections Icons:** Use Resource Colors (Saved: `#EC4899`, Downloads: `#06B6D4`)[cite: 1].
- **Logout Button:** Use `Danger Button` styling (Background: `Error`, Text: `White`)[cite: 1].

---

## Interactions & Motion
- **Navigation:** Tapping a menu item uses the default Page Transition (Fade + Slide, 200ms)[cite: 5].
- **Logout Warning:** Must trigger a Dialog (Radius 24, Elevation Level 3) asking for confirmation[cite: 2, 6]. 

---

## Flutter Implementation
- Use a `SingleChildScrollView` to ensure safe scrolling on smaller devices[cite: 3].
- Build the Avatar using a `Container` with `BoxShape.circle` and `ClipOval`[cite: 6].
- Build menu items using consistent rows (Icon + 16px Gap + Text)[cite: 7].
- Never hardcode the Danger Button colors; use the established tokens[cite: 1].