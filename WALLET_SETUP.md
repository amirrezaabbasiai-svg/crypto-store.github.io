# 🔐 Wallet Connection Setup Guide

Your "Connect Wallet" button is now **fully functional**! Here's everything you need to know.

---

## ✅ What's Already Working

### 1. **Connect Wallet Button** (Navbar)
- ✅ Appears in the top-right corner
- ✅ Click it to connect MetaMask
- ✅ Shows your wallet address when connected
- ✅ Green dot indicates connected status

### 2. **Wallet Features**
- ✅ Connects to MetaMask
- ✅ Displays formatted address (0x1234...5678)
- ✅ Handles connection errors
- ✅ Allows disconnect
- ✅ Remembers connection (localStorage)
- ✅ Auto-detects account changes

---

## 🚀 How to Test It

### Step 1: Install MetaMask

**If you don't have MetaMask yet:**
1. Go to https://metamask.io/download/
2. Install the browser extension
3. Create a wallet (or import existing)

### Step 2: Test the Connection

1. **Start your dev server:**
   ```bash
   npm run dev
   ```

2. **Open the app:**
   ```
   http://localhost:3000
   ```

3. **Click "Connect Wallet"** (top-right corner)

4. **Approve the connection** in MetaMask popup

5. **Success!** Your wallet address should appear

### Step 3: Verify It Works

- ✅ Button shows your address (0x1234...5678)
- ✅ Green dot appears (connected indicator)
- ✅ Click address to see dropdown
- ✅ Click "Disconnect" to disconnect

---

## 🛠️ How It Works (Technical)

### The Connection Flow

1. **User clicks "Connect Wallet"**
   → `WalletConnect.tsx` component

2. **Check for MetaMask**
   → `lib/web3.ts` → `isMetaMaskInstalled()`

3. **Request connection**
   → `(window as any).ethereum.request({ method: 'eth_requestAccounts' })`

4. **Save wallet address**
   → `localStorage.setItem('connectedWallet', address)`

5. **Update UI**
   → Show address with green dot

### Files Involved

```
components/WalletConnect.tsx   ← The connect button
lib/web3.ts                     ← Web3 utility functions
components/Navbar.tsx           ← Integrates WalletConnect
```

---

## 🔧 Customization Options

### Change Button Text

Edit `components/WalletConnect.tsx` line 89:

```typescript
<button onClick={connectWallet}>
  {isConnecting ? 'Connecting...' : 'Connect Wallet'}
  // Change to:
  // '🦊 Connect MetaMask'
</button>
```

### Change Address Display Format

Edit `lib/web3.ts` line 109:

```typescript
export function formatAddress(address: string): string {
  // Current: 0x1234...5678
  // Option 1: Show full address
  return address
  
  // Option 2: Show only first 6 chars
  return `${address.slice(0, 8)}...`
}
```

### Add Support for Other Wallets

Edit `components/WalletConnect.tsx`:

```typescript
const connectWallet = async () => {
  // Check for MetaMask
  if (typeof window !== 'undefined' && (window as any).ethereum) {
    // MetaMask logic...
  }
  // Add WalletConnect support
  else if ((window as any).walletConnect) {
    // WalletConnect logic...
  }
  // Add Coinbase Wallet support
  else if ((window as any).coinbaseWalletExtension) {
    // Coinbase Wallet logic...
  }
  else {
    alert('Please install MetaMask!')
  }
}
```

---

## 🌐 Using Real Crypto Payments

Currently, the wallet connects but payments are **mocked** (for testing).

### To Accept Real Crypto Payments:

#### Option 1: Coinbase Commerce (Easiest)

1. **Sign up:** https://commerce.coinbase.com
2. **Get API key**
3. **Update `.env.local`:**
   ```env
   COINBASE_COMMERCE_API_KEY=your_api_key
   ```
4. **Follow:** `DEPLOYMENT.md` → "Crypto Payment Setup"

#### Option 2: Direct Smart Contract (Advanced)

1. **Deploy a payment contract** to Ethereum/Polygon
2. **Update `lib/crypto.ts`** with contract ABI
3. **Call contract** when user clicks "Pay with Crypto"

#### Option 3: Use Web3Auth (Social Login)

1. **Sign up:** https://web3auth.io
2. **Install:** `npm install @web3auth/no-modal`
3. **Configure** (see Web3Auth docs)

---

## 📋 Common Issues & Fixes

### Issue: "MetaMask not installed" error

**Solution:**
- Install MetaMask from https://metamask.io/download/
- Refresh the page after installing
- Make sure MetaMask extension is unlocked

### Issue: Connection rejected

**Solution:**
- Open MetaMask extension
- Check if there's a pending connection request
- Click "Connect" in MetaMask popup

### Issue: Wallet address not showing after refresh

**Solution:**
- This is fixed! We now save to `localStorage`
- Check if `localStorage.getItem('connectedWallet')` exists
- If not, reconnect wallet

### Issue: "Nonce too high" error in MetaMask

**Solution:**
- Reset MetaMask account:
  - Open MetaMask → Settings → Advanced → Reset Account
- Or switch networks and switch back

---

## 🎯 Testing Checklist

- [ ] MetaMask installed and unlocked
- [ ] Click "Connect Wallet" → MetaMask pops up
- [ ] Approve connection → Address appears in navbar
- [ ] Refresh page → Wallet still connected
- [ ] Click address → Dropdown appears
- [ ] Click "Disconnect" → Wallet disconnects
- [ ] Reconnect → Works normally

---

## 🚀 Next Steps

### 1. **Test the Connection**
```bash
npm run dev
# Visit http://localhost:3000
# Click "Connect Wallet"
```

### 2. **Set Up Real Payments** (when ready)
- Read `DEPLOYMENT.md` → "Crypto Payment Setup"
- Sign up for Coinbase Commerce
- Add API keys to `.env.local`

### 3. **Customize the UI**
- Edit `components/WalletConnect.tsx`
- Change colors, text, behavior
- Add loading spinners, animations

### 4. **Add More Wallet Support**
- WalletConnect
- Coinbase Wallet
- Trust Wallet

---

## 💡 Pro Tips

1. **Use Testnet for testing**
   - Switch MetaMask to "Goerli" or "Sepolia"
   - Get free test ETH from faucet
   - Test payments without real money

2. **Check Browser Console**
   - Open DevTools (F12)
   - Look for errors in Console tab
   - Wallet errors will appear there

3. **Mobile Testing**
   - Use MetaMask Mobile browser
   - Or use WalletConnect for mobile wallets

---

## 🆘 Still Having Issues?

### Check These First:
- ✅ MetaMask installed?
- ✅ MetaMask unlocked?
- ✅ Correct network selected?
- ✅ No ad blockers interfering?

### Get Help:
- 📖 MetaMask Docs: https://docs.metamask.io
- 🐛 GitHub Issues: Create an issue
- 💬 Discord: Join our community

---

**Your wallet connection is now ready! 🎉**

Test it out and let me know if you need any changes!
