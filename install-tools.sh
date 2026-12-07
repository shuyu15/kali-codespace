#!/bin/bash
# 安装 Kali 常用 Top10，在 Codespace 终端里跑: bash install-tools.sh
# Top10: nmap, metasploit-framework, burpsuite, hydra, john, sqlmap, aircrack-ng, wireshark, responder, maltego
# Metasploit 和 Burp Suite 很大，第一次安装要 10-20 分钟，请耐心等
set -e

echo "正在更新..."
apt-get update

echo "安装 Kali Top10..."
apt-get install -y kali-tools-top10 || echo "kali-tools-top10 安装失败，改装单个工具..."

echo "补装 Metasploit / Burp Suite / John / Hashcat..."
apt-get install -y metasploit-framework || echo "Metasploit 安装失败，可以稍后重试: apt install -y metasploit-framework"
apt-get install -y burpsuite || true
apt-get install -y john hashcat || true

echo "完成！试试: nmap -h, msfconsole --version, wireshark --version"
