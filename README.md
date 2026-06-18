# OpenClaw — machine-readable resources (`llm` repo)

Đây là **single source-of-truth** cho mọi artifact mà LLM / agent / nền tảng OpenClaw
đọc được: `llms.txt`, Claude Code plugins, ClawHub skills, Use Case bundles, và
Agent Templates.

> Nguyên tắc: GitHub giữ **source + version (git tag)**. Mỗi loại artifact fan-out
> ra đúng kênh runtime của nó — KHÔNG phải mọi thứ đều được đọc trực tiếp từ repo này.

## Cấu trúc & kênh phân phối

```
llm/
├── llms.txt                  # LLM web đọc → deploy ra ROOT domain thật (tryopenclaw.io/llms.txt)
├── llms-full.txt             # bản full dồn 1 file
├── plugins/                  # Claude Code plugin marketplace → user `add` THẲNG bằng URL GitHub
│   ├── .claude-plugin/marketplace.json
│   └── openclaw-starter/
├── skills/                   # ClawHub skill source → CI publish → ClawHub registry → gateway install
│   └── web-summarizer/
├── use-cases/                # Use Case bundle source → CI zip → registry → REST install lên instance
│   └── shopee-seller/
└── agents/                   # Agent Template blueprint (AGENTS.md + core_files) → copy vào workspace agent
    └── english-tutor/
```

| Thư mục | Consumer | Đọc trực tiếp từ GitHub? | Kênh runtime |
|---|---|---|---|
| `llms.txt` | LLM bất kỳ qua web | ❌ phải ở root domain | CI deploy → `tryopenclaw.io/llms.txt` |
| `plugins/` | Claude Code | ✅ `add github:try-open-claw-io/llm` | Marketplace = git repo |
| `skills/` | Agent trong container | ❌ | ClawHub crawl → S3 + `skills` table → `gateway.skills.install` |
| `use-cases/` | Instance | ❌ | CI build zip → registry → REST install |
| `agents/` | Agent runtime | ❌ | Copy `core_files/` → workspace dir lúc tạo agent |

## Lưu ý
- **Đừng** đưa `raw.githubusercontent.com/.../llms.txt` cho LLM như production URL —
  `llms.txt` phải nằm ở root của domain thật mới đúng convention.
- **Đừng** giả định agent OpenClaw `git pull` skill lúc chạy — skill đi qua gateway + config push.
- Thay `tryopenclaw.io` bằng domain thật của bạn ở mọi nơi trong repo này.
