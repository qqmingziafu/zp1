#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  上商易 SaaS — 一键启动脚本
#  使用 macOS 内置 Python 3 启动本地服务，无需安装任何环境
# ─────────────────────────────────────────────────────────────

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=18899

# 如果该端口已有旧进程则先关掉
OLD_PID=$(lsof -ti tcp:$PORT 2>/dev/null)
if [ -n "$OLD_PID" ]; then
  kill -9 $OLD_PID 2>/dev/null
  sleep 0.3
fi

# 检查 dist 目录
if [ ! -f "$DIR/dist/index.html" ]; then
  osascript -e 'display alert "启动失败" message "找不到 dist/index.html，请确保文件夹完整。"'
  exit 1
fi

# 检查 Python 3
if ! command -v python3 &>/dev/null; then
  osascript -e 'display alert "缺少 Python 3" message "请先安装 Python 3（macOS Monterey 及以上已内置）。"'
  exit 1
fi

# 在后台启动 HTTP 服务（nohup 保证关闭本窗口后服务仍存活）
nohup python3 -m http.server $PORT \
  --bind 127.0.0.1 \
  --directory "$DIR/dist" \
  > /tmp/shangshangyi_server.log 2>&1 &

SERVER_PID=$!
echo "服务 PID：$SERVER_PID，端口：$PORT"

# 等待服务就绪
sleep 0.8

# 打开浏览器
open "http://127.0.0.1:$PORT"

echo ""
echo "✅ 上商易 SaaS 已启动：http://127.0.0.1:$PORT"
echo "   关闭浏览器标签页即可停止使用。"
echo "   如需彻底停止后台服务，运行：kill $SERVER_PID"
echo ""
echo "（此终端窗口可以关闭，服务会继续在后台运行）"
