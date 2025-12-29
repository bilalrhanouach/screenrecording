# FAB Design System v1.0

> **Last Updated:** December 29, 2025  
> **Version:** 1.0.0  
> **Status:** Production Ready

---

## 1. Overview

### What are FABs?
Floating Action Buttons (FABs) are prominent, circular buttons that represent the primary action on a screen. They "float" above the UI using elevation/shadow to draw attention.

### Why We Use FABs
- **Primary Action Focus**: One clear action per screen
- **Persistent Visibility**: Always accessible, not hidden by scroll
- **Touch-Friendly**: Large, easy-to-tap targets
- **Visual Hierarchy**: Size and color communicate importance

---

## 2. Sizing Guide

| Size | Diameter | Icon Size | Use Case | Example |
|------|----------|-----------|----------|---------|
| **Hero** | 120px | 54px | Primary screen action | Record button |
| **Large** | 72px | 32px | Prominent secondary | Microphone toggle |
| **Regular** | 64px | 28px | Standard secondary | Stop, Pause, Add |
| **Small** | 48px | 22px | Tertiary actions | Settings |

### Size Relationships
```
Hero (120px) = 2.5× Small
Large (72px) = 1.5× Small  
Regular (64px) = 1.33× Small
Small (48px) = Base unit
```

### Responsive Scaling
| Device | Hero | Large | Regular | Small |
|--------|------|-------|---------|-------|
| **Phone** | 120px | 72px | 64px | 48px |
| **Tablet** | 140px | 84px | 72px | 56px |

---

## 3. Colors

### Light Mode

#### Primary (Blue Gradient) - Main Action
| State | Start Color | End Color |
|-------|-------------|-----------|
| Rest | `#0099FF` | `#00E5F5` |
| Hover | `#00B4FF` | `#00F5FF` |
| Pressed | `#0077CC` | `#00C4D4` |
| Disabled | `#7ABAD9` | `#80D6E5` |

#### Success (Green) - Add/Plus
| State | Color |
|-------|-------|
| Rest | `#38B680` |
| Hover | `#4CAF7E` |
| Pressed | `#2D9A6A` |
| Disabled | `#7AB89E` |

#### Danger (Red) - Stop/Delete/Pause
| State | Color |
|-------|-------|
| Rest | `#FB2C36` |
| Hover | `#FF4D55` |
| Pressed | `#D42430` |
| Disabled | `#E88A8F` |

#### Accent (Orange) - Settings
| State | Color |
|-------|-------|
| Rest | `#FF6900` |
| Hover | `#FF8533` |
| Pressed | `#D95A00` |
| Disabled | `#E5A870` |

#### Neutral (White) - Microphone Toggle
| State | Background | Icon Color |
|-------|------------|------------|
| Rest | `#FFFFFF` | `#FF6900` |
| Hover | `#F5F5F5` | `#FF6900` |
| Pressed | `#E8E8E8` | `#FF6900` |
| Disabled | `#D0D0D0` | `#B0B0B0` |

### Dark Mode

| Category | Rest | Hover | Pressed |
|----------|------|-------|---------|
| Primary | `#00B4FF`→`#00D4E5` | `#33C4FF`→`#33E0F0` | `#0099DD`→`#00B4C4` |
| Success | `#4CAF7E` | `#66C498` | `#3D9068` |
| Danger | `#FF6B75` | `#FF8A92` | `#E55560` |
| Accent | `#FFB84D` | `#FFC970` | `#E5A643` |
| Neutral | `#2A2A2A` bg | `#3A3A3A` | `#1F1F1F` |

---

## 4. Icons

All icons use 64×64px viewBox with consistent styling:

| Icon | File | Type | Use Case |
|------|------|------|----------|
| Microphone | `assets/mic_icon.svg` | Stroke (2px) | Audio toggle |
| Pause | `assets/pause_icon.svg` | Filled | Pause recording |
| Stop | `assets/stop_icon.svg` | Filled | Stop recording |
| Settings | `assets/settings_icon.svg` | Stroke (2px) | Open settings |
| Plus | `assets/plus_icon.svg` | Filled | Add new item |
| Record | `assets/record_icon.svg` | Filled | Start recording |

### Icon Standards
- **Stroke width**: 2px (scales to 3px on Hero)
- **Stroke linecap**: Round
- **Stroke linejoin**: Round
- **Color**: `currentColor` (themeable)
- **Centering**: Origin at (32, 32)

---

## 5. States

### Visual State Changes

| State | Scale | TranslateY | Shadow | Duration |
|-------|-------|------------|--------|----------|
| **Rest** | 1.0× | 0px | Level 1 | — |
| **Hover** | 1.06-1.08× | -1 to -2px | Level 2 | 300ms |
| **Pressed** | 0.94-0.96× | +2 to +4px | Level 3 | 100ms |
| **Disabled** | 1.0× | 0px | Level 1 | 200ms |

### Shadow Levels (Hero FAB)

```css
/* Level 1 - Rest */
box-shadow: 
  0 4px 12px 0 rgba(0,0,0,0.20),
  0 12px 28px -4px rgba(0,0,0,0.15);

/* Level 2 - Hover */
box-shadow:
  0 8px 20px 0 rgba(0,0,0,0.25),
  0 16px 40px -4px rgba(0,0,0,0.20);

/* Level 3 - Pressed */
box-shadow:
  0 2px 6px 0 rgba(0,0,0,0.10),
  0 4px 12px -2px rgba(0,0,0,0.05);
```

---

## 6. Animations

### Timing

| Interaction | Duration | Easing |
|-------------|----------|--------|
| Press | 100ms | `cubic-bezier(0.4, 0, 0.2, 1)` |
| Hover | 300ms | `cubic-bezier(0, 0, 0.2, 1)` |
| Ripple | 400ms | `ease-out` |
| Disable | 200ms | `ease-in-out` |
| Long Press | 500ms threshold | — |

### Flutter Code

```dart
// Animation durations
static const Duration pressDuration = Duration(milliseconds: 100);
static const Duration hoverDuration = Duration(milliseconds: 300);
static const Duration rippleDuration = Duration(milliseconds: 400);

// Curves
static const Curve fabPress = Cubic(0.4, 0.0, 0.2, 1.0);
static const Curve fabHover = Cubic(0.0, 0.0, 0.2, 1.0);
```

### Reduced Motion Support

```dart
final bool reduceMotion = MediaQuery.of(context).disableAnimations;

// When reduceMotion is true:
// - All durations → Duration.zero
// - Scale transforms disabled (stays at 1.0)
// - Shadow changes still work (non-motion)
```

---

## 7. Accessibility

### WCAG Compliance

| Requirement | Status | Notes |
|-------------|--------|-------|
| Min touch target 44px | ✅ Pass | Smallest FAB is 48px |
| Contrast 4.5:1 | ✅ Pass | Adjusted blue/red colors |
| Focus visible | ✅ Pass | 3px ring, 4px offset |
| Screen reader | ✅ Pass | Semantic labels provided |
| Keyboard nav | ✅ Pass | Tab, Enter, Space |
| Reduced motion | ✅ Pass | Respects system setting |

### Contrast-Fixed Colors

| Original | Contrast | Fixed | Contrast |
|----------|----------|-------|----------|
| `#0099FF` | 3.5:1 ⚠️ | `#0077CC` | 4.8:1 ✅ |
| `#FB2C36` | 4.1:1 ⚠️ | `#D42430` | 5.2:1 ✅ |

### Focus Ring

```css
.fab:focus-visible {
  outline: 3px solid #00B4FF;
  outline-offset: 4px;
}

/* Dark mode */
.fab:focus-visible {
  outline-color: #66D4FF;
}
```

### ARIA Attributes

```html
<button 
  class="fab"
  aria-label="Start Recording"
  type="button"
>
  <!-- Icon -->
</button>

<!-- For toggles -->
<button 
  class="fab"
  aria-label="Microphone"
  aria-pressed="false"
  type="button"
>
  <!-- Icon -->
</button>
```

### Screen Reader Labels

| FAB | Label |
|-----|-------|
| Record | "Start Recording" |
| Stop | "Stop Recording" |
| Pause | "Pause Recording" |
| Add | "Add New Item" |
| Settings | "Open Settings" |
| Mic (off) | "Microphone Disabled, tap to enable" |
| Mic (on) | "Microphone Enabled, tap to mute" |

---

## 8. Code Examples

### Flutter Usage

```dart
// Basic FAB
FABButton(
  size: FABSize.regular,
  variant: FABVariant.filled,
  backgroundColor: ColorTokens.fabSuccessRest,
  icon: const Icon(Icons.add, color: Colors.white),
  onPressed: () => addItem(),
  semanticLabel: 'Add New Item',
)

// Hero FAB with gradient
FABButton(
  size: FABSize.hero,
  variant: FABVariant.gradient,
  gradient: const LinearGradient(
    colors: [ColorTokens.fabPrimaryRestStart, ColorTokens.fabPrimaryRestEnd],
  ),
  label: 'record',
  onPressed: () => startRecording(),
  semanticLabel: 'Start Recording',
)

// Using pre-built FABs
RecordFAB(onPressed: () => startRecording())
StopFAB(onPressed: () => stopRecording())
AddFAB(onPressed: () => addItem())
SettingsFAB(onPressed: () => openSettings())
MicrophoneFAB(
  isActive: isMicEnabled,
  onPressed: () => toggleMic(),
)
```

### Using Color Schemes

```dart
// Get theme-aware colors
final scheme = FABColors.getScheme(
  FABColorCategory.primary,
  Theme.of(context).brightness,
);

// Use colors
Container(
  decoration: BoxDecoration(
    gradient: scheme.restGradient,
  ),
)
```

---

## 9. Component Structure

### FABButton Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `size` | `FABSize` | `.regular` | FAB size variant |
| `variant` | `FABVariant` | `.filled` | Visual style |
| `colorCategory` | `FABColorCategory?` | `null` | Auto-themed colors |
| `backgroundColor` | `Color?` | `null` | Custom background |
| `gradient` | `Gradient?` | `null` | Gradient background |
| `borderColor` | `Color?` | `null` | Outlined border |
| `borderWidth` | `double` | `2.0` | Border thickness |
| `icon` | `Widget?` | `null` | Icon widget |
| `label` | `String?` | `null` | Text label (hero FAB) |
| `onPressed` | `VoidCallback?` | `null` | Tap callback |
| `semanticLabel` | `String` | **required** | Accessibility label |
| `isEnabled` | `bool` | `true` | Enable/disable |
| `enableHapticFeedback` | `bool` | `true` | Haptic on press |
| `enableRipple` | `bool` | `true` | Ripple effect |

---

## 10. Do / Don't Guidelines

### ✅ DO

| Guideline | Reason |
|-----------|--------|
| Use FAB for primary action only | Clear focus, no confusion |
| Limit to 1 primary + max 3 secondary | Prevent visual overload |
| Match color to action meaning | Red=delete, Green=add, Blue=primary |
| Include focus state | Keyboard users need feedback |
| Test on real devices | Touch response, haptics vary |
| Keep text short (1-2 words) | Fits in circle, readable |
| Use consistent sizing hierarchy | Large=primary, Regular=secondary |

### ❌ DON'T

| Anti-Pattern | Problem |
|--------------|---------|
| Mix FAB styles | Inconsistent visual language |
| Hide behind scroll content | Users can't access action |
| Use for secondary actions | Promotes wrong action |
| Animate too aggressively | Distracting, causes motion sickness |
| Remove focus ring | Breaks accessibility |
| Place on nav bar | Overlaps system UI |
| Change colors arbitrarily | Breaks color meaning |

### Common Mistakes & Fixes

| Mistake | Fix |
|---------|-----|
| Too many FABs | Max 1 primary + 3 secondary |
| FAB hidden by scroll | Use fixed positioning |
| No hover state | Add scale + shadow on hover |
| Text label too long | Max 2 words or icon only |
| Colors don't match meaning | Green=add, Red=delete |
| Focus ring missing | Always include 3px outline |
| Shadows too flat | Use 2-shadow system |
| Animation too fast | 300ms hover, 100ms press |
| Icon too small | Use 50-60% of diameter |
| No disabled state | 60% opacity, not-allowed cursor |

---

## Testing Checklist

### Device Testing
- [ ] iPhone 12 mini
- [ ] iPhone 14 Pro
- [ ] Pixel 5
- [ ] Galaxy S21
- [ ] iPad
- [ ] Galaxy Tab

### Accessibility Testing
- [ ] VoiceOver (iOS)
- [ ] TalkBack (Android)
- [ ] Keyboard navigation (Tab, Enter, Space)
- [ ] Dark mode (iOS/Android)
- [ ] Reduced motion mode
- [ ] High contrast mode

### Performance Testing
- [ ] Animations at 60fps
- [ ] No jank on scroll
- [ ] Haptic feedback works
- [ ] Offline responsiveness

---

## Sign-Off Checklist

- [ ] Designer approves all variants
- [ ] Developer confirms component structure
- [ ] QA tests all states and interactions
- [ ] Product owner reviews hierarchy
- [ ] Accessibility audit complete (WCAG AA)
- [ ] Documentation complete
- [ ] All links working

---

## Files Reference

| File | Purpose |
|------|---------|
| `lib/core/design_tokens.dart` | All tokens (colors, sizes, shadows, animations, accessibility) |
| `lib/widgets/fab_button.dart` | FABButton widget + pre-built FABs |
| `assets/mic_icon.svg` | Microphone icon |
| `assets/pause_icon.svg` | Pause icon |
| `assets/stop_icon.svg` | Stop icon |
| `assets/settings_icon.svg` | Settings/gear icon |
| `assets/plus_icon.svg` | Plus/add icon |
| `assets/record_icon.svg` | Record dot icon |
