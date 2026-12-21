# SSH 服务器免密登录配置指南

本文档适用于：从本地机器（如 `~mac`）免密登录局域网/内网中的多台 Linux 服务器，不再每次输入密码。

核心原理：把本地 SSH 公钥追加到目标服务器的 `~/.ssh/authorized_keys` 中，之后用私钥直接认证，无需密码。

## Orin `192.168.77.100`

本机已配置并验证，直接登录即可。SSH 使用默认端口 `22`。

```bash
ssh nvidia@192.168.77.100
```

换一台电脑时，在那台电脑的终端操作。已有 `~/.ssh/id_ed25519` 和 `~/.ssh/id_ed25519.pub` 可直接复用。如果还没有 SSH 密钥，运行 `ssh-keygen -t ed25519` 生成一对，按提示选用默认路径。私钥设有口令时，可以用 `ssh-add ~/.ssh/id_ed25519` 将它加载到本机的 SSH agent。

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub nvidia@192.168.77.100
```

首次连接如果提示确认主机指纹，和设备端 `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` 的输出核对后再接受。出现密码提示时，手动输入一次 Orin 上 `nvidia` 用户的密码。`ssh-copy-id` 会把 `.pub` 公钥追加到该用户的 `~/.ssh/authorized_keys`，私钥保存在本机。

```bash
ssh -o BatchMode=yes -o PreferredAuthentications=publickey nvidia@192.168.77.100 'id -un; hostname'
```

验证应直接返回 `nvidia` 和 `nvidia-desktop`。`BatchMode=yes` 禁用交互提示，`PreferredAuthentications=publickey` 指定公钥认证。

---

## 本机实际涉及的服务器

| 服务器 | 用户 | IP | 密码 |
| --- | --- | --- | --- |
| lenovo | `lenovo` | `172.20.149.215` | （已配置免密，密码见个人密码本，勿写入文档） |
| mac | `mac` | `172.20.149.210` | （已配置免密，密码见个人密码本，勿写入文档） |

---

## 前置条件

1. 本机已安装 `ssh`、`ssh-copy-id`（一般随 `openssh-client` 自带）：

   ```bash
   which ssh-copy-id ssh
   ```

2. 目标服务器已开启 SSH，且能用密码登录以安装公钥。

---

## 快速流程

### 第 1 步：确认本地有 SSH 密钥对

```bash
ls -la ~/.ssh/
```

如果没有 `id_ed25519` / `id_rsa`，生成一个（推荐 ed25519）：

```bash
ssh-keygen -t ed25519 -C "mac-personal"
```

按提示设置密钥路径及私钥口令。有口令的私钥可用 `ssh-add ~/.ssh/id_ed25519` 加载到 SSH agent，后续连接可直接用已解锁的密钥认证。

检查私钥是否能用空口令解锁：

```bash
ssh-keygen -y -P "" -f ~/.ssh/id_ed25519 >/dev/null 2>&1 && echo "no-passphrase" || echo "has-passphrase"
```

### 第 2 步：把公钥推送到目标服务器

每台服务器执行一次，按提示在终端输入该服务器的账号密码。

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub -o ConnectTimeout=10 lenovo@172.20.149.215
ssh-copy-id -i ~/.ssh/id_ed25519.pub -o ConnectTimeout=10 mac@172.20.149.210
```

说明：

- `-i ~/.ssh/id_ed25519.pub`：指定要推送的公钥（多密钥时必加，默认 `~/.ssh/id_*.pub` 全部推送）。
- 推送成功后会提示 `Number of key(s) added: 1`。

### 第 3 步：验证免密登录

```bash
ssh -o BatchMode=yes lenovo@172.20.149.215 'echo ok-215'
ssh -o BatchMode=yes mac@172.20.149.210 'echo ok-210'
```

`BatchMode=yes` 会禁用一切交互（包括输密码），能直接返回 `ok-xxx` 即说明免密成功；如果提示 `Permission denied (publickey)` 说明公钥没推成功。

### 第 4 步（可选）：在 `~/.ssh/config` 中起别名

编辑 `~/.ssh/config`，每台服务器加一段：

```text
Host lenovo
  HostName 172.20.149.215
  User lenovo

Host macserver
  HostName 172.20.149.210
  User mac
```

之后直接：

```bash
ssh lenovo
ssh macserver
scp 文件.txt lenovo:~/
rsync -av ./dir macserver:~/backup/
```

> 注意：本机 config 里如果已存在同 IP 的 Host 段（例如 `172.20.149.210`），直接复用或改名均可，不要重复定义同一个 Host 别名。

---

## 常见选项速查

```bash
ssh-copy-id [选项] 用户@IP
```

| 选项 | 作用 |
| --- | --- |
| `-i 公钥路径` | 指定要推送的公钥文件 |
| `-o StrictHostKeyChecking=accept-new` | 首次连接自动接受主机密钥 |
| `-o ConnectTimeout=10` | 连接超时 10 秒，网络不通时快速失败 |
| `-p 2222` | 目标 SSH 端口不是 22 时使用（`ssh-copy-id -p 端口`） |

---

## 排错

1. **`Permission denied (publickey)`**：确认登录用户和所用私钥，检查对应公钥是否在远端 `authorized_keys` 中。确认远端 `~/.ssh` 权限为 `700`、`authorized_keys` 为 `600`。
2. **`Could not resolve hostname` / 连接超时**：IP 不通或不在同一网段，先 `ping IP`。
3. **主机密钥冲突（REMOTE HOST IDENTIFICATION HAS CHANGED）**：先从设备控制台核对新主机指纹。确认确为预期的密钥更换后，删除该地址的旧记录，例如：
   ```bash
   ssh-keygen -R 172.20.149.215
   ```
   然后重新 `ssh-copy-id`。
4. **目标机禁止密码登录**：`ssh-copy-id` 推不上去，需先通过 VNC/串口或控制台临时打开 `PasswordAuthentication yes`，推完公钥后再改回。
5. **想撤销某台机器的免密**：删除目标机 `~/.ssh/authorized_keys` 中对应那行公钥即可。
6. **本机私钥设了口令想改免口令**（可选）：
   ```bash
   ssh-keygen -p -f ~/.ssh/id_ed25519   # 先输入旧口令，再两次留空
   ```

---

## 安全建议

- 密码只存在个人密码本中，不写入文档、脚本、`~/.ssh/config`。
- 长期运行的服务器建议逐步禁用密码登录，只保留公钥登录：目标机 `/etc/ssh/sshd_config` 设 `PasswordAuthentication no` 后 `sudo systemctl reload ssh`。
- `~/.ssh` 目录权限保持 `700`，`authorized_keys` / 私钥保持 `600`。
