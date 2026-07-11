# 📦 How to Add New Products (Step-by-Step Guide)

This guide shows you **exactly how to add new digital products** to your store. Super easy!

---

## 🚀 Method 1: Edit Code Directly (Easiest for beginners)

### Step 1: Open the Products File

Open `data/products.ts` in your code editor.

### Step 2: Copy This Template

Copy and paste this template at the end of the `products` array:

```typescript
  {
    id: '9',  // Increment this number for each new product
    name: 'Your Product Name',
    description: 'Describe your product here. What does it do? Why is it awesome?',
    price: 0.005,          // BTC price (will be auto-calculated)
    priceUSD: 150,          // USD price (set this!)
    image: '/images/your-product.jpg',
    category: 'templates',   // See categories below
    stock: 999,             // Always 999 for digital products
    cryptoPrices: {
      BTC: 0.005,          // Will be auto-calculated
      ETH: 0.085,
      USDT: 150
    },
    isDigital: true,
    fileSize: '25 MB',
    fileType: 'ZIP',
    technologies: ['React', 'Next.js', 'TypeScript'],  // List technologies used
    license: 'Commercial'   // MIT, Commercial, Personal, or GPL
  },
```

### Step 3: Fill in Your Product Details

**Required fields:**
- `id`: Unique number (increment from last product)
- `name`: Your product name
- `description`: What it does
- `priceUSD`: Price in USD (crypto prices auto-calculated)
- `category`: Choose from categories below
- `technologies`: Array of technologies/skills used

**Categories to choose from:**
- `'templates'` - Website/app templates
- `'boilerplate'` - Starter kits, boilerplate code
- `'tools'` - Scripts, tools, utilities
- `'themes'` - WordPress themes, UI themes
- `'datasets'` - ML datasets, training data
- `'bots'` - Discord bots, Telegram bots
- `'mobile-apps'` - Android/iOS apps
- `'plugins'` - VS Code extensions, WordPress plugins

### Step 4: Save and Test

1. Save the file
2. Your dev server will auto-reload
3. Visit http://localhost:3000/products
4. Your new product should appear! 🎉

---

## 🎨 Method 2: Use the Helper Function (Easier!)

I've created a helper function to make adding products super easy.

### Step 1: Open `data/products.ts`

### Step 2: Add Your Product Using the Helper

At the bottom of the file, you'll see this function:

```typescript
export function createDigitalProduct(
  id: string,
  name: string,
  description: string,
  priceUSD: number,
  category: string,
  technologies: string[],
  options?: {
    fileSize?: string
    fileType?: string
    license?: 'MIT' | 'Commercial' | 'Personal' | 'GPL'
    image?: string
  }
): Product
```

### Step 3: Create Your Product

Add this code to create a new product:

```typescript
// Example: Add a new product
export const myNewProduct = createDigitalProduct(
  '9',                                    // ID
  'My Awesome React Template',             // Name
  'A complete React starter kit with authentication, dashboard, and more!', // Description
  199,                                    // Price in USD
  'templates',                            // Category
  ['React', 'Next.js', 'Tailwind CSS'],  // Technologies
  {
    fileSize: '30 MB',
    fileType: 'ZIP',
    license: 'Commercial',
    image: '/images/my-product.jpg'
  }
)

// Then add it to the products array
export const products: Product[] = [
  // ... existing products
  myNewProduct,  // Add your new product here
]
```

**Benefits:**
- ✅ Auto-calculates crypto prices
- ✅ Sets stock to 999 (unlimited)
- ✅ Sets `isDigital: true`
- ✅ Less chance of errors

---

## 📸 Adding Product Images (Optional)

### Option 1: Use Default Icon (Recommended)

Your products will show a nice 💻 icon automatically. No images needed!

### Option 2: Add Custom Images

1. **Save your image** to `public/images/`
   - Name it something like `my-product.jpg`
   - Recommended size: 800x800 pixels
   - Formats: JPG, PNG, WebP

2. **Update the product** in `data/products.ts`:
   ```typescript
   image: '/images/my-product.jpg',
   ```

---

## 💰 Pricing Guide

### How to Set Prices

**Research similar products:**
- Check GitHub Marketplace
- Check ThemeForest
- Check CodeCanyon

**Suggested price ranges:**
- Simple script/tool: $10-50
- Boilerplate/starter kit: $50-200
- Complete template: $100-500
- Full application: $200-1000

### Crypto Prices (Auto-Calculated)

The helper function `createDigitalProduct()` auto-calculates crypto prices based on current rates:
- BTC: USD ÷ 45,000
- ETH: USD ÷ 2,800
- USDT: Same as USD

You can also manually update crypto prices in `cryptoPrices`.

---

## ✅ Checklist Before Publishing

- [ ] Product name is clear and descriptive
- [ ] Description explains what the product does
- [ ] Price is set in `priceUSD`
- [ ] Category is correct
- [ ] Technologies list is complete
- [ ] License type is specified
- [ ] File size and type are accurate
- [ ] ID is unique (no duplicates)

---

## 🎯 Example: Adding a New Product

Let's add a **React Native App Template**:

### Step 1: Open `data/products.ts`

### Step 2: Add This Code

```typescript
export const reactNativeTemplate = createDigitalProduct(
  '9',
  'React Native Social Media App',
  'Complete social media app template with Firebase backend, real-time chat, and user profiles. Ready to deploy to iOS and Android!',
  499,
  'mobile-apps',
  ['React Native', 'Firebase', 'Expo', 'React Navigation'],
  {
    fileSize: '65 MB',
    fileType: 'Expo Project',
    license: 'Commercial',
    image: '/images/rn-social-app.jpg'
  }
)
```

### Step 3: Add to Products Array

```typescript
export const products: Product[] = [
  // ... existing products
  reactNativeTemplate,  // Add at the end
]
```

### Step 4: Save and Test

1. Save the file
2. Check http://localhost:3000/products
3. Your new product is live! 🎉

---

## 🔄 Method 3: Create Admin Form (Advanced)

Want to add products through a web interface? 

I can create an **Admin Product Form** where you:
1. Fill out a form
2. Upload product files
3. Click "Add Product"
4. Done!

**Want me to build this?** Just ask!

---

## 🆘 Troubleshooting

### Issue: Product not showing up

**Solution:**
- Check that `id` is unique
- Make sure you added it to the `products` array
- Restart the dev server: `npm run dev`

### Issue: Crypto prices look wrong

**Solution:**
- Use `createDigitalProduct()` helper (auto-calculates)
- Or manually update `cryptoPrices` object

### Issue: Category filter not working

**Solution:**
- Make sure `category` matches exactly:
  - `'templates'`
  - `'boilerplate'`
  - `'tools'`
  - etc.

---

## 📚 Quick Reference

### License Types

- **MIT**: Free to use, modify, and distribute
- **Commercial**: Can be used in commercial projects
- **Personal**: Personal use only
- **GPL**: Open source, must share modifications

### File Types

Common file types for digital products:
- `ZIP` - Compressed archive
- `JavaScript` - JS/Node.js project
- `Python Package` - Python code
- `Android Studio Project` - Android app
- `Xcode Project` - iOS app
- `Jupyter Notebooks` - ML/Data science
- `HTML/CSS/JS` - Web files
- `VSIX` - VS Code extension

---

## 🎉 You're Done!

Your new product is now live in your store!

**Next steps:**
1. Test the checkout flow
2. Set up crypto payment processor
3. Deploy to production
4. Start selling! 💰

---

**Need help?** 
- Check `START_HERE.md` for general guidance
- Open a GitHub issue
- Email: support@cryptostore.com
