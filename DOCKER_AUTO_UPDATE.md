# Docker 镜像自动更新配置说明

本项目已配置 GitHub Actions，在源项目 [DeepFal/qq-farm-bot-ui](https://github.com/DeepFal/qq-farm-bot-ui) 更新后，自动构建并推送镜像到 **betsymi/qq-farm-bot-ui**。

## 工作流程

1. **sync-upstream.yml**：每天 00:00（北京时间）检查上游是否有更新，若有则合并并推送到你的仓库
2. **docker-build-push.yml**：每次 push 到 `main` 分支时，自动构建镜像并推送到 Docker Hub

## 前置要求

### 1. Fork 项目到你的 GitHub

将本项目 Fork 到你自己的 GitHub 账号下（如 `betsymi/qq-farm-bot-ui`）。

### 2. 配置 Docker Hub 密钥

在 GitHub 仓库中：**Settings** → **Secrets and variables** → **Actions** → **New repository secret**

添加两个密钥：

| 名称 | 值 |
|------|-----|
| `DOCKERHUB_USERNAME` | `betsymi` |
| `DOCKERHUB_TOKEN` | 你的 Docker Hub Access Token |

**获取 Access Token：**
1. 登录 [Docker Hub](https://hub.docker.com/)
2. 进入 **Account Settings** → **Security** → **New Access Token**
3. 勾选权限 **Read & Write**
4. 创建后复制 Token（只显示一次，请妥善保存）

### 3. 推送代码

将本地修改（包含 `.github/workflows/` 下的新文件）推送到你 Fork 的仓库：

```bash
cd /path/to/qq-farm-bot-ui
git remote set-url origin https://github.com/betsymi/qq-farm-bot-ui.git  # 改成你的仓库地址
git add .
git commit -m "Add Docker auto-build workflow"
git push origin main
```

## 触发方式

| 方式 | 说明 |
|------|------|
| 自动 | 每天 00:00 同步上游，若有更新则触发构建 |
| 手动同步 | 在 Actions 中运行 **Sync from Upstream** 工作流 |
| 手动构建 | 在 Actions 中运行 **Docker Build & Push** 工作流 |
| 代码推送 | 每次 push 到 main 分支都会触发 Docker 构建 |

## 修改同步时间

编辑 `.github/workflows/sync-upstream.yml`，修改 `cron` 表达式：

```yaml
schedule:
  - cron: '0 16 * * *'   # 每天 UTC 16:00 = 北京时间 00:00
```

Cron 格式：分 时 日 月 周（UTC 时间）
