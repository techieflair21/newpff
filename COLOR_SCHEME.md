# 🎨 Blue & Pink Color Scheme Guide

## Color Palette

### Primary Color (Blue)
- **Main**: `#2563EB` (Blue)
- **Usage**: Primary buttons, links, headings, icons
- **Hover**: Transitions to pink (#EC4899)

### Secondary Color (Pink)
- **Main**: `#EC4899` (Pink)  
- **Usage**: Hover states, accents, secondary buttons
- **Hover**: Transitions to blue (#2563EB)

## Button Styles

### Primary Button
```jsx
<button className="btn-primary">
  Click Me
</button>
```
- **Default**: Blue background
- **Hover**: Pink background with scale effect
- **Effect**: Smooth transition with shadow

### Secondary Button
```jsx
<button className="btn-secondary">
  Click Me
</button>
```
- **Default**: Pink background
- **Hover**: Blue background with scale effect

### Outline Button
```jsx
<button className="btn-outline">
  Click Me
</button>
```
- **Default**: Blue border with blue text
- **Hover**: Blue background with white text

## Gradients

### Text Gradient
```jsx
<h1 className="text-gradient">
  Gradient Text
</h1>
```
- Creates blue to pink gradient on text

### Background Gradient (Primary)
```jsx
<div className="gradient-primary">
  Content
</div>
```
- Blue gradient background

### Background Gradient (Secondary)
```jsx
<div className="gradient-secondary">
  Content
</div>
```
- Pink gradient background

## Interactive Elements

### Links
- Default: Blue (`text-primary`)
- Hover: Pink (`hover:text-secondary`)

### Icons
- Primary icons: Blue
- Hover: Pink

### Cards
- Shadow: Blue shadow on primary elements
- Shadow: Pink shadow on secondary elements

## Examples

### CTA Button (Blue → Pink on hover)
```jsx
<Link 
  href="/products"
  className="bg-primary hover:bg-secondary text-white px-8 py-4 rounded-xl transition-all duration-300 transform hover:scale-105"
>
  Shop Now
</Link>
```

### Icon with Color Change
```jsx
<div className="text-primary hover:text-secondary transition-colors">
  <ShoppingCart size={24} />
</div>
```

### Badge
```jsx
<span className="bg-primary text-white px-3 py-1 rounded-full">
  New
</span>
```

## Customization

To change colors, edit `tailwind.config.ts`:

```typescript
colors: {
  primary: {
    DEFAULT: "#2563EB", // Your blue color
    // ... other shades
  },
  secondary: {
    DEFAULT: "#EC4899", // Your pink color
    // ... other shades
  },
}
```

## Where Colors Are Applied

### Blue (Primary)
- Primary buttons (normal state)
- Navigation links
- Headings and important text
- Active states
- Pricing text
- Shopping cart badge
- Input focus rings

### Pink (Secondary)
- Button hover states
- Secondary buttons
- Accent highlights
- Icons on hover
- Progress bars
- Success messages
- Add to cart confirmation

### Combined (Blue → Pink)
- All interactive buttons
- CTA sections
- Card hover effects
- Link hover states
- Icon hover states

## Accessibility

The blue and pink combination provides:
- ✅ Good contrast ratios (WCAG AA compliant)
- ✅ Clear visual feedback on interactions
- ✅ Distinct hover states
- ✅ Easy to distinguish elements

## Tips

1. **Buttons**: Always use blue as default, pink on hover
2. **Text**: Use blue for emphasis, avoid pink for body text
3. **Backgrounds**: Light pink/blue tints for sections
4. **Gradients**: Combine both for vibrant effects
5. **Shadows**: Use matching color shadows for depth

---

**Note**: All buttons automatically transition from blue to pink on hover with smooth animations!
