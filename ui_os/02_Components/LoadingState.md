# 05_LoadingState.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 2-components

---

## Purpose
Provide visual feedback to the user while data is being fetched or processed, ensuring the application feels fast and responsive.

---

## Loading Types
1. **Skeleton Loading** (Default): Used for all content-heavy screens (e.g., cards, lists, resources).
2. **Progress Spinner**: Used only for small inline actions (e.g., button loading, small component refresh).

---

## Colors
**Skeleton Base:** `Disabled` (#F3F4F6)[cite: 1]
**Skeleton Highlight/Shimmer:** `Primary Light` (#EAF2FF)[cite: 1]
**Spinner:** `Primary` (#5B8DEF)[cite: 1]

---

## Structure & Skeletons
- Skeletons must exactly mimic the layout and dimensions of the actual content that is loading.
- Use rectangles with `AppRadius.default` (16px) for cards/images[cite: 6].
- Use rectangles with `AppRadius.small` (4px) or pill radius (999px) for text lines[cite: 6].

---

## Motion
Animation Type: Skeleton (Shimmer effect)[cite: 5]
Duration: Slow (300ms) to Default (200ms) for loops[cite: 5]
Curve: easeOut[cite: 5]

---

## Spacing
- Skeleton items must maintain the exact same `AppSpacing` as the loaded content (e.g., 16px between cards, 12px between list items)[cite: 7].
- Do not shrink or compress spacing during the loading phase[cite: 7].

---

## Rules
- Never freeze the UI without a visual indicator.
- Always prefer Skeleton Loading over full-screen spinners for data fetching[cite: 5].
- Never stack a spinner on top of a skeleton.
- Button loading states must disable the button to prevent multiple submissions.

---

## Flutter Implementation
- Use a package like `shimmer` or implement a custom implicitly animated widget.
- Ensure the shimmer highlight color uses `AppColors.primaryLight` and the base color uses `AppColors.disabled`[cite: 1].
- Do not hardcode heights/widths unless absolutely necessary; let the skeleton fill the expected bounding box.