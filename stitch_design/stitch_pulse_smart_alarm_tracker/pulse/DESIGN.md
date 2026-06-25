---
name: Pulse
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1c1b1b'
  surface-container: '#201f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353534'
  on-surface: '#e5e2e1'
  on-surface-variant: '#c4c7c8'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#8e9192'
  outline-variant: '#444748'
  surface-tint: '#c6c6c7'
  primary: '#ffffff'
  on-primary: '#2f3131'
  primary-container: '#e2e2e2'
  on-primary-container: '#636565'
  inverse-primary: '#5d5f5f'
  secondary: '#4de082'
  on-secondary: '#003919'
  secondary-container: '#00b55d'
  on-secondary-container: '#003e1c'
  tertiary: '#ffffff'
  on-tertiary: '#2f3131'
  tertiary-container: '#e2e2e2'
  on-tertiary-container: '#636565'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e2e2e2'
  primary-fixed-dim: '#c6c6c7'
  on-primary-fixed: '#1a1c1c'
  on-primary-fixed-variant: '#454747'
  secondary-fixed: '#6dfe9c'
  secondary-fixed-dim: '#4de082'
  on-secondary-fixed: '#00210c'
  on-secondary-fixed-variant: '#005227'
  tertiary-fixed: '#e2e2e2'
  tertiary-fixed-dim: '#c6c6c7'
  on-tertiary-fixed: '#1a1c1c'
  on-tertiary-fixed-variant: '#454747'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353534'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '600'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: '1.2'
  title-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '500'
    lineHeight: '1.4'
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: '1.5'
  label-caps:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: '1'
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  container-padding-mobile: 1rem
  container-padding-desktop: 2.5rem
  gutter: 1rem
  stack-sm: 0.5rem
  stack-md: 1rem
  stack-lg: 2rem
---

## Brand & Style
The design system is built for a focused, high-performance environment where clarity and calm are paramount. The brand personality is professional, sleek, and unobtrusive, acting as a quiet partner in the user's daily productivity. 

The style is a disciplined **Monochrome Glassmorphism**. It utilizes depth through varying levels of translucency and background blurs rather than vibrant colors. The aesthetic mimics high-end hardware interfaces—cold, precise, and sophisticated. The UI should evoke a sense of quiet competence, reducing cognitive load for students and professionals managing complex schedules.

## Colors
The palette is intentionally restricted to a monochromatic spectrum to maintain focus. 

- **Foundation:** The canvas is a deep Dark Charcoal (#121212). 
- **Surfaces:** Layers are created using "frosted" white glass with low opacity (5-10%). This creates a silver-grey appearance against the dark backdrop.
- **Accents:** Pure white (#FFFFFF) is used for primary actions and high-priority information. 
- **System States:** Soft Green (#4ADE80) is the only chromatic color permitted, reserved exclusively for success states, completed streaks, or "on" toggles to provide a meaningful visual reward without breaking the calm atmosphere.
- **Borders:** Thin, silver-toned strokes provide definition to the glass panels.

## Typography
This design system employs **Inter** for its clinical precision and excellent readability at small sizes. 

The type hierarchy is designed for quick scanning. **Display** and **Headline** roles use tighter letter spacing and heavier weights to command attention for time displays and task headers. **Body** text remains airy and legible. **Label Caps** are used for secondary metadata (e.g., categories like "OFFICE" or "HEALTH") to create a structured, organized feel. White is reserved for titles, while secondary grey is used for body and labels to maintain a clear visual hierarchy.

## Layout & Spacing
The layout follows a **fluid grid** model with generous margins to avoid visual clutter. 

- **Rhythm:** A 4px baseline grid ensures tight vertical alignment.
- **Desktop:** 12-column grid with 40px margins.
- **Mobile:** Single column with 16px side margins. 
- **Grouping:** Use `stack-lg` for separating distinct functional areas (e.g., Alarms vs. Tasks) and `stack-sm` for internal card elements. 
- **Safe Areas:** Cards should never touch the edge of the screen; the glass effect is most effective when the dark background is visible around the perimeter.

## Elevation & Depth
Depth is communicated through **Background Blur** and **Tonal Layering** rather than traditional drop shadows.

1.  **Level 0 (Base):** Dark Charcoal background.
2.  **Level 1 (Cards):** 5% white opacity glass with a 20px-32px backdrop blur. A 1px border at 12% opacity provides a "rim light" effect.
3.  **Level 2 (Modals/Active):** 10% white opacity glass with a subtle 0.5px white inner stroke on the top and left edges to simulate a physical light source from the top-left.

Shadows, if used, must be extremely large, soft, and nearly invisible—used only to separate a modal from the card layer below it.

## Shapes
The shape language is modern and "Soft-Technical." Elements use a **Rounded (0.5rem)** base to feel approachable yet structured.

- **Main Cards:** `rounded-lg` (1rem) for a distinct, containerized look.
- **Control Elements:** Toggles and small action buttons use `rounded-xl` (1.5rem) or pill shapes to distinguish them from informational containers.
- **Stroke:** All strokes must be consistent at 1px width.

## Components

### Buttons
- **Primary:** Solid white background with dark charcoal text. No blur. High contrast.
- **Secondary:** Glass-fill with white 1px border. White text.
- **Ghost:** No background, silver-grey text.

### Cards & Lists
- **Glass Container:** Use the standard frosted effect. List items within a card should be separated by a thin 8% white opacity horizontal line.
- **Interactive States:** On hover or press, increase the glass opacity from 5% to 8% to provide tactile feedback.

### Form Inputs
- **Fields:** Darker than the background or slightly more opaque glass. 1px border that brightens to 40% white on focus.
- **Icons:** Use thin-stroke (1.5px) icons in silver-grey. Icons for Student/Office/Health should be minimal glyphs without containers.

### Toggles & Indicators
- **Switch:** When "Off", a dark grey track. When "On", the track or thumb glows in **Soft Green (#4ADE80)**.
- **Chips:** Small glass containers with `label-caps` typography to categorize tasks (e.g., "Personal").

### The Pulse (Unique Component)
- A subtle, breathing radial gradient behind the main alarm time, using a very low opacity white to simulate a soft "pulse" of light, reinforcing the brand identity without being distracting.