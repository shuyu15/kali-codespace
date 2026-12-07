# Kali Linux for GitHub Codespaces - 手机浏览器就能用的云 Kali
FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

# 更新并安装常用工具，先装轻量的，重的用 install-tools.sh 按需装
RUN apt-get update && apt-get install -y \
    curl wget git vim nano \
    python3 python3-pip \
    nmap net-tools iputils-ping dnsutils whois \
    netcat-traditional \
    hydra sqlmap nikto gobuster \
    zip unzip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 工作目录
WORKDIR /workspaces

# 显示欢迎信息
RUN echo 'echo "欢迎来到你的云 Kali！试试: nmap -h, whoami, pwd"' >> /root/.bashrc

CMD ["bash"]
