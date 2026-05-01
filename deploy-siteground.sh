#!/bin/bash
SG_HOST="ssh.briann50.sg-host.com"
SG_PORT="18765"
SG_USER="u1954-3paantqe2j9n"
SG_KEY="/Users/t24/.ssh/wire_siteground_deploy"
SG_PATH="~/www/slide.briann50.sg-host.com/public_html"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Deploying Slide to SiteGround..."

# Create remote dir if needed
ssh -i "$SG_KEY" -p "$SG_PORT" -o StrictHostKeyChecking=no "$SG_USER@$SG_HOST" "mkdir -p $SG_PATH"

scp -i "$SG_KEY" \
    -o StrictHostKeyChecking=no \
    -o ConnectTimeout=15 \
    -P "$SG_PORT" \
    "$(dirname "$0")/index.html" \
    "$SG_USER@$SG_HOST:$SG_PATH/"

if [ $? -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✅ Slide deployed successfully"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ❌ Deploy failed"
    exit 1
fi
