# Perth Furniture & Fun - E-commerce Website

A modern Next.js e-commerce website for Perth Furniture & Fun, inspired by the original perthfurnitureandfun.com.au design.

## Features

### ✅ Implemented Features
- **Home Page**: Hero section, featured products, categories, and information sections
- **Product Listing**: Browse all products with filtering and search capabilities
- **Product Details**: Detailed product pages with image galleries, variants, and add to cart
- **Shopping Cart**: Full cart management with quantity updates and price calculations
- **Checkout**: Complete checkout flow with shipping and payment information
- **Order Success**: Confirmation page after successful order placement
- **Responsive Design**: Mobile-friendly layout that works on all devices
- **State Management**: Zustand for cart state management with persistence
- **TypeScript**: Full TypeScript support for type safety

### 🛒 E-commerce Functionality
- Add to cart functionality
- Remove from cart
- Update product quantities
- Cart persistence (saved in localStorage)
- Buy now (direct checkout)
- Product variants selection
- Price calculations
- Stock status display

### 🎨 Design Features
- Based on Perth Furniture & Fun's design
- Primary color: #1B004E (Dark Purple)
- Secondary color: #00E5B9 (Turquoise)
- Professional furniture store aesthetic
- Product cards with hover effects
- Category navigation
- Featured products section
- Responsive header and footer

## Tech Stack

- **Framework**: Next.js 15 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **State Management**: Zustand
- **Icons**: Lucide React
- **Image Handling**: Next.js Image component

## Getting Started

### Installation

1. Install dependencies:
\`\`\`bash
npm install
\`\`\`

2. Run the development server:
\`\`\`bash
npm run dev
\`\`\`

3. Open [http://localhost:3000](http://localhost:3000) in your browser

### Build for Production

\`\`\`bash
npm run build
npm start
\`\`\`

## Project Structure

\`\`\`
furniture-store/
├── src/
│   ├── app/              # Next.js app router pages
│   │   ├── cart/         # Shopping cart page
│   │   ├── checkout/     # Checkout page
│   │   ├── product/[id]/ # Individual product pages
│   │   ├── products/     # Products listing page
│   │   ├── order-success/ # Order confirmation page
│   │   ├── layout.tsx    # Root layout with header/footer
│   │   └── page.tsx      # Home page
│   ├── components/       # Reusable components
│   │   ├── Header.tsx
│   │   ├── Footer.tsx
│   │   └── ProductCard.tsx
│   ├── lib/              # Utility functions and data
│   │   └── products.ts   # Product data (to be replaced with API)
│   ├── store/            # State management
│   │   └── cartStore.ts  # Zustand cart store
│   └── types/            # TypeScript types
│       └── index.ts
├── public/               # Static assets
├── package.json
├── tsconfig.json
├── tailwind.config.ts
└── next.config.js
\`\`\`

## Future Enhancements

### Phase 1 - API Integration
- Connect to backend API for product data
- Real-time inventory management
- Product search and filtering
- User authentication

### Phase 2 - Payment Gateway
- Stripe integration
- PayPal integration
- Afterpay integration
- Secure payment processing

### Phase 3 - Additional Features
- User accounts and order history
- Product reviews and ratings
- Wishlist functionality
- Email notifications
- Admin dashboard
- Product recommendations
- Live chat support

### Phase 4 - Advanced Features
- Multi-currency support
- International shipping
- Advanced analytics
- SEO optimization
- Performance monitoring
- A/B testing

## Product Data

Currently using mock product data in \`src/lib/products.ts\`. Replace this with API calls when backend is ready.

Example API integration:
\`\`\`typescript
// lib/api.ts
export async function getProducts() {
  const response = await fetch('https://api.yourbackend.com/products');
  return response.json();
}
\`\`\`

## Deployment

### Vercel (Recommended)
1. Push code to GitHub
2. Import project to Vercel
3. Deploy

### Other Platforms
- Netlify
- AWS Amplify
- Digital Ocean
- Custom VPS

## Environment Variables

Create a \`.env.local\` file for environment variables:

\`\`\`env
NEXT_PUBLIC_API_URL=your_api_url
NEXT_PUBLIC_STRIPE_KEY=your_stripe_key
\`\`\`

## Contributing

1. Create a feature branch
2. Make your changes
3. Submit a pull request

## License

© 2024 Perth Furniture & Fun. All rights reserved.

## Contact

- **Address**: Unit 4, 164 Great Eastern Highway, Midvale, WA, 6056
- **Phone**: 0423 121 400
- **Email**: perthfurnitureandfun@gmail.com

---

Built with ❤️ using Next.js and Tailwind CSS
