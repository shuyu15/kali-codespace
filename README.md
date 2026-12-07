# 云 Kali - GitHub Codespaces 模板

只用 iPhone 就能用的云 Kali，不用装虚拟机。

## 手机上操作步骤

### 1. 在 GitHub 新建仓库
1. Safari 打开 github.com，登录你的账号
2. 点右上角 + 号 > New repository
3. 仓库名填 `kali-codespace`，选 Public，点 Create repository

### 2. 上传这 4 个文件
在仓库页面点 Add file > Upload files，把下面这几个文件传上去：
- `Dockerfile`
- `.devcontainer/devcontainer.json`
- `install-tools.sh`
- `README.md`

注意 `.devcontainer` 是个文件夹，里面放 `devcontainer.json`，结构要对：
```
kali-codespace/
  Dockerfile
  .devcontainer/
    devcontainer.json
  install-tools.sh
  README.md
```

### 3. 打开 Codespace
1. 在仓库页面点绿色的 Code 按钮
2. 切换到 Codespaces 标签页
3. 点 Create codespace on main
4. 等 2-3 分钟，浏览器里会打开 VS Code，底下就是 Kali 终端

### 4. 开始用
在终端里试试：
```bash
whoami
pwd
nmap -h
```

想装 Metasploit 这些重工具，在终端里跑：
```bash
bash install-tools.sh
```

### 5. 用完记得关
Codespace 不关会一直扣免费时长。
在仓库页面点 Code > Codespaces > 点你的 Codespace 右边的 ... > Stop codespace。

免费账号每个月有免费额度，用完要等下个月或付费，具体看 GitHub Billing 页面。

## 安全提醒
只用来测你自己的系统，或者 TryHackMe、HackTheBox 这种授权的靶场。
不要拿去扫别人的网站和服务器。
