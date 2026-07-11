# CryptoStore - Next.js E-Commerce with Crypto Payments

A modern e-commerce platform built with Next.js, featuring cryptocurrency payment integration, admin dashboard, and seamless GitHub deployment.

## 🚀 Features

- **Product Store**: Browse and search products with category filtering
- **Crypto Payments**: Accept BTC, ETH, USDT, and other cryptocurrencies
- **Admin Dashboard**: Manage products, orders, and customers
- **Responsive Design**: Mobile-first design with Tailwind CSS
- **GitHub Deployment**: Automated CI/CD with GitHub Actions

## 🛠️ Tech Stack

- **Frontend**: Next.js 13, React, TypeScript
- **Styling**: Tailwind CSS
- **State Management**: SWR, React Hook Form
- **Charts**: Recharts
- **Deployment**: GitHub Pages / Vercel

## 📦 Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/crypto-store.git
cd crypto-store
```

2. Install dependencies:
```bash
npm install
```

3. Run the development server:
```bash
npm run dev
```

4. Open [http://localhost:3000](http://localhost:3000) in your browser.

## 🌐 Deployment

### GitHub Pages

1. Update `next.config.js` for static export:
```javascript
module.exports = {
  output: 'export',
  images: {
    unoptimized: true,
  },
}
```

2. Push to main branch - GitHub Actions will automatically deploy to GitHub Pages.

### Vercel (Recommended)

1. Import your GitHub repository to Vercel
2. Vercel will automatically detect Next.js and configure settings
3. Deploy with zero configuration

## 🔧 Configuration

### Environment Variables

Create a `.env.local` file:

```env
NEXT_PUBLIC_API_URL=http://localhost:3000
MONGODB_URI=your_mongodb_connection_string
NEXTAUTH_SECRET=your_nextauth_secret
NEXTAUTH_URL=http://localhost:3000
```

### Crypto Payment Setup

1. Sign up for a crypto payment processor (e.g., Coinbase Commerce, BitPay)
2. Add your API keys to environment variables
3. Configure webhook endpoints for payment confirmation

## 📁 Project Structure

```
crypto-store/
├── app/                    # Next.js 13 app directory
│   ├── admin/             # Admin dashboard pages
│   ├── cart/              # Shopping cart
│   ├── checkout/          # Checkout process
│   ├── products/          # Product pages
│   └── page.tsx           # Homepage
├── components/            # Reusable components
├── data/                 # Mock data and types
├── lib/                  # Utility functions
├── public/               # Static assets
└── README.md
```

## 🎨 Customization

### Adding Products

Edit `data/products.ts` to add or modify products:

```typescript
export const products: Product[] = [
  {
    id: '1',
    name: 'Your Product',
    description: 'Product description',
    price: 0.005,  // BTC price
    priceUSD: 150,
    image: '/images/product.jpg',
    category: 'electronics',
    stock: 25,
    cryptoPrices: {
      BTC: 0.005,
      ETH: 0.085,
      USDT: 150
    }
  },
  // Add more products...
]
```

### Styling

The project uses Tailwind CSS. Customize colors in `tailwind.config.js`:

```javascript
theme: {
  extend: {
    colors: {
      primary: {
        // Your custom color palette
      },
    },
  },
}
```

## 🔐 Admin Access

The admin dashboard is accessible at `/admin`. In production, implement proper authentication:

1. Use NextAuth.js for authentication
2. Add role-based access control
3. Protect admin routes with middleware

## 📊 Features Roadmap

- [ ] User authentication with Web3 wallets
- [ ] Real-time crypto price updates
- [ ] Order tracking system
- [ ] Customer reviews and ratings
- [ ] Multi-language support
- [ ] Progressive Web App (PWA)
- [ ] Inventory management system
- [ ] Email notifications

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

MIT License - feel free to use this project for personal or commercial purposes.

## 🆘 Support

For support, email support@cryptostore.com or open an issue on GitHub.

---

Built with ❤️ using Next.js
