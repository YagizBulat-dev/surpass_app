---
name: Surpass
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
  on-surface-variant: '#c4c9ac'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#8e9379'
  outline-variant: '#444933'
  surface-tint: '#abd600'
  primary: '#ffffff'
  on-primary: '#283500'
  primary-container: '#c3f400'
  on-primary-container: '#556d00'
  inverse-primary: '#506600'
  secondary: '#c8c6c5'
  on-secondary: '#303030'
  secondary-container: '#474746'
  on-secondary-container: '#b7b5b4'
  tertiary: '#ffffff'
  on-tertiary: '#303030'
  tertiary-container: '#e4e2e1'
  on-tertiary-container: '#656464'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#c3f400'
  primary-fixed-dim: '#abd600'
  on-primary-fixed: '#161e00'
  on-primary-fixed-variant: '#3c4d00'
  secondary-fixed: '#e4e2e1'
  secondary-fixed-dim: '#c8c6c5'
  on-secondary-fixed: '#1b1c1c'
  on-secondary-fixed-variant: '#474746'
  tertiary-fixed: '#e4e2e1'
  tertiary-fixed-dim: '#c8c6c6'
  on-tertiary-fixed: '#1b1c1c'
  on-tertiary-fixed-variant: '#474747'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353534'
typography:
  display-lg:
    fontFamily: Montserrat
    fontSize: 48px
    fontWeight: '800'
    lineHeight: 52px
    letterSpacing: -0.02em
  display-lg-mobile:
    fontFamily: Montserrat
    fontSize: 36px
    fontWeight: '800'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Montserrat
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Montserrat
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-bold:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '700'
    lineHeight: 20px
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 16px
  md: 24px
  lg: 40px
  xl: 64px
  gutter: 16px
  margin-mobile: 20px
  margin-desktop: 48px
---

## Brand & Style
The design system is engineered for a high-performance fitness environment, targeting dedicated athletes who value precision and intensity. The brand personality is aggressive yet disciplined, leaning into a **High-Contrast / Bold** aesthetic that balances raw energy with professional utility. 

The visual narrative is driven by extreme contrast: a void-like dark background punctuated by high-visibility neon accents. This creates a focused, "heads-down" atmosphere that mimics a premium, dimly lit strength-training facility. The UI should evoke a sense of momentum, clarity, and elite status, ensuring that critical performance metrics are instantly legible during high-intensity activity.

## Colors
The palette is built on a "Neon-on-Carbon" foundation. The **Primary Neon Green (#CCFF00)** is used sparingly but impactfully for primary calls-to-action, progress indicators, and active states. 

The background utilizes **Dark Charcoal (#121212)** to maintain deep black levels on OLED screens, reducing eye strain in low-light gym environments. Surface levels are defined by subtle shifts in grey values to create container depth without relying on traditional drop shadows. Success states should leverage the primary neon, while destructive actions should use a high-chroma red to maintain the high-contrast urgency of the system.

## Typography
This design system employs a dual-typeface strategy to balance impact with readability. **Montserrat** is reserved for headlines and hero data points (like heart rate or weights), utilizing its ExtraBold and Black weights to convey strength and authority. 

**Inter** handles all functional and body text, providing a neutral, systematic clarity that balances the expressive nature of the headlines. For performance metrics, utilize tabular-lining figures to ensure numbers align perfectly in lists and dashboards. Headlines should use tight letter-spacing to feel "packed" and powerful, while small labels should use increased tracking for legibility at a glance.

## Layout & Spacing
The layout follows a strict 8px grid system to maintain a disciplined, rhythmic feel. On mobile, a 4-column fluid grid is used with 20px side margins to ensure content doesn't feel cramped. On larger screens, the system transitions to a 12-column centered layout with a maximum content width of 1200px.

Spacing should be generous between major sections to emphasize the minimalist aesthetic, but tight within component groups to signify relationship. Use "Heavy" vertical spacing (40px+) to separate different workout blocks or data categories, ensuring the user can process one piece of information at a time during exertion.

## Elevation & Depth
Depth in this design system is achieved through **Tonal Layers** rather than soft shadows. Since the background is #121212, interactive cards and surfaces should use #1E1E1E or #252525. 

To create "lift," use 1px solid borders in a slightly lighter grey (#333333) or very low-opacity white (white 10%). Shadows, if used, should be "Ambient Shadows"—extremely subtle, large spread, and pure black, acting more as a way to occlude the background than to create a physical light source. Primary action buttons may use a faint Neon Green outer glow (5-10% opacity) to simulate a "lit" effect against the dark UI.

## Shapes
The shape language is "Athletic-Modern." While the overall system is sharp and disciplined, interactive elements like buttons, input fields, and cards utilize a **Rounded (0.5rem)** base. Large-scale buttons and toggle chips should use **Pill-shaped (1rem+)** radii to provide a ergonomic, touch-friendly feel that contrasts against the rigid grid. Consistent corner radiuses across all nested elements are mandatory to maintain the "custom-engineered" feel of the interface.

## Components
- **Buttons:** Primary buttons are solid Neon Green (#CCFF00) with Black text, using a pill shape. Secondary buttons use a thick 2px outline of the primary color or a solid dark-grey surface.
- **Cards:** Cards should have no background blur; they are solid #1E1E1E containers. Use a 1px #333333 border to define edges against the black background.
- **Inputs:** Input fields are dark-grey with a bottom-heavy focus state. When focused, the border transitions to Neon Green.
- **Chips/Badges:** Use these for workout tags (e.g., "HIIT," "Strength"). They should be small, pill-shaped, with high-contrast text.
- **Progress Bars:** High-visibility Neon Green indicators on a dark grey track. For "Max Effort" states, consider a subtle gradient from Neon Green to a slightly more yellow-tinted lime.
- **Lists:** Workout exercises should be separated by thin 1px dividers in #252525, with large Montserrat numbers indicating set or rep counts.