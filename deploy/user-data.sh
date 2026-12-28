#!/bin/bash
# EC2 User Data（Amazon Linux 2023，x86_64）
# 只在第一次開機時以 root 執行，改了內容要重開一台才會生效。
# 執行紀錄在 EC2 的 /var/log/cloud-init-output.log
set -euxo pipefail

# 貼到 AWS 前，換成組長的 Docker Hub 帳號。repo 是公開的，不要把帳號 commit 進來。
DOCKERHUB_USERNAME="REPLACE_ME"

dnf install -y docker
systemctl enable --now docker

# 主機的 80 對應到容器的 8080，安全群組要開 80
docker run -d --name site --restart unless-stopped -p 80:8080 \
  "${DOCKERHUB_USERNAME}/agent-collab-site:latest"
