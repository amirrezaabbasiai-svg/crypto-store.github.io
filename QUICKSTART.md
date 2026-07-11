# ⚡ Quick Start Guide

Get your crypto e-commerce store running in **under 5 minutes**!

---

## 🚀 Option 1: Instant Setup (Recommended)

```bash
# 1. Clone/download the project
cd crypto-store

# 2. Install dependencies (2 minutes)
npm install

# 3. Start development server
npm run dev

# 4. Open browser
# Visit: http://localhost:3000
```

**That's it!** 🎉 Your store is now running.

---

## 🎯 What You Get

✅ **Homepage** - Beautiful product showcase  
✅ **Product Store** - Browse & filter products  
✅ **Shopping Cart** - Add items, see crypto prices  
✅ **Checkout** - Pay with BTC, ETH, USDT  
✅ **Admin Dashboard** - Manage products & orders  
✅ **Responsive** - Works on mobile & desktop  

---

## 📸 Quick Tour

### 1. Homepage (`/`)
- See featured products
- Filter by category
- Click any product to view details

### 2. Products Page (`/products`)
- Browse all products
- Search & filter
- Sort by price/name

### 3. Product Details (`/products/1`)
- View full product info
- See prices in USD & crypto
- Add to cart

### 4. Shopping Cart (`/cart`)
- Review items
- Choose crypto payment (BTC/ETH/USDT)
- Proceed to checkout

### 5. Checkout (`/checkout`)
- Enter shipping info
- Select payment method
- Complete order (mock payment)

### 6. Admin Dashboard (`/admin`)
- View sales stats
- Manage products
- Track orders

---

## 🔧 Customize in 2 Minutes

### Change Store Name

Edit `app/layout.tsx` line 13:
```typescript
<title>CryptoStore - Buy with Crypto</title>
```

### Add Your Products

Edit `data/products.ts`:
```typescript
export const products: Product[] = [
  {
    name: 'Your Product',
    priceUSD: 99,
    // ... add more fields
  }
]
```

### Change Colors

Edit `tailwind.config.js`:
```javascript
colors: {
  primary: {
    600: '#your-color',
  }
}
```

---

## 💳 Test Crypto Payments

The app includes **mock crypto payments** for testing.

**To test the flow:**
1. Add items to cart
2. Go to checkout
3. Select "Crypto" payment
4. Choose BTC/ETH/USDT
5. Click "Pay" → See success page

**No real crypto needed!** 🎉

---

## 🌐 Deploy to Production (10 minutes)

### Option A: Vercel (Easiest)

```bash
# 1. Push to GitHub
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/you/repo.git
git push -u origin main

# 2. Deploy to Vercel
# - Go to vercel.com
# - Import your repo
# - Click "Deploy"
# Done! 🚀
```

### Option B: GitHub Pages (Free)

```bash
# 1. Enable GitHub Pages in repo settings
# 2. Push to main branch
# 3. GitHub Actions auto-deploys
```

---

## 🆘 Stuck? 

### Common Issues

**Port 3000 already in use?**
```bash
# Kill the process
npx kill-port 3000

# Or use different port
npm run dev -- -p 3001
```

**Dependencies not installing?**
```bash
rm -rf node_modules package-lock.json
npm install
```

**Build errors?**
```bash
rm -rf .next
npm run build
```

---

## 📚 Next Steps

1. ✅ **Test the app** - Click around, add items to cart
2. ✅ **Customize products** - Edit `data/products.ts`
3. ✅ **Change styling** - Edit `tailwind.config.js`
4. ✅ **Add real images** - Put in `public/images/`
5. ✅ **Deploy to Vercel** - Go live in minutes!

---

## 🎁 Bonus: Useful Commands

```bash
# Development
npm run dev          # Start dev server
npm run build        # Build for production
npm start            # Start production server
npm run lint         # Check code quality

# Database (optional)
npm run seed         # Add sample data to MongoDB

# Deployment
vercel               # Deploy to Vercel (if Vercel CLI installed)
```

---

## 🚀 You're Ready!

Your crypto store is set up and ready to go.

**Questions?** 
- 📖 Read `README.md` for full documentation
- 🐛 Check `INSTALLATION.md` for detailed setup
- 🌐 See `DEPLOYMENT.md` for deployment options

**Now go build something awesome!** 🎉
