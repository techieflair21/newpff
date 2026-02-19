# Quick Start Guide - Perth Furniture & Fun E-commerce Website

## 🚀 Getting Started in 5 Minutes

### Step 1: Install Dependencies
\`\`\`bash
cd furniture-store
npm install
\`\`\`

### Step 2: Run Development Server
\`\`\`bash
npm run dev
\`\`\`

### Step 3: Open in Browser
Navigate to: **http://localhost:3000**

That's it! Your furniture store is now running locally.

---

## 📱 What You'll See

### Home Page (/)
- Hero section with call-to-action
- Featured products from the catalog
- Categories showcase
- Company information
- Trust badges (Secure Payment, Fast Delivery, etc.)

### Products Page (/products)
- All products displayed in a grid
- Product cards with images and prices
- Quick "Add to Cart" buttons
- "View Details" links

### Product Detail Page (/product/[id])
- Large product images with gallery
- Product description and specifications
- Variant selection (if applicable)
- Quantity selector
- Add to Cart button
- Buy Now button (goes directly to checkout)

### Shopping Cart (/cart)
- List of all items in cart
- Quantity controls (increase/decrease)
- Remove items
- Price calculations
- Proceed to Checkout button
- Continue Shopping link

### Checkout (/checkout)
- Shipping information form
- Payment method selection
- Order summary sidebar
- Place Order button

### Order Success (/order-success)
- Confirmation message
- Next steps information
- Links to continue shopping

---

## 🛠 Key Features Implemented

### ✅ Core E-commerce Functions
- [x] Product browsing
- [x] Product search (UI ready)
- [x] Add to cart
- [x] Remove from cart
- [x] Update cart quantities
- [x] Cart persistence (localStorage)
- [x] Checkout flow
- [x] Order placement
- [x] Responsive design

### 🎨 Design Elements
- Based on Perth Furniture & Fun's actual website
- Professional color scheme (Purple & Turquoise)
- Mobile-responsive layout
- Product hover effects
- Category navigation
- Professional header & footer

---

## 🔧 Customization Guide

### Changing Colors
Edit `tailwind.config.ts`:
\`\`\`typescript
theme: {
  extend: {
    colors: {
      primary: "#1B004E",    // Change main color
      secondary: "#00E5B9",  // Change accent color
    },
  },
}
\`\`\`

### Adding Products
Edit `src/lib/products.ts` and add new products to the array:
\`\`\`typescript
{
  id: '9',
  name: 'Your Product Name',
  description: 'Product description',
  price: 999,
  originalPrice: 1299, // Optional
  category: 'Category Name',
  images: ['image-url'],
  inStock: true,
  featured: true,
}
\`\`\`

### Modifying Header Links
Edit `src/components/Header.tsx` to add/remove navigation items.

### Updating Footer Content
Edit `src/components/Footer.tsx` for contact information and links.

---

## 📦 Project Structure Explained

\`\`\`
furniture-store/
├── src/
│   ├── app/                    # Pages
│   │   ├── page.tsx           # Home page
│   │   ├── layout.tsx         # Root layout with header/footer
│   │   ├── cart/page.tsx      # Shopping cart
│   │   ├── checkout/page.tsx  # Checkout process
│   │   ├── products/page.tsx  # All products
│   │   └── product/[id]/      # Individual product pages
│   │
│   ├── components/             # Reusable components
│   │   ├── Header.tsx         # Site header with navigation
│   │   ├── Footer.tsx         # Site footer
│   │   └── ProductCard.tsx    # Product display card
│   │
│   ├── store/                  # State management
│   │   └── cartStore.ts       # Shopping cart state (Zustand)
│   │
│   ├── lib/                    # Data & utilities
│   │   └── products.ts        # Product catalog (mock data)
│   │
│   └── types/                  # TypeScript types
│       └── index.ts           # Type definitions
\`\`\`

---

## 🔗 Connecting to Your API

### Current Setup
Products are loaded from `src/lib/products.ts` (mock data).

### To Connect to Real API

#### Step 1: Create API utilities
Create `src/lib/api.ts`:
\`\`\`typescript
export async function getProducts() {
  const response = await fetch('https://your-api.com/products');
  if (!response.ok) throw new Error('Failed to fetch');
  return response.json();
}

export async function getProduct(id: string) {
  const response = await fetch(\`https://your-api.com/products/\${id}\`);
  if (!response.ok) throw new Error('Failed to fetch');
  return response.json();
}
\`\`\`

#### Step 2: Update pages to use API
In `src/app/products/page.tsx`:
\`\`\`typescript
import { getProducts } from '@/lib/api';

export default async function ProductsPage() {
  const products = await getProducts(); // Fetch from API
  // ... rest of component
}
\`\`\`

#### Step 3: Add environment variables
Create `.env.local`:
\`\`\`
NEXT_PUBLIC_API_URL=https://your-api.com
\`\`\`

---

## 💳 Adding Payment Gateway

### Stripe Integration Example

#### Step 1: Install Stripe
\`\`\`bash
npm install @stripe/stripe-js @stripe/react-stripe-js
\`\`\`

#### Step 2: Add Stripe keys
In `.env.local`:
\`\`\`
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...
\`\`\`

#### Step 3: Create payment intent API
Create `src/app/api/create-payment-intent/route.ts`

#### Step 4: Update checkout page
Wrap checkout with Stripe Elements and handle payment.

---

## 🚀 Deployment Options

### Option 1: Vercel (Recommended - Free for hobby)
1. Push code to GitHub
2. Go to [vercel.com](https://vercel.com)
3. Click "Import Project"
4. Select your GitHub repository
5. Click "Deploy"

### Option 2: Netlify
1. Push code to GitHub
2. Go to [netlify.com](https://netlify.com)
3. Click "Add new site"
4. Connect GitHub repository
5. Deploy

### Option 3: Custom Server
1. Build the project: `npm run build`
2. Upload build files to your server
3. Run: `npm start`

---

## 📝 Testing Checklist

Before going live, test these features:

- [ ] Browse products on home page
- [ ] Click into product details
- [ ] Add product to cart
- [ ] View cart
- [ ] Update quantity in cart
- [ ] Remove items from cart
- [ ] Proceed to checkout
- [ ] Fill out checkout form
- [ ] Complete order
- [ ] View order success page
- [ ] Test on mobile device
- [ ] Test on tablet
- [ ] Test on desktop

---

## 🐛 Common Issues & Solutions

### Issue: Port 3000 already in use
**Solution**: Kill the process or use different port
\`\`\`bash
npm run dev -- -p 3001
\`\`\`

### Issue: Images not loading
**Solution**: Add image domains to `next.config.js`
\`\`\`javascript
images: {
  domains: ['your-image-domain.com'],
}
\`\`\`

### Issue: Cart not persisting
**Solution**: Check browser localStorage is enabled

### Issue: Build errors
**Solution**: Delete `.next` folder and `node_modules`, then reinstall
\`\`\`bash
rm -rf .next node_modules
npm install
npm run dev
\`\`\`

---

## 📞 Need Help?

- Check the main README.md for detailed documentation
- Review Next.js documentation: https://nextjs.org/docs
- Check Tailwind CSS docs: https://tailwindcss.com/docs

---

## ✨ Next Steps

1. **Add Real Products**: Replace mock data with your actual product catalog
2. **Connect API**: Integrate with your backend API
3. **Add Payment**: Set up Stripe, PayPal, or Afterpay
4. **Add Search**: Implement product search functionality
5. **Add Filters**: Category and price filters
6. **User Accounts**: Add login and order history
7. **Admin Panel**: Create dashboard for managing products
8. **Email Notifications**: Set up order confirmation emails

---

Happy coding! 🎉
