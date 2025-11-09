# Quick Deployment Script for Vercel
# Run this after installing Vercel CLI: npm install -g vercel

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "MobiTrak Frontend - Vercel Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if vercel is installed
$vercelInstalled = Get-Command vercel -ErrorAction SilentlyContinue
if (-not $vercelInstalled) {
    Write-Host "❌ Vercel CLI not found!" -ForegroundColor Red
    Write-Host "Installing Vercel CLI..." -ForegroundColor Yellow
    npm install -g vercel
    Write-Host "✅ Vercel CLI installed!" -ForegroundColor Green
}

Write-Host "📦 Building project..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Build successful!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 Deploying to Vercel..." -ForegroundColor Yellow
    Write-Host ""
    
    $deployType = Read-Host "Deploy to production? (y/n)"
    
    if ($deployType -eq "y") {
        Write-Host "Deploying to production..." -ForegroundColor Cyan
        vercel --prod
    } else {
        Write-Host "Deploying preview..." -ForegroundColor Cyan
        vercel
    }
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "✅ Deployment Complete!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📝 Don't forget to:" -ForegroundColor Yellow
    Write-Host "   1. Set VITE_API_URL in Vercel dashboard" -ForegroundColor White
    Write-Host "   2. Update CORS settings in your backend" -ForegroundColor White
    Write-Host "   3. Add Vercel URL to Google OAuth settings" -ForegroundColor White
} else {
    Write-Host "❌ Build failed! Please fix errors before deploying." -ForegroundColor Red
    exit 1
}
