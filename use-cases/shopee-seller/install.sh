#!/usr/bin/env bash
# Use Case bundle installer — chạy bên trong instance khi bundle được cài qua REST.
# Đây là script MẪU; thay bằng các bước cài thật của bundle.
set -euo pipefail

echo "[shopee-seller] Bắt đầu cài bundle..."

# 1. Cài skill (qua gateway, KHÔNG git-clone)
echo "[shopee-seller] Đăng ký skills: web-summarizer"

# 2. Copy core_files của agent vào workspace dir
echo "[shopee-seller] Cài agent template: english-tutor"

# 3. Enable plugin
echo "[shopee-seller] Enable plugin: openclaw-starter"

echo "[shopee-seller] Hoàn tất."
