#!/bin/bash
# qq-farm-bot-ui Docker 镜像构建与推送到 Docker Hub
# 使用前请先执行: docker login
# 用法: DOCKERHUB_USERNAME=你的用户名 ./build-push-docker.sh
#   或: ./build-push-docker.sh 你的用户名

set -e

# 获取 Docker Hub 用户名（支持环境变量或参数，默认 betsymi）
IMAGE_NAME="qq-farm-bot-ui"
DEFAULT_USER="betsymi"
DOCKERHUB_USER="${DOCKERHUB_USERNAME:-${1:-$DEFAULT_USER}}"
TAG="${2:-latest}"

FULL_IMAGE="${DOCKERHUB_USER}/${IMAGE_NAME}:${TAG}"

echo "📦 正在构建镜像: ${FULL_IMAGE}"
docker build -f core/Dockerfile -t "${FULL_IMAGE}" .

echo "✅ 构建完成，正在推送到 Docker Hub..."
docker push "${FULL_IMAGE}"

echo "🎉 推送成功！"
echo "拉取命令: docker pull ${FULL_IMAGE}"
