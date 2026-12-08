# Freqtrade 量化交易机器人（模拟盘 / 学习用）

> ⚠️ **先看这段：这是模拟盘，不是赚钱保证。**
> - 默认 `dry_run: true`，钱包是虚拟的 1000 USDT，**不会产生任何真实交易、不会花真钱**。
> - 配置里交易所 `key` / `secret` 是空的，**不要填任何真实 API 密钥**，回测和模拟盘只需要公开行情数据。
> - 示例策略只是均线 + RSI 入门教学，回测好看 ≠ 未来能赚钱。绝不要把 `dry_run` 改成 `false` 去跑实盘。
> - 中国大陆对加密货币交易有限制，本项目仅供学习技术，请自行注意合规风险。

## 这是什么

[Freqtrade](https://github.com/freqtrade/freqtrade) 是免费开源的 Python 量化交易框架，
支持回测、模拟盘和实盘。本仓库只配了**回测 + 模拟盘（dry-run）**，交易所先用
Binance（仅读公开行情），策略是入门示例 `SimpleMaRsiStrategy`。

## 文件清单

| 文件 | 作用 |
| --- | --- |
| `../install-freqtrade.sh` | 一键安装脚本：装系统依赖 → 克隆 Freqtrade 官方仓库（stable 分支）→ 运行官方 `./setup.sh -i` |
| `config.json` | 机器人配置：Binance、BTC/ETH/SOL 对 USDT、5 分钟 K 线、dry-run 1000 虚拟 USDT |
| `user_data/strategies/SimpleMaRsiStrategy.py` | 示例策略：10 周期均线上穿 30 周期均线且 RSI < 70 买入；均线死叉或 RSI > 78 卖出；止损 -10% |
| `../.gitignore` | 忽略安装目录和下载的行情数据，不会把它们传到仓库 |

安装后还会在仓库里多一个 `freqtrade-src/` 目录（Freqtrade 官方代码），
它也被 `.gitignore` 忽略了，**不会**被推送到 GitHub。

## 手机上操作（iPhone，GitHub Codespace 网页终端）

### 第 1 步：打开 Codespace

1. iPhone 打开 Safari / GitHub App，进仓库 `shuyu15/kali-codespace`
2. 点绿色 **Code** 按钮 → 切换到 **Codespaces** 标签
3. 如果已有 Codespace（比如之前那个 `improved broccoli`），点它打开；
   如果没有，点 **Create codespace on main**，等 2–3 分钟打开 VS Code 网页版
4. 点底部 **终端（Terminal）**，确认你在仓库目录里：
   ```bash
   pwd
   ls
   ```
   应该能看到 `Dockerfile`、`install-tools.sh`、`install-freqtrade.sh`、`freqtrade/`。

### 第 2 步：一键安装（10–20 分钟，别关页面）

```bash
bash install-freqtrade.sh
```

装完看到版本号就说明成功了，比如：
```bash
freqtrade-src/.venv/bin/freqtrade --version
```

### 第 3 步：下载行情数据（公开数据，不用密钥）

```bash
cd freqtrade-src
./.venv/bin/freqtrade download-data \
  --config ../freqtrade/config.json \
  --exchange binance \
  --pairs BTC/USDT ETH/USDT SOL/USDT \
  --timeframes 5m \
  --days 30 \
  --userdir ../freqtrade/user_data
```

### 第 4 步：跑回测（看策略过去 30 天表现如何）

```bash
./.venv/bin/freqtrade backtesting \
  --config ../freqtrade/config.json \
  --strategy SimpleMaRsiStrategy \
  --timerange 20261109- \
  --userdir ../freqtrade/user_data
```

重点看这几行：`Total Profit %`（总收益）、`Win Rate`（胜率）、
`Max Drawdown`（最大回撤）、`Total Trades`（交易次数）。
回撤大、胜率低、交易次数很少，都说明这个示例策略不适合直接用——
它本来就是教学用的，**不要因为回测数字好就以为能赚钱**。

### 第 5 步：开模拟盘（dry-run，虚拟资金跑起来）

```bash
./.venv/bin/freqtrade trade \
  --config ../freqtrade/config.json \
  --strategy SimpleMaRsiStrategy \
  --userdir ../freqtrade/user_data
```

跑起来后它会按 5 分钟 K 线自动判断买卖，**全是模拟单，不花真钱**。
想停就按 `Ctrl + C`（手机键盘上是 `control + c`）。

### 第 6 步：用完记得关 Codespace

模拟盘只在 Codespace 开着的时候跑，关掉页面、Codespace 休眠或停止，
机器人就停了，这是正常的。关 Codespace 省免费时长：
仓库页面 → Code → Codespaces → 你的 Codespace 右边 `...` → Stop codespace。

## 更新 Freqtrade

```bash
cd freqtrade-src
git checkout stable
git pull --ff-only origin stable
./setup.sh -u
```

## 常见问题

- **Python 版本太低**：安装脚本会直接报错。Freqtrade 官方要求 Python ≥ 3.12，
  Kali rolling 一般自带较新的 Python 3，升级系统后重跑即可。
- **`./setup.sh -i` 很慢**：正常，TA-Lib 等依赖编译要时间，等它跑完，别中途关终端。
- **回测说没有数据**：先跑第 3 步下载数据，`--timerange` 要和下载的天数对上。
- **提示找不到策略**：确认命令里加了 `--userdir ../freqtrade/user_data`，
  并且是在 `freqtrade-src/` 目录里运行的。
- **想换交易所 / 交易对**：只改 `freqtrade/config.json` 里的 `exchange.name`
  和 `pair_whitelist`，改完重新下载数据再回测。改配置前先备份。

## 绝对不要做的事

1. 不要把 `dry_run` 改成 `false`。
2. 不要在 `config.json` 里填交易所的 key / secret，不要把密钥发给任何人、
   不要提交到 GitHub（本仓库的配置里它们本来就是空的）。
3. 不要用模拟盘的收益去借钱、加杠杆做实盘。
4. 不要在网上下载来路不明的“稳赚策略”直接跑。
