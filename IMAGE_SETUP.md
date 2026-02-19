# Image Setup Guide

## 📸 Adding Your Product Images

The website is configured to use local images from the `/public/images` directory. Here's how to add your images:

### Directory Structure

```
public/
└── images/
    ├── products/          # Product images
    │   ├── sofa-1.jpg
    │   ├── sofa-1-2.jpg
    │   ├── bed-1.jpg
    │   └── ...
    ├── categories/        # Category images
    │   ├── sofas.jpg
    │   ├── beds.jpg
    │   └── ...
    ├── hero/             # Hero/banner images
    │   └── banner.jpg
    └── icons/            # Icons and logos
        └── logo.png
```

### Step 1: Prepare Your Images

**Recommended Specifications:**
- **Product Images**: 800x600px (4:3 ratio) or 1200x900px
- **Category Images**: 600x400px
- **Hero Images**: 1920x1080px
- **Format**: JPG for photos, PNG for logos/icons
- **Size**: Keep under 200KB per image (use compression)

### Step 2: Add Images to Public Folder

1. Copy your images to the appropriate folders in `/public/images/`
2. Name them clearly (e.g., `sofa-1.jpg`, `sofa-1-2.jpg` for multiple views)
3. Ensure names match those in `src/lib/products.ts`

### Step 3: Update Product Data

In `src/lib/products.ts`, update the image paths:

```typescript
{
  id: '1',
  name: 'Your Product',
  images: [
    '/images/products/your-product-1.jpg',
    '/images/products/your-product-2.jpg',
  ],
  // ... other fields
}
```

## 🎨 Image Optimization Tips

### 1. Use Image Compression
- **Online Tools**: TinyPNG, Squoosh, ImageOptim
- **Target**: 80-90% quality for photos
- **Before upload**: Compress all images

### 2. Use Correct Dimensions
```bash
# Using ImageMagick (if installed)
convert input.jpg -resize 800x600^ -gravity center -extent 800x600 output.jpg
```

### 3. WebP Format (Optional)
For better performance, convert to WebP:
```bash
# Using cwebp (if installed)
cwebp -q 80 input.jpg -o output.webp
```
Then update Next.js config to handle WebP.

## 🖼️ Temporary Placeholder Images

For development, you can use placeholders:

### Option 1: Use Placeholder Services (Current Setup)
The site will show colored placeholders if images are missing.

### Option 2: Generate Placeholder Images
Use this online tool: https://placehold.co/

Example URLs:
```
https://placehold.co/800x600/1B004E/white?text=Product+Name
```

### Option 3: Use Sample Furniture Images
Free stock photo sites:
- **Unsplash**: https://unsplash.com/s/photos/furniture
- **Pexels**: https://www.pexels.com/search/furniture/
- **Pixabay**: https://pixabay.com/images/search/furniture/

## 📋 Quick Checklist

- [ ] Create `/public/images/products/` folder
- [ ] Create `/public/images/categories/` folder
- [ ] Create `/public/images/hero/` folder
- [ ] Add product images (2 per product recommended)
- [ ] Add category images
- [ ] Add hero/banner images
- [ ] Compress all images
- [ ] Update `src/lib/products.ts` with correct paths
- [ ] Test in browser

## 🔧 Next.js Image Configuration

The project uses Next.js Image component for optimization. To add external image domains, update `next.config.js`:

```javascript
module.exports = {
  images: {
    domains: [
      'your-cdn-domain.com',
      'another-domain.com',
    ],
  },
}
```

## 🚀 Best Practices

1. **Naming Convention**
   - Use lowercase
   - Use hyphens, not spaces
   - Be descriptive: `grey-velvet-sofa-front.jpg`

2. **Multiple Views**
   - Front view
   - Side view
   - Detail shots
   - In-context shots

3. **Consistency**
   - Same lighting
   - Same background
   - Same aspect ratio

4. **Alt Text**
   - Already handled by product name
   - Descriptive for accessibility

## 📱 Responsive Images

Images automatically adjust for different screen sizes. No additional work needed!

## ❓ Troubleshooting

### Images Not Showing?
1. Check file path is correct
2. Check file name matches (case-sensitive)
3. Ensure image is in `/public` folder
4. Restart dev server: `npm run dev`

### Images Loading Slowly?
1. Compress images further
2. Convert to WebP format
3. Use smaller dimensions

### Getting 404 Errors?
- Image path must start with `/` (e.g., `/images/products/sofa.jpg`)
- File must be in `public` folder (not `src`)

---

Need help? Check the main README or create an issue!
