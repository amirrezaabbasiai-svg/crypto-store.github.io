# 🚀 Installation & Setup Guide

## Prerequisites

- **Node.js** (v18 or higher) - [Download here](https://nodejs.org/)
- **npm** or **yarn** (comes with Node.js)
- **Git** - [Download here](https://git-scm.com/)
- **MongoDB** (optional - for production database)

## Quick Start (5 minutes)

### Option 1: Automated Setup (Recommended)

```bash
# Clone the repository
git clone https://github.com/yourusername/crypto-store.git
cd crypto-store

# Run the setup script
bash setup.sh

# Start development server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) 🎉

---

### Option 2: Manual Setup

#### Step 1: Create Next.js Project

```bash
npx create-next-app@latest crypto-store --typescript --tailwind --app
cd crypto-store
```

#### Step 2: Install Dependencies

```bash
npm install mongoose @web3auth/no-modal @web3auth/openlogin-adapter \
  ethers next-auth bcryptjs jsonwebtoken react-hook-form zod \
  @hookform/resolvers axios swr framer-motion react-hot-toast recharts

npm install -D @types/node @types/react @types/react-dom \
  autoprefixer postcss eslint eslint-config-next
```

#### Step 3: Copy Project Files

Copy all the files from this repository to your project directory:

- `app/` - All page routes and components
- `components/` - Reusable UI components
- `lib/` - Utility functions and database models
- `data/` - Mock data and types
- `public/` - Static assets
- Configuration files (tailwind.config.js, next.config.js, etc.)

#### Step 4: Environment Setup

```bash
# Copy example env file
cp .env.example .env.local

# Edit with your configuration
nano .env.local
```

#### Step 5: Run Development Server

```bash
npm run dev
```

---

## 🗄️ Database Setup (Optional)

### Option A: MongoDB Atlas (Cloud - Recommended)

1. Create account at [MongoDB Atlas](https://www.mongodb.com/atlas)
2. Create a new cluster
3. Get connection string
4. Add to `.env.local`:
   ```env
   MONGODB_URI=mongodb+srv://<username>:<password>@cluster.mongodb.net/crypto-store
   ```

### Option B: Local MongoDB

```bash
# Install MongoDB (macOS)
brew install mongodb-community

# Start MongoDB
brew services start mongodb-community

# Or using Docker
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

---

## 💳 Crypto Payment Setup

### Test Mode (Development)

The project includes mock crypto payments for testing. No setup required!

### Production Mode

#### 1. Coinbase Commerce (Recommended)

```bash
# Install Coinbase Commerce SDK
npm install @coinbase/commerce-node
```

Update `.env.local`:
```env
COINBASE_COMMERCE_API_KEY=your_api_key
COINBASE_COMMERCE_WEBHOOK_SECRET=your_webhook_secret
```

#### 2. MetaMask SDK (Direct Wallet Payments)

```bash
npm install @metamask/sdk
```

Add to your checkout page:
```typescript
import MetaMaskSDK from '@metamask/sdk'

const sdk = new MetaMaskSDK()
const ethereum = sdk.getProvider()
```

#### 3. Web3Auth (Social Login + Crypto)

```bash
npm install @web3auth/no-modal @web3auth/openlogin-adapter
```

Configure in `lib/web3auth.ts` (see documentation)

---

## 🔐 Authentication Setup

### NextAuth.js Configuration

```bash
npm install next-auth
```

Update `.env.local`:
```env
NEXTAUTH_SECRET=your_random_secret_key
NEXTAUTH_URL=http://localhost:3000
```

Create `[...nextauth].ts` route (see NextAuth docs)

---

## 📦 Build for Production

```bash
# Build the application
npm run build

# Start production server
npm start

# Or export static site (GitHub Pages)
npm run export
```

---

## 🌐 Deployment

### Vercel (Easiest - 1 click)

1. Push code to GitHub
2. Go to [vercel.com](https://vercel.com)
3. Import repository
4. Add environment variables
5. Deploy! 🚀

### GitHub Pages (Free)

1. Update `next.config.js`:
   ```javascript
   module.exports = {
     output: 'export',
     images: { unoptimized: true },
   }
   ```

2. Push to `main` branch
3. GitHub Actions will auto-deploy

### Docker (Self-hosted)

```dockerfile
# Dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
```

```bash
docker build -t crypto-store .
docker run -p 3000:3000 crypto-store
```

---

## 🐛 Common Issues

### Issue: `Module not found`

**Solution:**
```bash
rm -rf node_modules package-lock.json
npm install
```

### Issue: MongoDB connection failed

**Solution:**
- Check IP whitelist in MongoDB Atlas
- Verify connection string
- Use MongoDB Compass to test connection

### Issue: Crypto payments not working

**Solution:**
- Use testnet (Goerli for Ethereum)
- Check API keys
- Verify webhook URLs are accessible

---

## ✅ Verification Checklist

- [ ] `npm run dev` starts without errors
- [ ] Homepage loads at `localhost:3000`
- [ ] Products page displays items
- [ ] Cart functionality works
- [ ] Checkout page loads
- [ ] Admin dashboard accessible at `/admin`
- [ ] Database connects (if using MongoDB)
- [ ] Crypto payment flow works (test mode)

---

## 📚 Next Steps

1. **Customize Products**: Edit `data/products.ts`
2. **Add Real Images**: Place in `public/images/`
3. **Configure Payments**: Set up Coinbase Commerce / MetaMask
4. **Add Authentication**: Configure NextAuth.js
5. **Deploy**: Push to Vercel / GitHub Pages
6. **Monitor**: Add Sentry, Google Analytics
7. **Scale**: Add caching, CDN, load balancing

---

## 🆘 Need Help?

- 📖 [Next.js Docs](https://nextjs.org/docs)
- 💬 [GitHub Discussions](https://github.com/yourusername/crypto-store/discussions)
- 🐦 [Twitter](https://twitter.com/yourusername)
- 📧 Email: support@cryptostore.com

---

**Happy Building! 🚀**
