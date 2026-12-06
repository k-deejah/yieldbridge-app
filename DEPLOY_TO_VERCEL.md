# Deploy YieldBridge Dashboard to Vercel

## Quick Start

### Step 1: Test Local Build

```powershell
# Navigate to dashboard
cd c:\Users\User\drips\yieldbridge-app\apps\dashboard

# Install dependencies
npm install

# Build for production
npm run build

# Preview (optional)
npm run preview
```

### Step 2: Configure Environment Variables

Create `.env.production` in `apps/dashboard/`:

```env
VITE_STELLAR_NETWORK=testnet
VITE_RPC_URL=https://soroban-testnet.stellar.org
VITE_NETWORK_PASSPHRASE=Test SDF Network ; September 2015
VITE_STREAM_FACTORY_ID=CDXFFV6Y5ZLIWECDCFDJAR3NVZCI6DK6IBQG2CCGBTC6Q5ER6ZKSW47V
VITE_VAULT_TEMPLATE_HASH=c6734622b3ba1b0f1a199fbf6e5b567fc4738fa3dcdc71a51c8cc37cfa144221
```

### Step 3: Deploy to Vercel

**Option A: Vercel Dashboard (Easiest)**

1. Go to https://vercel.com/new
2. Import `YieldBridge-Labs/yieldbridge-app`
3. Configure:
   - **Framework Preset**: Vite
   - **Root Directory**: `apps/dashboard`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`

4. Add Environment Variables (same as .env.production above):
   - Click "Environment Variables"
   - Add each `VITE_*` variable
   - Apply to: Production, Preview

5. Click "Deploy"

**Option B: Vercel CLI**

```powershell
# Install Vercel CLI globally
npm install -g vercel

# Navigate to dashboard
cd c:\Users\User\drips\yieldbridge-app\apps\dashboard

# Login to Vercel
vercel login

# Deploy
vercel --prod

# When prompted:
# - Set up and deploy? Yes
# - Which scope? Your account
# - Link to existing project? No
# - Project name? yieldbridge-dashboard
# - In which directory is your code? ./
# - Override settings? Yes
# - Build Command? npm run build
# - Output Directory? dist
# - Development Command? npm run dev
```

### Step 4: Add Environment Variables via CLI

```powershell
vercel env add VITE_STELLAR_NETWORK
# Enter: testnet

vercel env add VITE_RPC_URL  
# Enter: https://soroban-testnet.stellar.org

vercel env add VITE_STREAM_FACTORY_ID
# Enter: CDXFFV6Y5ZLIWECDCFDJAR3NVZCI6DK6IBQG2CCGBTC6Q5ER6ZKSW47V

vercel env add VITE_VAULT_TEMPLATE_HASH
# Enter: c6734622b3ba1b0f1a199fbf6e5b567fc4738fa3dcdc71a51c8cc37cfa144221

vercel env add VITE_NETWORK_PASSPHRASE
# Enter: Test SDF Network ; September 2015
```

### Step 5: Redeploy with Environment Variables

```powershell
vercel --prod
```

## Troubleshooting

**Build fails with "command not found":**
```powershell
# Make sure you're in the dashboard directory
cd c:\Users\User\drips\yieldbridge-app\apps\dashboard
npm install
```

**Environment variables not working:**
- Vite requires variables to start with `VITE_`
- Must redeploy after adding variables
- Check in browser console: `import.meta.env.VITE_STELLAR_NETWORK`

**Monorepo root directory issue:**
- Set Root Directory to `apps/dashboard` in Vercel
- Or deploy from subdirectory using CLI

## Verify Deployment

After deployment, test:
1. Visit your Vercel URL
2. Open browser console (F12)
3. Check no errors
4. Try connecting Freighter wallet
5. Test contract query

## Your Deployment URL

Once deployed, your URL will be:
```
https://yieldbridge-dashboard.vercel.app
```

Or custom domain:
```
https://app.yieldbridge.io
```

Add this URL to:
- README.md
- SUBMISSION.md
- docs/01-introduction.md
