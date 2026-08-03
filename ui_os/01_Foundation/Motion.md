# 07_Motion.md

# NammaCampus UI OS
Version: 1.0
Status: LOCKED

---

## Purpose

Define motion and animation rules.

---

## Principle

Motion should improve usability.

Never animate for decoration.

---

## Duration

Fast → 150ms

Default → 200ms

Slow → 300ms

Never exceed 400ms.

---

## Animation Types

Page Transition

Fade + Slide

Button

Scale

Card

Fade

Bottom Sheet

Slide Up

Dialog

Fade

Loading

Skeleton

---

## Curves

Default

easeOut

Exit

easeIn

Spring

Only for micro interactions.

---

## Rules

- One animation at a time.
- Never animate every component.
- Keep interactions responsive.
- Avoid flashy effects.
- Respect Reduce Motion accessibility settings.

---

## Flutter

Create `AppMotion`.

Never hardcode durations or curves.

---

## Figma

Use Smart Animate.

Keep transitions under 300ms.

---

## AI Rules

Reuse these motion rules.

Never invent custom animations.

Motion must support usability, not decoration.