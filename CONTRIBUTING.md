# 🤝 Contributing to CryptoStore

Thank you for considering contributing to CryptoStore! 🎉

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [How to Contribute](#how-to-contribute)
- [Pull Request Process](#pull-request-process)
- [Development Guidelines](#development-guidelines)
- [Reporting Bugs](#reporting-bugs)
- [Feature Requests](#feature-requests)

---

## 📜 Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). Please read it to understand what behavior is expected.

---

## 🚀 Getting Started

### Prerequisites

- Node.js 18+
- npm or yarn
- Git
- MongoDB (optional for development)

### Setup

1. **Fork the repository**
   
   Click the "Fork" button on the top right of the repository page.

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/crypto-store.git
   cd crypto-store
   ```

3. **Add upstream remote**
   ```bash
   git remote add upstream https://github.com/original-owner/crypto-store.git
   ```

4. **Install dependencies**
   ```bash
   npm install
   ```

5. **Set up environment variables**
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your configuration
   ```

6. **Run the development server**
   ```bash
   npm run dev
   ```

---

## 💡 How to Contribute

### Report Bugs

**Before submitting a bug report:**
- Check the [existing issues](https://github.com/yourusername/crypto-store/issues)
- Make sure you're using the latest version

**What to include:**
- Clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Environment details (OS, browser, Node version)

### Suggest Features

We love feature requests! Please:
- Check if the feature already exists
- Explain why it would be useful
- Provide mockups or examples if possible

### Submit Pull Requests

1. **Create a branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**
   - Write clean, readable code
   - Follow the existing code style
   - Add comments where necessary
   - Update documentation if needed

3. **Test your changes**
   ```bash
   npm run lint
   npm run build
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add your feature description"
   ```

   **Commit Message Format:**
   - `feat:` New feature
   - `fix:` Bug fix
   - `docs:` Documentation changes
   - `style:` Formatting changes
   - `refactor:` Code refactoring
   - `test:` Adding tests
   - `chore:` Maintenance tasks

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**
   - Go to your fork on GitHub
   - Click "New Pull Request"
   - Fill out the PR template
   - Link any related issues

---

## 🎨 Development Guidelines

### Code Style

- **TypeScript**: Use TypeScript for all new code
- **Formatting**: Use Prettier (configured in repo)
- **Linting**: Follow ESLint rules
- **Components**: Use functional components with hooks
- **Naming**: Use descriptive names (camelCase for variables, PascalCase for components)

### File Structure

```
component/
├── ComponentName.tsx       # Main component
├── ComponentName.test.tsx  # Tests
├── ComponentName.module.css # Styles (if not using Tailwind)
└── index.ts                # Exports
```

### Best Practices

1. **State Management**
   - Use React hooks for local state
   - Use SWR for server state
   - Avoid prop drilling (use context when needed)

2. **Performance**
   - Use `next/image` for images
   - Implement lazy loading
   - Memoize expensive computations
   - Use `React.memo` for pure components

3. **Accessibility**
   - Use semantic HTML
   - Add ARIA labels where needed
   - Ensure keyboard navigation works
   - Test with screen readers

4. **Security**
   - Sanitize user input
   - Use environment variables for secrets
   - Validate API requests
   - Implement rate limiting

---

## 🧪 Testing

### Running Tests

```bash
# Run all tests
npm test

# Run tests in watch mode
npm test -- --watch

# Run tests with coverage
npm test -- --coverage
```

### Writing Tests

We use Jest and React Testing Library.

**Example:**
```typescript
import { render, screen } from '@testing-library/react'
import ProductCard from './ProductCard'

describe('ProductCard', () => {
  it('displays product name', () => {
    render(<ProductCard product={mockProduct} />)
    expect(screen.getByText('Wireless Headphones')).toBeInTheDocument()
  })
})
```

---

## 📚 Documentation

### JSDoc Comments

```typescript
/**
 * Calculates crypto price based on USD amount
 * @param {number} usdAmount - The USD amount
 * @param {number} cryptoPrice - Current crypto price
 * @returns {number} The crypto equivalent
 */
export function calculateCryptoAmount(usdAmount: number, cryptoPrice: number): number {
  return usdAmount / cryptoPrice
}
```

### README Updates

When adding new features, update:
- README.md (feature list)
- INSTALLATION.md (setup steps)
- API documentation (if adding endpoints)

---

## 🐛 Reporting Bugs

**Use the [bug report template](https://github.com/yourusername/crypto-store/issues/new?template=bug_report.md)**

Include:
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots
- Environment info

---

## 💡 Feature Requests

**Use the [feature request template](https://github.com/yourusername/crypto-store/issues/new?template=feature_request.md)**

Include:
- Clear description
- Use cases
- Mockups (if applicable)
- Implementation ideas

---

## ❓ Questions?

Feel free to:
- Open a [discussion](https://github.com/yourusername/crypto-store/discussions)
- Join our [Discord server](https://discord.gg/your-invite)
- Email us at support@cryptostore.com

---

## 🎉 Recognition

Contributors will be:
- Added to the README.md contributors section
- Mentioned in release notes
- Invited to join the core team (for significant contributions)

---

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

**Thank you for contributing to CryptoStore! 🚀**
