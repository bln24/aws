#!/bin/bash
set -e
echo "🚀 Deploying Slide to Netlify..."
cd ~/Desktop/T24/slide
netlify deploy --prod --dir=. --site=slide-bln24
echo "✅ Deployed to slide.bln24.com"
