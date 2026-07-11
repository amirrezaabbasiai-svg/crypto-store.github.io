# Deployment Guide

## 🚀 Quick Deployment Options

### Option 1: Vercel (Recommended)

1. **Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/yourusername/crypto-store.git
   git push -u origin main
   ```

2. **Deploy to Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Import your GitHub repository
   - Vercel auto-detects Next.js configuration
   - Click "Deploy" - your site is live!

3. **Environment Variables**
   Add in Vercel dashboard under Settings → Environment Variables

### Option 2: GitHub Pages (Static Export)

1. **Update `next.config.js`**
   ```javascript
   /** @type {import('next').NextConfig} */
   const nextConfig = {
     output: 'export',
     images: {
       unoptimized: true,
     },
     reactStrictMode: true,
   }
   
   module.exports = nextConfig
   ```

2. **Update package.json**
   Add to scripts:
   ```json
   "export": "next build && next export"
   ```

3. **Enable GitHub Pages**
   - Go to repository Settings → Pages
   - Source: GitHub Actions
   - The workflow in `.github/workflows/deploy.yml` will handle deployment

### Option 3: Self-Hosted (VPS/Cloud)

1. **Build the application**
   ```bash
   npm run build
   ```

2. **Start production server**
   ```bash
   npm start
   ```

3. **Use PM2 for process management**
   ```bash
   npm install -g pm2
   pm2 start npm --name "crypto-store" -- start
   pm2 save
   pm2 startup
   ```

4. **Setup Nginx reverse proxy**
   ```nginx
   server {
       listen 80;
       server_name yourdomain.com;
   
       location / {
           proxy_pass http://localhost:3000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }
   }
   ```

## 🔒 Production Checklist

- [ ] Set `NODE_ENV=production`
- [ ] Configure `NEXTAUTH_SECRET` and `NEXTAUTH_URL`
- [ ] Setup MongoDB database
- [ ] Configure crypto payment webhooks
- [ ] Enable HTTPS with SSL certificate
- [ ] Setup error monitoring (Sentry)
- [ ] Configure analytics (Google Analytics / Plausible)
- [ ] Setup CDN for images
- [ ] Enable rate limiting
- [ ] Configure CORS properly

## 🌍 Domain Configuration

1. **Buy a domain** (Namecheap, GoDaddy, etc.)
2. **Add DNS records**:
   - A Record: `@` → Your server IP
   - CNAME: `www` → yourdomain.com
3. **SSL Certificate** (Let's Encrypt):
   ```bash
   certbot --nginx -d yourdomain.com -d www.yourdomain.com
   ```

## 📊 Monitoring & Analytics

### Error Tracking with Sentry

```bash
npm install @sentry/nextjs
```

Add to `next.config.js`:
```javascript
const { withSentryConfig } = require('@sentry/nextjs')

module.exports = withSentryConfig(nextConfig, {
  silent: true,
  org: 'your-org',
  project: 'crypto-store',
})
```

### Analytics

Add to `_app.tsx`:
```javascript
import { Analytics } from '@vercel/analytics/react'

function MyApp({ Component, pageProps }) {
  return (
    <>
      <Component {...pageProps} />
      <Analytics />
    </>
  )
}
```

## 🔄 CI/CD Pipeline

The GitHub Actions workflow (`.github/workflows/deploy.yml`) automatically:

1. Runs on push to `main` branch
2. Installs dependencies
3. Runs linter
4. Builds the project
5. Deploys to GitHub Pages (if configured)

To customize:
- Edit `.github/workflows/deploy.yml`
- Add tests: `npm test`
- Add security scans
- Add performance audits (Lighthouse CI)

## 🆘 Troubleshooting

### Build Errors
```bash
# Clear cache and reinstall
rm -rf .next node_modules
npm install
npm run build
```

### Crypto Payments Not Working
- Check API keys in environment variables
- Verify webhook URLs are accessible
- Test with testnet first (Goerli for Ethereum)

### MongoDB Connection Issues
- Whitelist IP address in MongoDB Atlas
- Check connection string format
- Verify credentials

## 📞 Support

- GitHub Issues: [Report a bug](https://github.com/yourusername/crypto-store/issues)
- Documentation: [Next.js Docs](https://nextjs.org/docs)
- Community: [Discord/Forum]

---

Made with ❤️ for the crypto community
