#!/bin/bash
set -e

echo "🚀 Building Astro project..."
pnpm run build

echo "✅ Creating temporary commit for dist..."
git add -f dist
git commit -m "chore: deploy snapshot" --no-verify

echo "📂 Deploying dist/ to deploy branch..."
git push origin `git subtree split --prefix dist main`:"refs/heads/deploy" --force

echo "🧹 Cleaning up temporary commit from main..."
git reset --soft HEAD~1

echo "✅ Deployment complete!"