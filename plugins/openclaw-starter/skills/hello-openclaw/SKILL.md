---
name: hello-openclaw
description: Skill mẫu để xác nhận plugin marketplace OpenClaw load được. Use khi user nói "test openclaw plugin" hoặc muốn verify cài đặt.
---

# Hello OpenClaw

Skill tối giản dùng để verify rằng marketplace `try-open-claw-io/llm` đã được add và
plugin `openclaw-starter` đã install thành công.

## Khi được gọi
1. Xác nhận plugin đã load: in ra `name`, `version` của plugin.
2. Liệt kê các kênh artifact của OpenClaw (plugins / skills / use-cases / agents).
3. Nhắc user: skill end-user thật được cài lên instance qua ClawHub, không qua plugin này.
