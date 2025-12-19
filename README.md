# Web3 Monorepo

A comprehensive monorepo for Web3 development containing smart contracts, frontend applications, backend services, and shared utilities.

## Repository Structure

```
monorepo/
├── contracts/          # Smart contracts (Foundry/Solidity)
├── frontend/          # Frontend applications
├── backend/           # Backend services
├── packages/          # Shared packages and utilities
└── docs/             # Documentation
```

## Prerequisites

Before you begin, ensure you have the following installed:

- [Node.js](https://nodejs.org/) (v18 or higher)
- [pnpm](https://pnpm.io/) / [yarn](https://yarnpkg.com/) / [npm](https://www.npmjs.com/)
- [Foundry](https://book.getfoundry.sh/getting-started/installation) (for smart contracts)
- [Git](https://git-scm.com/)

## Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd monorepo
```

### 2. Install Dependencies

```bash
# Using pnpm (recommended for monorepos)
pnpm install

# Or using yarn
yarn install

# Or using npm
npm install
```

### 3. Build All Packages

```bash
# Build all projects
pnpm run build

# Or for specific workspace
pnpm --filter <package-name> build
```

## Project Structure

### Smart Contracts (`contracts/`)

Solidity smart contracts built with Foundry framework.

```bash
cd contracts
forge build          # Compile contracts
forge test          # Run tests
forge coverage      # Generate coverage report
```

See [contracts/README.md](./contracts/README.md) for more details.

### Frontend Applications

Frontend applications built with modern frameworks (React, Next.js, Vue, etc.)

```bash
cd frontend/<app-name>
npm run dev         # Start development server
npm run build       # Build for production
npm run test        # Run tests
```

### Backend Services

Backend services and APIs

```bash
cd backend/<service-name>
npm run dev         # Start development server
npm run build       # Build for production
npm run test        # Run tests
```

### Shared Packages

Reusable packages shared across the monorepo

```bash
cd packages/<package-name>
npm run build       # Build package
npm run test        # Run tests
```

## Development Workflow

### Working with Workspaces

This monorepo uses workspaces to manage multiple packages. Each sub-project can be developed independently while sharing dependencies.

```bash
# Install a dependency in a specific workspace
pnpm --filter <package-name> add <dependency>

# Run a script in a specific workspace
pnpm --filter <package-name> run <script>

# Run a script in all workspaces
pnpm -r run <script>
```

### Testing

```bash
# Run all tests
pnpm test

# Run tests for specific package
pnpm --filter <package-name> test

# Run tests with coverage
pnpm test:coverage
```

### Linting & Formatting

```bash
# Lint all packages
pnpm lint

# Format all packages
pnpm format

# Lint and fix
pnpm lint:fix
```

## Smart Contract Development

### Deploy Contracts

```bash
cd contracts
forge script script/Deploy.s.sol:DeployScript --rpc-url <RPC_URL> --broadcast
```

### Verify Contracts

```bash
forge verify-contract <CONTRACT_ADDRESS> <CONTRACT_NAME> --chain <CHAIN_ID>
```

### Interact with Contracts

```bash
cast call <CONTRACT_ADDRESS> "functionName()" --rpc-url <RPC_URL>
```

## Environment Variables

Each sub-project may require specific environment variables. Copy the `.env.example` file to `.env` in the respective directory and fill in the required values.

```bash
# Example for contracts
cp contracts/.env.example contracts/.env

# Example for frontend
cp frontend/app/.env.example frontend/app/.env
```

### Common Environment Variables

```bash
# RPC URLs
MAINNET_RPC_URL=
SEPOLIA_RPC_URL=
POLYGON_RPC_URL=

# Private Keys (NEVER commit these!)
PRIVATE_KEY=

# API Keys
ETHERSCAN_API_KEY=
POLYGONSCAN_API_KEY=
ALCHEMY_API_KEY=
INFURA_API_KEY=
```

## Contributing

1. Create a new branch for your feature
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. Make your changes and commit
   ```bash
   git add .
   git commit -m "Description of your changes"
   ```

3. Push to your branch
   ```bash
   git push origin feature/your-feature-name
   ```

4. Create a Pull Request

### Commit Convention

This project follows [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting, etc.)
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks

## Scripts

Common scripts available at the root level:

```json
{
  "build": "Build all packages",
  "test": "Run all tests",
  "lint": "Lint all packages",
  "format": "Format all packages",
  "clean": "Clean all build artifacts",
  "dev": "Start development servers"
}
```

## Troubleshooting

### Dependency Issues

```bash
# Clear all node_modules and reinstall
pnpm clean
pnpm install

# Clear Foundry cache
cd contracts
forge clean
```

### Build Issues

```bash
# Rebuild everything from scratch
pnpm clean
pnpm build
```

## Resources

- [Foundry Book](https://book.getfoundry.sh/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [pnpm Documentation](https://pnpm.io/)
- [Ethereum Developer Resources](https://ethereum.org/en/developers/)

## License

[MIT](./LICENSE)

## Contact

For questions and support, please open an issue in the repository.
