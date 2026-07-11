#!/bin/bash

echo "🚀 Setting up CryptoStore - Next.js E-Commerce with Crypto Payments"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ and try again."
    exit 1
fi

echo "✅ Node.js version: $(node -v)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo ""

# Create .env.local if it doesn't exist
if [ ! -f .env.local ]; then
    echo "📝 Creating .env.local file..."
    cp .env.example .env.local
    echo "✅ .env.local created. Please update it with your configuration."
else
    echo "⚠️  .env.local already exists"
fi

echo ""

# Create necessary directories
echo "📁 Creating project directories..."
mkdir -p public/images
mkdir -p app/api/products/[id]
mkdir -p app/api/orders/[id]
mkdir -p app/admin/orders
mkdir -p app/admin/customers
mkdir -p components/ui
mkdir -p lib/utils
mkdir -p types

echo "✅ Directories created"
echo ""

# Initialize git if not already initialized
if [ ! -d .git ]; then
    echo "🔧 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit: CryptoStore setup"
    echo "✅ Git repository initialized"
else
    echo "⚠️  Git repository already exists"
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Update .env.local with your configuration"
echo "2. Run 'npm run dev' to start the development server"
echo "3. Open http://localhost:3000 in your browser"
echo ""
echo "For production deployment:"
echo "- Vercel: Push to GitHub and import to Vercel"
echo "- GitHub Pages: Enable GitHub Pages in repository settings"
echo "- Self-hosted: Run 'npm run build' and 'npm start'"
echo ""
echo "Happy coding! 🚀"
