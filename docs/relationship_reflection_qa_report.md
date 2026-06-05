# Relationship Reflection QA Report

## Screenshots
| Screen | File | Size |
|--------|------|------|
| Topic selection | `rel-01-topics.png` | 35K |
| Topic selection (after QA) | `rel-qa-topics.png` | 35K |

## Question Pool Expansion

| Topic | Before | After |
|-------|--------|-------|
| Mình trong mối quan hệ | 3 questions | **5** |
| Khi có xung đột | 3 questions | **5** |
| Điều mình cần được lắng nghe | 3 questions | **5** |
| Cách mình thể hiện tình cảm | 3 questions | **5** |
| **Total** | **12** | **20** |

## Result Tendencies Expanded

| Tendency | Before | After |
|----------|--------|-------|
| Kết nối bằng lời nói | Generic | Specific: "Khi đối phương im lặng, bạn dễ tự hỏi..." |
| Cần không gian riêng | Generic | Specific: "Im lặng của bạn có thể bị hiểu là giận dỗi..." |
| Kết nối cảm xúc sâu | Generic | Specific: "Bạn dễ cô đơn trong mối quan hệ dù đối phương vẫn ở đó" |
| Yêu bằng hành động | Generic | Specific: "Ly nước đặt sẵn, món quà nhỏ không dịp..." |
| **New: Giữ hòa khí** | — | Tránh xung đột, kìm nén cảm xúc |
| **New: Dè dặt tình cảm** | — | Sợ bị từ chối, bỏ lỡ cơ hội kết nối |
| **New: Xây dựng nền tảng** | — | Tin tưởng, cam kết, tôn trọng |

## Copy Review

| Yêu cầu | Đạt? |
|---------|------|
| Tự nhiên | ✅ Không quá văn hoa, gần gũi |
| Không sến | ✅ Không dùng từ quá lãng mạn hóa |
| Không phán chắc | ✅ Dùng "có thể", "dễ", "thường" |
| Không chẩn đoán | ✅ Không nói "bạn là người...", không phân loại bệnh lý |
| Cảm giác cụ thể | ✅ Có ví dụ cụ thể ("ly nước", "tin nhắn", "câu nói") |
| Safety note | ✅ Vẫn còn trên mọi kết quả |

## Result Cards
1. **Tendency** — tiêu đề + mô tả chính
2. **Emotional need** — nhu cầu cảm xúc cốt lõi
3. **Communication suggestion** — gợi ý giao tiếp cụ thể
4. **Reflection question** — câu hỏi để tự nhìn lại
5. **Gentle action** — hành động nhỏ đề xuất
6. **Safety note** — disclaimer

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |
