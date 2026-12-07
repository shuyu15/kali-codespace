#!/bin/bash
# 按需安装更重的工具，在 Codespace 终端里跑: bash install-tools.sh
# Metasploit 很大，第一次安装要 10-20 分钟，只在需要时装
set -e

echo "正在更新..."
apt-get update

echo "安装 Metasploit Framework..."
apt-get install -y metasploit-framework || echo "Metasploit 安装失败，可以稍后重试: apt install -y metasploit-framework"

echo "安装常用渗透工具..."
apt-get install -y burpsuite || true
apt-get install -y john hashcat || true

echo "完成！试试: msfconsole --version"
