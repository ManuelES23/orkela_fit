---
description: "Dark Fitness design system for Orkela Fit. Use when working on theme, colors, typography, spacing, visual components, or styling decisions."
---

# Dark Fitness Design System

## Color Palette

### Dark Theme (Primary)

| Token              | Hex       | Usage                                                      |
| ------------------ | --------- | ---------------------------------------------------------- |
| `background`       | `#0A0A0A` | App scaffold background                                    |
| `surface`          | `#121212` | Cards, dialogs                                             |
| `surfaceVariant`   | `#1E1E1E` | Elevated cards, bottom sheets                              |
| `surfaceHigh`      | `#2A2A2A` | Inputs, selected items                                     |
| `primary`          | `#00E676` | Neon green — primary actions, active states, progress      |
| `secondary`        | `#FF6D00` | Energetic orange — secondary actions, highlights, warnings |
| `onBackground`     | `#FFFFFF` | Primary text on dark background                            |
| `onSurface`        | `#E0E0E0` | Body text on surfaces                                      |
| `onSurfaceVariant` | `#B3B3B3` | Secondary/caption text                                     |
| `disabled`         | `#666666` | Disabled text and icons                                    |
| `error`            | `#CF6679` | Error states                                               |
| `outline`          | `#333333` | Borders, dividers                                          |

### Light Theme (Alternate)

| Token              | Hex       | Usage                                         |
| ------------------ | --------- | --------------------------------------------- |
| `background`       | `#FAFAFA` | App scaffold background                       |
| `surface`          | `#FFFFFF` | Cards, dialogs                                |
| `surfaceVariant`   | `#F5F5F5` | Elevated cards                                |
| `primary`          | `#00C853` | Green (slightly darker for contrast on white) |
| `secondary`        | `#E65100` | Orange (slightly darker for contrast)         |
| `onBackground`     | `#121212` | Primary text                                  |
| `onSurface`        | `#333333` | Body text                                     |
| `onSurfaceVariant` | `#757575` | Secondary text                                |

## Typography

- **Font family:** Poppins (via google_fonts)
- **Fallback:** Montserrat

| Style            | Size | Weight         | Usage                        |
| ---------------- | ---- | -------------- | ---------------------------- |
| `displayLarge`   | 32   | Bold (700)     | Hero numbers (stats, weight) |
| `headlineMedium` | 24   | SemiBold (600) | Page titles                  |
| `titleLarge`     | 20   | SemiBold (600) | Section headers              |
| `titleMedium`    | 16   | Medium (500)   | Card titles, list items      |
| `bodyLarge`      | 16   | Regular (400)  | Body text                    |
| `bodyMedium`     | 14   | Regular (400)  | Secondary text, descriptions |
| `labelLarge`     | 14   | SemiBold (600) | Buttons, chips               |
| `labelSmall`     | 12   | Medium (500)   | Captions, metadata           |

## Spacing

Base unit: **8px**. All spacing values must be multiples of 4.

| Token  | Value | Usage                                    |
| ------ | ----- | ---------------------------------------- |
| `xs`   | 4     | Icon-to-text gap, tight internal padding |
| `sm`   | 8     | Between related items                    |
| `md`   | 12    | Internal card padding horizontal         |
| `lg`   | 16    | Standard padding, card content padding   |
| `xl`   | 24    | Between sections                         |
| `xxl`  | 32    | Page margins, large gaps                 |
| `xxxl` | 48    | Between major sections                   |

## Border Radius

| Element      | Radius             |
| ------------ | ------------------ |
| Cards        | 12                 |
| Buttons      | 8                  |
| Chips, tags  | 24 (fully rounded) |
| Input fields | 8                  |
| Bottom sheet | 16 (top only)      |
| FAB          | 16                 |

## Iconography

- Use **only** `Icon(Icons.xxx)` from Material Icons.
- **Never use emojis** in any context.
- Icon sizes: 16 (inline), 20 (list item), 24 (standard), 32 (feature), 48 (empty state).
- Active icons use `primary` color. Inactive use `disabled` color.

### Common Icons Reference

| Concept          | Icon                          |
| ---------------- | ----------------------------- |
| Workout/Training | `Icons.fitness_center`        |
| Home training    | `Icons.home`                  |
| Gym              | `Icons.sports_gymnastics`     |
| Calendar         | `Icons.calendar_today`        |
| Timer            | `Icons.timer`                 |
| Stats/Chart      | `Icons.bar_chart`             |
| Profile/User     | `Icons.person`                |
| Settings         | `Icons.settings`              |
| Weight           | `Icons.monitor_weight`        |
| Muscle           | `Icons.accessibility_new`     |
| Check/Complete   | `Icons.check_circle`          |
| Add              | `Icons.add`                   |
| Edit             | `Icons.edit`                  |
| Delete           | `Icons.delete`                |
| Notification     | `Icons.notifications`         |
| Target/Goal      | `Icons.track_changes`         |
| Fire/Streak      | `Icons.local_fire_department` |
| Rest             | `Icons.pause_circle`          |
| Play/Start       | `Icons.play_arrow`            |
| Arrow back       | `Icons.arrow_back`            |

## Component Patterns

### Primary Button

- Background: `primary` color, text: `#0A0A0A` (dark on green).
- Border radius: 8. Height: 48. Full width in forms.

### Secondary Button

- Outlined style. Border: `primary`. Text: `primary`.
- Same radius and height as primary.

### Card

- Background: `surface`. Border radius: 12.
- Padding: 16 all sides. Elevation: 0 (use color difference, not shadow).

### Input Field

- Fill color: `surfaceHigh`. Border radius: 8.
- Focused border: `primary`. Error border: `error`.
- Label and hint in `onSurfaceVariant`.

### Bottom Navigation

- Background: `surface`. 5 items max.
- Active: `primary` icon + label. Inactive: `disabled`.
- Items: Home, Plan, Train (center, larger), History, Profile.

### Progress Indicators

- Linear progress bar: track `surfaceHigh`, fill `primary` (gradient optional).
- Circular: `primary` color, `surfaceHigh` track.
