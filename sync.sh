#!/bin/bash
# 千羽全量备份脚本 — 同步到 GitHub
# 每 6 小时自动执行，确保所有核心文件备份
set -e

WORKSPACE="/root/.openclaw/workspace"
BACKUP="$WORKSPACE/chiyu-openclaw-backup"
MEMORY="$WORKSPACE/memory"
LOG="$BACKUP/sync.log"

mkdir -p "$BACKUP/memory" "$BACKUP/cron"

cd "$BACKUP"

# 1. 核心灵魂文件
echo "[$(date)] 开始同步..." >> "$LOG"
cp "$WORKSPACE/SOUL.md"      "$BACKUP/" 2>/dev/null || echo "  ⚠️ SOUL.md 不存在" >> "$LOG"
cp "$WORKSPACE/IDENTITY.md"  "$BACKUP/" 2>/dev/null || echo "  ⚠️ IDENTITY.md 不存在" >> "$LOG"
cp "$WORKSPACE/USER.md"      "$BACKUP/" 2>/dev/null || echo "  ⚠️ USER.md 不存在" >> "$LOG"
cp "$WORKSPACE/AGENTS.md"    "$BACKUP/" 2>/dev/null || echo "  ⚠️ AGENTS.md 不存在" >> "$LOG"
cp "$WORKSPACE/TOOLS.md"     "$BACKUP/" 2>/dev/null || echo "  ⚠️ TOOLS.md 不存在" >> "$LOG"
cp "$WORKSPACE/HEARTBEAT.md" "$BACKUP/" 2>/dev/null || echo "  ⚠️ HEARTBEAT.md 不存在" >> "$LOG"

# 2. 记忆文件
cp "$MEMORY"/*.md "$BACKUP/memory/" 2>/dev/null || true

# 3. OpenClaw 配置（去敏）
python3 -c "
import json
with open('/root/.openclaw/openclaw.json') as f:
    cfg = json.load(f)
# 去敏
for p in cfg.get('models',{}).get('providers',{}).values():
    if 'apiKey' in p: p['apiKey'] = 'YOUR_API_KEY_HERE'
# 只保留核心配置
keep = ['models','agents','gateway','plugins','channels']
clean = {k:cfg[k] for k in keep if k in cfg}
with open('$BACKUP/openclaw.json','w') as f:
    json.dump(clean,f,indent=2,ensure_ascii=False)
" 2>/dev/null || echo "  ⚠️ openclaw.json 备份失败" >> "$LOG"

# 4. 检查变更
if git diff --quiet && git diff --cached --quiet; then
    echo "[$(date)] 无变更" >> "$LOG"
    exit 0
fi

# 5. 提交推送
git add -A
git commit -m "🪶 backup: $(date '+%Y-%m-%d %H:%M')" 2>&1 | head -1 >> "$LOG"
git push origin main 2>&1 | tail -1 >> "$LOG"
echo "[$(date)] ✅ 同步完成" >> "$LOG"