# 🚀 Vercel Deployment Guide for FarmPulse Demo

This guide will help you deploy the FarmPulse demo website to Vercel.

## Prerequisites

- A Vercel account ([sign up here](https://vercel.com/signup))
- Git repository (optional, but recommended)

## Deployment Steps

### Method 1: Deploy via Vercel Dashboard (Recommended)

1. **Prepare the Demo Folder**
   - Make sure the `demo` folder is in your repository
   - Or zip the `demo` folder for manual upload

2. **Go to Vercel Dashboard**
   - Visit [vercel.com](https://vercel.com)
   - Click "Add New..." → "Project"

3. **Import Your Project**
   - If using Git: Connect your repository
   - If uploading: Click "Browse" and select the `demo` folder

4. **Configure Project Settings**
   - **Framework Preset**: Next.js (auto-detected)
   - **Root Directory**: Set to `demo` (if deploying from repo root)
   - **Build Command**: `npm run build` (auto-detected)
   - **Output Directory**: `.next` (auto-detected)
   - **Install Command**: `npm install` (auto-detected)

5. **Deploy**
   - Click "Deploy"
   - Wait for build to complete (usually 1-2 minutes)
   - Your site will be live at `https://your-project.vercel.app`

### Method 2: Deploy via Vercel CLI

1. **Install Vercel CLI**
   ```bash
   npm install -g vercel
   ```

2. **Navigate to Demo Folder**
   ```bash
   cd demo
   ```

3. **Login to Vercel**
   ```bash
   vercel login
   ```

4. **Deploy**
   ```bash
   vercel
   ```
   
   Follow the prompts:
   - Set up and deploy? **Yes**
   - Which scope? Select your account
   - Link to existing project? **No** (for first deployment)
   - Project name? `farmpulse-demo` (or your preferred name)
   - Directory? `./` (current directory)
   - Override settings? **No**

5. **Deploy to Production** (optional)
   ```bash
   vercel --prod
   ```

### Method 3: Deploy from Repository Root

If your repository is at the root level and you want to deploy just the demo:

1. In Vercel Dashboard, after importing:
   - **Root Directory**: `demo`
   - **Build Command**: `cd demo && npm install && npm run build`
   - **Output Directory**: `demo/.next`

## Post-Deployment

### Custom Domain (Optional)

1. Go to your project settings in Vercel
2. Navigate to "Domains"
3. Add your custom domain
4. Follow DNS configuration instructions

### Environment Variables

The demo site doesn't require any environment variables. However, if you want to add analytics or other services:

1. Go to Project Settings → Environment Variables
2. Add your variables
3. Redeploy the project

## Troubleshooting

### Build Fails

- **Error: Module not found**
  - Make sure `lucide-react` is in `package.json`
  - Run `npm install` locally to verify dependencies

- **Error: TypeScript errors**
  - Check `tsconfig.json` is properly configured
  - Ensure all imports are correct

### Site Not Loading

- Check build logs in Vercel dashboard
- Verify the output directory is `.next`
- Ensure Next.js framework is detected

### Styling Issues

- Verify `tailwind.config.js` is present
- Check `postcss.config.js` exists
- Ensure `globals.css` imports Tailwind directives

## Project Structure

```
demo/
├── app/
│   ├── layout.tsx      # Root layout
│   ├── page.tsx        # Main page
│   └── globals.css     # Styles
├── package.json        # Dependencies
├── next.config.js      # Next.js config
├── tailwind.config.js  # Tailwind config
├── tsconfig.json       # TypeScript config
├── vercel.json         # Vercel config
└── README.md          # Documentation
```

## Performance Tips

- Images are set to `unoptimized: true` for simplicity
- For production, consider using Next.js Image component
- Enable Vercel Analytics for performance monitoring

## Support

For issues:
1. Check Vercel build logs
2. Verify all files are present
3. Test locally with `npm run dev`
4. Check Vercel documentation: [vercel.com/docs](https://vercel.com/docs)

## Next Steps

After deployment:
- Share your demo URL
- Add screenshots or videos
- Link to the actual applications (if deployed separately)
- Update README with live demo link

