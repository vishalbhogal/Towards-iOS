# SwiftPath practice API (static JSON)

Read-only practice endpoints for interview-style exercises. Served by raw.githubusercontent.com from this branch.

Base: `https://raw.githubusercontent.com/vishalbhogal/Towards-iOS/claude/project-thread-0otn83/api/v1`

| Endpoint | Returns |
| --- | --- |
| `GET /lessons/page-{n}.json` | `{ page, totalPages, totalLessons, nextPage, lessons: [LessonSummary] }`, 12 per page, 3 pages |
| `GET /lesson/{id}.json` | `LessonDetail` with `body`, `codeSample`, `keyPoints`, `heroImageURL`, `gallery` (9 image URLs) |

Images come from picsum.photos (grayscale, seeded per lesson, so they are stable).
The data is deliberately a little messy, like a real API.
