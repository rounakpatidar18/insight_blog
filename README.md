# InsightBlog 🧠✍️

InsightBlog is a production-ready Ruby on Rails application demonstrating
clean architecture, role-based access control, background processing, and a
hybrid AI system (pure Ruby + optional external AI).

Built as an interview-ready **senior-level Rails project**.

---

## 🚀 Tech Stack

- Ruby 3.2+
- Rails 8.x
- PostgreSQL
- Devise (authentication)
- Bootstrap 5 (SCSS, Sprockets)
- ActiveJob
- Hybrid AI (Ruby + optional external API)
- Git (clean commit history)

---

## 🔐 Authentication & Roles

- Devise-based authentication
- Roles:
  - **Author** → full CRUD access
  - **Reader** → read-only access

**Root behavior**
- `/` → login page (guest)
- `/posts` → post index after login

---

## 📝 Core Features

### Posts
- Title, body, status (`draft` / `published`)
- Belongs to a category and a user
- Only published posts are visible to readers

### Categories
- Managed by authors
- Assignable to posts

---

## 🤖 AI System (Hybrid)

InsightBlog uses a **hybrid AI architecture** that guarantees reliability
while allowing optional enhancements.

### Ruby AI (Default)
- Word count
- Estimated read time (200 WPM)
- Length classification
- Extractive summary
- Fully deterministic
- No external dependencies

### External AI (Optional)
- Uses the free Hugging Face inference API
- Generates higher-quality summaries and suggestions
- Controlled via environment variables
- Automatic fallback to Ruby AI on failure

### AI Architecture

Ai::Agent::Router
├── ExternalAgent (optional)
└── RubyAgent (always available)


External AI is treated as an **enhancement**, never a dependency.

---

## ✍️ AI Writing Assistant (Title → Description)

InsightBlog includes an AI-powered writing assistant to help authors
quickly draft post descriptions.

**How it works**
1. Author enters a post title
2. Clicks **Generate Description**
3. AI suggests a structured, 3-paragraph description
4. Author reviews, edits, and manually pastes it into the post body
5. No automatic saving or overwriting occurs

This feature is intentionally **assistive, not automated**, ensuring
authors retain full editorial control.

---

## ⚙️ Background Processing

- AI analysis runs via `ActiveJob`
- Explicitly triggered from controllers
- No model callbacks
- Results persisted to the `PostInsight` model

This design keeps business logic explicit and predictable.

---

## 🎨 UI

- Bootstrap 5 (SCSS)
- Responsive navigation
- Role-based menus
- Clean CRUD views
- Flash messaging

---

## 🛠️ Setup Instructions

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd insight_blog