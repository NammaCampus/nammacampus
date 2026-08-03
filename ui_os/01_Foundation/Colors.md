# 01_Colors.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED

---

# Purpose

Define every color used throughout the application.

No screen, component, or feature may introduce colors outside this document unless approved.

This file is the single source of truth for all application colors.

---

# Design Principles

- Soft
- Calm
- Professional
- Student-focused
- High readability
- Light theme first
- Accessibility first

Avoid visual noise.

Content should always receive more attention than colors.

---

# Color Palette

## Primary

Purpose

Primary actions

Selected states

Important highlights

Brand identity

Value

HEX: #5B8DEF

---

## Primary Light

Purpose

Selected backgrounds

Tags

Soft containers

Cards

Value

HEX: #EAF2FF

---

## Accent

Purpose

Highlights

Featured resources

Important badges

Small attention areas

Never use as a primary button.

Value

HEX: #FFD166

---

## Success

Purpose

Upload completed

Success messages

Verification

Progress complete

Value

HEX: #6FCF97

---

## Warning

Purpose

Low importance warnings

Incomplete uploads

Storage limits

Value

HEX: #F4A261

---

## Error

Purpose

Validation errors

Failed uploads

Delete confirmation

Danger actions

Value

HEX: #EB5757

---

## Background

Purpose

Entire application background.

Must remain clean.

Never use pure white.

Value

HEX: #F7F8FC

---

## Surface

Purpose

Cards

Dialogs

Sheets

Inputs

Navigation

Value

HEX: #FFFFFF

---

## Border

Purpose

Card borders

Input borders

Dividers

Value

HEX: #D9E2F2

---

## Divider

Purpose

Light separation only.

Never dominate content.

HEX

#EDF2F7

---

## Text Primary

Purpose

Titles

Main content

Important information

Value

HEX

#1F2937

---

## Text Secondary

Purpose

Descriptions

Metadata

Hints

Inactive information

Value

HEX

#6B7280

---

## Text Disabled

Purpose

Disabled components

Unavailable actions

Value

HEX

#9CA3AF

---

# Resource Colors

These are used only as supporting colors.

Never use them as branding.

Notes

#5B8DEF

Question Papers

#8B5CF6

Assignments

#F59E0B

Lab Manuals

#10B981

Books

#EF4444

Saved

#EC4899

Downloads

#06B6D4

---

# Button Colors

Primary Button

Background

Primary

Text

White

Secondary Button

Background

Primary Light

Text

Primary

Outlined Button

Background

Transparent

Border

Primary

Text

Primary

Danger Button

Background

Error

Text

White

---

# Card Colors

Default

Surface

Selected

Primary Light

Disabled

#F3F4F6

---

# Search Bar

Background

Surface

Border

Border

Placeholder

Text Secondary

Input

Text Primary

---

# Navigation

Selected Icon

Primary

Unselected Icon

Text Secondary

Background

Surface

---

# Tags

Semester

Primary Light

Subject

Accent

New

Success

Trending

Warning

---

# Charts (Future)

Blue

Primary

Green

Success

Orange

Warning

Red

Error

Maximum four colors.

---

# Dark Theme

Not supported.

Do not generate dark mode.

---

# Accessibility

Minimum text contrast

WCAG AA

Never use colored text on colored backgrounds unless contrast passes accessibility.

Color must never be the only indicator.

Always pair with

Icon

Text

or Badge.

---

# Flutter

Create

AppColors

Do not hardcode HEX values anywhere else.

Use

context.colorScheme

or

AppColors constants.

---

# Figma

All colors must be Variables.

Never use local colors.

Never detach variables.

---

# AI Rules

Always reuse colors from this file.

Never invent colors.

Never introduce gradients.

Never use neon colors.

Never use glassmorphism colors.

Never use Material default colors.

Every component must reference these tokens only.

---

# Future

Additional colors require CTO approval.

No exceptions.