# Docker Desktop 自动启动工具

执行 docker 命令时自动启动 Docker Desktop。

## 功能特性

- 自动检测 Docker Desktop 是否运行
- 静默启动 Docker Desktop（无弹窗干扰）
- 智能等待 Docker 服务就绪
- 支持多种 shell 环境：Git Bash、WSL、PowerShell、CMD

## 快速开始

### 方法一：使用安装脚本（推荐）

```powershell
# 以管理员身份运行 PowerShell
.\install.ps1
```

安装脚本会自动：
- 配置 Git Bash（`~/.bashrc`）
- 配置 PowerShell（`$PROFILE`）
- 提供 CMD AutoRun 注册表配置选项

### 方法二：手动安装

**Git Bash / WSL** - 在 `~/.bashrc` 末尾添加：

```bash
source /d/my-devs/auto-start-docker/docker-wrapper.sh
```

**PowerShell** - 在 `$PROFILE` 末尾添加：

```powershell
. D:\my-devs\auto-start-docker\docker-wrapper.ps1
```

**CMD** - 添加到 PATH 或使用安装脚本配置注册表 AutoRun。

## 验证安装

1. 关闭 Docker Desktop（右键托盘图标 → 退出）
2. 打开新的终端窗口
3. 执行 `docker ps`
4. 应该看到 "Starting Docker Desktop..." 然后等待 Docker 就绪

## 文件说明

| 文件 | 说明 |
|------|------|
| `docker-wrapper.sh` | Bash/Zsh 包装脚本（Git Bash、WSL） |
| `docker-wrapper.ps1` | PowerShell 包装脚本 |
| `docker-wrapper.bat` | CMD 包装脚本 |
| `install.ps1` | 一键安装脚本 |

## 配置选项

### 超时时间

默认等待 Docker 启动的时间为 60 秒。可在各脚本中修改 `TIMEOUT` 变量：

```bash
# docker-wrapper.sh
local TIMEOUT=120  # 改为 120 秒
```

```powershell
# docker-wrapper.ps1
$timeout = 120  # 改为 120 秒
```

### Docker Desktop 路径

如果 Docker Desktop 安装在自定义位置，修改 `DOCKER_DESKTOP` 变量。

## 卸载

从对应的配置文件中删除添加的内容：
- Bash: `~/.bashrc` 中的 `source` 行
- PowerShell: `$PROFILE` 中的 `. docker-wrapper.ps1` 行
- CMD: 注册表 `HKCU\Software\Microsoft\Command Processor` 中的 AutoRun 值

## 许可证

MIT