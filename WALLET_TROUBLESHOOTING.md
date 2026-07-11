# 🔧 Wallet Connection Troubleshooting Guide

Having trouble connecting your wallet? This guide will help you fix it!

---

## ✅ Quick Checklist

Before we start, make sure:
- [ ] You're using a **desktop browser** (Chrome, Firefox, Brave, Edge)
- [ ] **MetaMask is installed** (or another Web3 wallet)
- [ ] **MetaMask extension is unlocked** (not locked)
- [ ] You have **at least one account** in MetaMask
- [ ] You're accessing the site via **http://localhost:3000** (not file://)

---

## 🔍 Step-by-Step Troubleshooting

### Step 1: Check if MetaMask is Installed

**How to check:**
1. Look for the MetaMask fox icon 🦊 in your browser toolbar
2. If you don't see it, you need to install it

**Install MetaMask:**
1. Go to https://metamask.io/download/
2. Click "Install MetaMask for [Your Browser]"
3. Follow the installation steps
4. Create a new wallet OR import existing one
5. **Refresh your CryptoStore page**

---

### Step 2: Make Sure MetaMask is Unlocked

**How to check:**
1. Click the MetaMask icon in your toolbar
2. If it asks for a password, enter it to unlock
3. You should see your account balance

**If MetaMask is locked:**
- Click the MetaMask icon
- Enter your password
- Click "Unlock"
- **Refresh your CryptoStore page**

---

### Step 3: Test the Connection

1. **Start your dev server:**
   ```bash
   npm run dev
   ```

2. **Open the app:**
   ```
   http://localhost:3000
   ```

3. **Click "Connect Wallet"**
   - A MetaMask popup should appear
   - Click "Next" → "Connect"

4. **Success!** Your wallet address should appear in the navbar

---

## 🐛 Common Errors & Fixes

### Error 1: "MetaMask is not installed"

**Cause:** MetaMask extension not installed or disabled

**Fix:**
1. Install MetaMask from https://metamask.io/download/
2. After installing, **refresh the page** (F5 or Ctrl+R)
3. Try clicking "Connect Wallet" again

**Alternative:** Check if extension is disabled:
- Chrome: Go to `chrome://extensions/`
- Find MetaMask
- Make sure the toggle is ON (blue)

---

### Error 2: "Connection rejected" (Error code 4001)

**Cause:** You clicked "Cancel" in the MetaMask popup

**Fix:**
1. Click "Connect Wallet" again
2. When MetaMask popup appears, click **"Next"** (not Cancel)
3. Click **"Connect"** to approve

---

### Error 3: "Request already pending" (Error code -32002)

**Cause:** MetaMask already has a pending connection request

**Fix:**
1. Look for the MetaMask popup (might be behind other windows)
2. Either approve or reject the pending request
3. Try clicking "Connect Wallet" again

**Or:**
- Close and reopen the MetaMask extension
- Refresh the page
- Try again

---

### Error 4: Nothing happens when clicking "Connect Wallet"

**Cause:** JavaScript error or MetaMask not properly injected

**Fix:**
1. **Check browser console:**
   - Press F12 to open DevTools
   - Go to "Console" tab
   - Look for red error messages
   - Take a screenshot and ask for help

2. **Try incognito/private mode:**
   - Open incognito window (Ctrl+Shift+N or Cmd+Shift+N)
   - Install MetaMask in incognito (if not already)
   - Test the connection

3. **Clear browser cache:**
   - Press Ctrl+Shift+Delete (or Cmd+Shift+Delete)
   - Select "Cached images and files"
   - Click "Clear data"
   - Refresh the page

---

### Error 5: "MetaMask is locked" (Connection fails silently)

**Cause:** MetaMask is installed but locked

**Fix:**
1. Click the MetaMask icon in toolbar
2. Enter your password to unlock
3. Refresh the page
4. Try connecting again

---

### Error 6: Wallet connects but address doesn't appear

**Cause:** UI not updating properly

**Fix:**
1. **Refresh the page** (F5)
2. Check if `localStorage` has the wallet address:
   - Press F12 → "Console" tab
   - Type: `localStorage.getItem('connectedWallet')`
   - If it returns an address, the wallet IS connected
   - Refresh the page to update UI

3. **Clear localStorage and reconnect:**
   ```javascript
   // In browser console
   localStorage.removeItem('connectedWallet')
   // Then refresh and reconnect
   ```

---

## 🌐 Browser-Specific Issues

### Chrome / Brave

**Issue:** MetaMask not detected
**Fix:**
1. Go to `chrome://extensions/`
2. Find MetaMask
3. Make sure "Enabled" is checked
4. Refresh the page

### Firefox

**Issue:** MetaMask popup doesn't appear
**Fix:**
1. Go to `about:addons`
2. Find MetaMask
3. Make sure it's enabled
4. Refresh the page

### Safari (Not Recommended)

**Issue:** Web3 not supported well
**Fix:**
- Use Chrome, Firefox, or Brave instead
- Safari has limited Web3 support

---

## 🔄 Reset MetaMask (Last Resort)

If nothing works, try resetting MetaMask:

**⚠️ Warning:** This will NOT delete your accounts or private keys. It just resets the connection state.

**How to reset:**
1. Open MetaMask
2. Click the three dots (⋮) → "Settings"
3. Go to "Advanced"
4. Scroll down → Click "Reset Account"
5. Confirm the reset
6. Refresh your CryptoStore page
7. Try connecting again

---

## 🧪 Test if MetaMask is Working

**Run this test in your browser console (F12):**

```javascript
// Copy and paste this into the console, then press Enter

async function testMetaMask() {
  console.log('🧪 Testing MetaMask...')
  
  // Check if MetaMask is installed
  if (typeof window.ethereum === 'undefined') {
    console.error('❌ MetaMask NOT installed')
    return
  }
  console.log('✅ MetaMask is installed')
  
  // Check if MetaMask is unlocked
  try {
    const accounts = await window.ethereum.request({
      method: 'eth_accounts'
    })
    
    if (accounts.length === 0) {
      console.warn('⚠️ MetaMask is locked or no accounts')
      console.log('Please unlock MetaMask and try again')
    } else {
      console.log('✅ MetaMask is unlocked')
      console.log('📋 Accounts:', accounts)
    }
  } catch (err) {
    console.error('❌ Error checking accounts:', err)
  }
  
  // Try requesting connection
  try {
    console.log('🔄 Requesting connection...')
    const accounts = await window.ethereum.request({
      method: 'eth_requestAccounts'
    })
    console.log('✅ Connection successful!')
    console.log('📋 Connected account:', accounts[0])
  } catch (err: any) {
    console.error('❌ Connection failed:', err.message)
  }
}

// Run the test
testMetaMask()
```

**What to look for:**
- ✅ `MetaMask is installed` → Good!
- ❌ `MetaMask NOT installed` → Install MetaMask
- ✅ `Connection successful!` → It's working!

---

## 📸 Take a Screenshot

If you're still having issues, I need to see:
1. **Your browser console** (F12 → Console tab)
   - Take a screenshot of any errors (red text)
2. **Your MetaMask extension**
   - Screenshot of the MetaMask popup
3. **The page**
   - Screenshot of the "Connect Wallet" button area

**Then send me:**
- The screenshots
- What browser you're using
- What happens when you click "Connect Wallet"

---

## 💡 Pro Tips

### Tip 1: Use Brave Browser (Best for Web3)
- Built-in crypto wallet support
- Less configuration needed
- Download: https://brave.com/

### Tip 2: Add Localhost to MetaMask
If MetaMask complains about the site:
1. Open MetaMask settings
2. Go to "Security & Privacy"
3. Make sure "Use Phishing Detection" is OFF (for localhost only)

### Tip 3: Use Hardhat Network for Testing
Want to test without real crypto?
1. In MetaMask, switch to "Localhost 8545"
2. Run a local blockchain (Hardhat, Ganache)
3. Test your app for free!

---

## 🆘 Still Not Working?

### Option 1: Ask for Help
Create a GitHub issue with:
- Screenshots of errors
- Your browser name and version
- What you've tried so far
- Console error messages

### Option 2: Use a Different Wallet
Try one of these:
- **Coinbase Wallet** - https://www.coinbase.com/wallet
- **Trust Wallet** - https://trustwallet.com/
- **Rainbow Wallet** - https://rainbow.me/

### Option 3: Use WalletConnect (Advanced)
Instead of MetaMask, use WalletConnect to connect mobile wallets:
- Scan QR code with mobile wallet
- Works with 100+ wallets

---

## ✅ Success Checklist

You'll know it's working when:
- [ ] You click "Connect Wallet"
- [ ] MetaMask popup appears
- [ ] You click "Connect" in MetaMask
- [ ] Your wallet address appears in the navbar (0x1234...5678)
- [ ] Green dot appears next to the address
- [ ] You can disconnect by clicking the address

---

**Good luck! 🚀**

If you're still having issues after following this guide, please share:
1. Screenshots of the error
2. Browser console output (F12 → Console)
3. What steps you've tried

I'm here to help! 💙
