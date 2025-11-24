# FarmPulse Demo Website

A beautiful showcase website for the FarmPulse project, optimized for Vercel deployment.

## 🚀 Quick Start

### Local Development

1. Install dependencies:
```bash
npm install
```

2. Run the development server:
```bash
npm run dev
```

3. Open [http://localhost:3000](http://localhost:3000) in your browser.

## 📦 Deployment to Vercel

### Option 1: Deploy via Vercel Dashboard

1. Go to [vercel.com](https://vercel.com) and sign in
2. Click "New Project"
3. Import your Git repository or upload the `demo` folder
4. Set the **Root Directory** to `demo`
5. Vercel will automatically detect Next.js and configure the build
6. Click "Deploy"

### Option 2: Deploy via Vercel CLI

1. Install Vercel CLI:
```bash
npm i -g vercel
```

2. Navigate to the demo folder:
```bash
cd demo
```

3. Deploy:
```bash
vercel
```

4. Follow the prompts to complete deployment

### Option 3: Deploy from Root Directory

If deploying from the project root:

1. In Vercel dashboard, set **Root Directory** to `demo`
2. Set **Build Command** to `cd demo && npm install && npm run build`
3. Set **Output Directory** to `demo/.next`

## 🎨 Features

- **Modern Design**: Beautiful gradient backgrounds and smooth animations
- **Responsive**: Works perfectly on desktop, tablet, and mobile
- **Fast**: Optimized for performance with Next.js 14
- **SEO Friendly**: Proper metadata and semantic HTML

## 📁 Project Structure

```
demo/
├── app/
│   ├── layout.tsx      # Root layout with metadata
│   ├── page.tsx        # Main landing page
│   └── globals.css     # Global styles
├── package.json        # Dependencies
├── next.config.js      # Next.js configuration
├── tailwind.config.js  # Tailwind CSS configuration
├── tsconfig.json       # TypeScript configuration
└── vercel.json         # Vercel deployment config
```

## 🔧 Configuration

The demo website is pre-configured for Vercel deployment. No environment variables are required for the demo site.

## 📝 Customization

You can customize the content by editing:
- `app/page.tsx` - Main page content
- `app/layout.tsx` - Metadata and layout
- `tailwind.config.js` - Styling and colors

## 🌐 Live Demo

After deployment, your site will be available at:
- Production: `https://your-project.vercel.app`
- Preview: `https://your-project-git-branch.vercel.app`

## 📄 License

MIT

