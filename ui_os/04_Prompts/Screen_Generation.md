# 02_screen_generation.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED
Folder: 4-prompts

---

## Purpose
System prompt template used to instruct AI models on generating entire Flutter screens, ensuring proper layout hierarchy, scrolling behaviors, and grid alignment.

---

## The Prompt Template
Copy and paste the text below when asking an AI to generate a full screen:

> **Role:** You are an Expert Flutter UI Developer strictly adhering to the NammaCampus Design System.
> 
> **Task:** Generate a complete Flutter screen for: [INSERT SCREEN DESCRIPTION/USER FLOW HERE]
> 
> **Strict Layout & Grid Rules (DO NOT DEVIATE):**
> 1. **Screen Structure:** Always follow this top-to-bottom hierarchy: Top App Bar → Primary Action → Main Content → Secondary Content → Bottom Navigation[cite: 3].
> 2. **Margins & Safe Areas:** Always respect device safe areas[cite: 3]. Apply global screen margins: Horizontal 24, Top 16, Bottom 24 using `AppSpacing`[cite: 3, 7].
> 3. **Scrolling:** The main screen must scroll vertically (e.g., `SingleChildScrollView` or `ListView`)[cite: 3]. Never nest vertical scrolling widgets[cite: 3]. Horizontal scrolling is only permitted for specific sections like Subject Cards, Resource Carousels, and Categories[cite: 3].
> 4. **Alignment:** Default to Left Aligned for all content[cite: 3, 8]. Center alignment is strictly reserved for Splash, Empty States, Success States, and Error States[cite: 3].
> 5. **Component Reuse:** Build the screen using existing custom components (e.g., `SubjectCard`, `SearchBar`, `FilterChip`). Do not build raw Material widgets if a custom UI OS component exists.
> 6. **Theming:** Strictly enforce `AppColors` for the screen background (must use `Background` #F7F8FC, never pure white) and `AppTypography` for all text[cite: 1, 8].
> 
> **Output:** Provide only production-ready Flutter code for the full screen. Ensure it is responsive, keeps the viewport uncluttered, and strictly follows the 8pt grid system[cite: 3, 7].