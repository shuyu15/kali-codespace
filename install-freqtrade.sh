#!/usr/bin/env bash
# 在 Kali Codespace 里安装 Freqtrade（官方脚本安装方式）
# 只装开源框架本身，不做实盘交易，不需要交易所 API 密钥。
# 用法（在 Codespace 终端里，仓库根目录）：
#   bash install-freqtrade.sh
# 安装完成后按 freqtrade/README.md 跑回测和模拟盘。
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$REPO_ROOT/freqtrade-src"

echo "== 1/4 检查 Python 版本（Freqtrade 官方要求 Python >= 3.12）=="
python3 --version
PY_MAJOR="$(python3 -c 'import sys; print(sys.version_info.major)')"
PY_MINOR="$(python3 -c 'import sys; print(sys.version_info.minor)')"
if [ "$PY_MAJOR" -lt 3 ] || { [ "$PY_MAJOR" -eq 3 ] && [ "$PY_MINOR" -lt 12 ]; }; then
  echo "错误：Python 版本太低，需要 Python 3.12 或更高。请先升级 Python 再重跑。"
  exit 1
fi

echo "== 2/4 安装系统依赖（git / curl / python3-venv / python3-dev）=="
if command -v apt-get >/dev/null 2>&1; then
  apt-get update
  apt-get install -y git curl python3-pip python3-venv python3-dev
else
  echo "没有找到 apt-get，请手动装好 git、curl、python3-venv、python3-dev 再重跑。"
  exit 1
fi

echo "== 3/4 下载 Freqtrade 官方仓库（stable 分支）=="
if [ -d "$SRC_DIR/.git" ]; then
  echo "freqtrade-src 已存在，直接更新到 stable 最新版。"
  git -C "$SRC_DIR" fetch origin
  git -C "$SRC_DIR" checkout stable
  git -C "$SRC_DIR" pull --ff-only origin stable
else
  git clone https://github.com/freqtrade/freqtrade.git "$SRC_DIR"
  git -C "$SRC_DIR" checkout stable
fi

echo "== 4/4 运行官方安装脚本 ./setup.sh -i（会建 .venv 虚拟环境，装依赖含 TA-Lib，可能要 10-20 分钟）=="
cd "$SRC_DIR"
./setup.sh -i

echo ""
echo "安装完成！验证："
./.venv/bin/freqtrade --version
echo ""
echo "下一步见 freqtrade/README.md：先下载行情数据，再跑回测，最后开 dry-run 模拟盘。"
echo "提醒：默认就是模拟盘（dry_run: true），不要填交易所 key/secret，不要把 dry_run 改成 false。"
