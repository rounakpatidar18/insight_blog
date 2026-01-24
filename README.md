# InsightBlog 🧠✍️

InsightBlog is a production-ready Ruby on Rails application demonstrating
clean architecture, role-based access, background processing, and a
hybrid AI system (pure Ruby + optional external AI).

Built as an interview-ready senior Rails project.

---

## 🚀 Tech Stack

- Ruby 3.2+
- Rails 8.x
- PostgreSQL
- Devise (authentication)
- Bootstrap 5 (SCSS, Sprockets)
- ActiveJob
- Hybrid AI (Ruby + External API)
- Git (clean commit history)

---

## 🔐 Authentication & Roles

- Devise-based authentication
- Roles:
  - **author** → full CRUD
  - **reader** → read-only
- Root behavior:
  - `/` → login (guest)
  - `/posts` → after login

---

## 📝 Core Features

### Posts
- title, body, status (draft/published)
- belongs to category & user
- only published posts visible to readers

### Categories
- author-managed
- assignable to posts

---

## 🤖 AI System (Hybrid)

### Ruby AI (Default)
- Word count
- Read time (200 WPM)
- Length classification
- Extractive summary
- Deterministic, no API

### External AI (Optional)
- Free Hugging Face inference API
- Better summaries
- ENV-controlled
- Automatic fallback to Ruby AI

### AI Architecture
Ai::Agent::Router
├── ExternalAgent (optional)
└── Ruby AI (always available)

yaml
Copy code

---

## ⚙️ Background Processing

- AI analysis runs via ActiveJob
- Explicitly triggered from controller
- No model callbacks
- Results persisted to `PostInsight`

---

## 🎨 UI

- Bootstrap 5 (SCSS)
- Responsive navbar
- Role-based navigation
- Clean CRUD views
- Flash messages

---

## 🛠️ Setup Instructions

### 1. Clone & Install
```bash
git clone <repo>
cd insight_blog
bundle install