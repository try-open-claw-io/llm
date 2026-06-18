---
name: web-summarizer
description: Tóm tắt nội dung một URL thành bullet points. Use khi user dán 1 link và muốn bản tóm tắt ngắn.
---

# Web Summarizer

Skill ClawHub mẫu. Đây là **source**; bản chạy thật được ClawHub crawl → cache vào
`skills` table → cài lên instance qua `gateway.skills.install("web-summarizer", "1.0.0")`.

## Khi được gọi
1. Nhận 1 URL từ user.
2. Fetch nội dung trang.
3. Trả về 3–5 bullet points: chủ đề chính, kết luận, số liệu nổi bật.
4. Nếu fetch lỗi → báo lý do, không bịa nội dung.
