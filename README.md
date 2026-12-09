# 🚗 Databases_One_Project — Full Stack Setup Guide (Docker)

---
## Credits & Contributions

| Role | Contributor | Responsibilities |
|------|-------------|-----------------|
| Frontend Developer | Malcolm, Aqueous (Thea) | Vue.js UI, Vite config, component architecture, styling |
| Backend Developer | Aqueous (Thea), Misha | Node.js/Express API, database integration, REST endpoints, Dockerfile setup |
| QA Tester | Malcolm, Aqueous (Thea) | Automated testing, test cases, bug reports, quality assurance checks |
| Database Architect | Misha | MySQL schema design, `init.sql`, migration strategy, data modeling |
| Full-Stack Lead / Project Manager | Aqueous (Thea) | Architecture decisions, Docker Compose orchestration, CI/CD pipeline, documentation |

---
## 📦 Prerequisites

Before you begin, make sure you have the following installed and accessible:

- ✅ **Git** (`git --version` should work) – for cloning and version control
- ✅ **Docker Desktop** (or Docker Engine) + `docker compose` plugin (`v2.23+`)
  - Verify with `docker --version` and `docker compose version`
- ✅ **Web Browser** – to access the frontend at `http://localhost:3001`
- ✅ **Terminal/Shell** – for running commands

💡 *Recommended IDEs:* WebStorm (JetBrains) or VS Code — both work well with Docker and Git extensions.

> *This project was built from scratch for educational purposes. Thank you to all contributors and collaborators who made this possible!*

---
## Quick Start (5 minutes)

1. **Clone the repository:**
   ```bash
   git clone https://github.com/altheatude/Databases_One_Project.git
   cd Databases_One_Project
   ```
2. **Start all services:**
   ```bash
   docker compose up -d
   ```
3. **Open the frontend in your browser:**
   ```
   http://localhost:3001
   ```
4. **Test the backend API (optional):**
   ```bash
   curl "http://localhost:5001/api/vehicles?make=Toyota&model=Camry"
   ```

You're done! 🎉

---
## What `docker compose up -d` Does

When you run the command above, Docker Compose automatically handles everything:

- 🗄️ **MySQL Container**: Spin up a database instance and run `db/init.sql` to create all tables.
- ⚙️ **Backend Container (Express)**: Starts on port `5001`. Handles all REST API routes.
- 🖥️ **Frontend Container (Vue.js)**: Builds & serves the UI on port `3001`.

## Service Overview

| Service | Port | URL | Purpose |
|---------|------|-----|---------|
| Backend API | 5001 | http://localhost:5001 | REST endpoints for vehicles, owners, theft stats |
| Frontend | 3001 | http://localhost:3001 | Vue.js web interface (handles XML loading & parsing client-side) |

---
## Architecture Note

- **Frontend**: All XML parsing/loading logic runs entirely in the browser. The Vue.js app fetches data via the API using JSON and renders it dynamically without requiring a separate data feed.
- **Backend & Database**: The Express server acts as a middleware layer that queries MySQL directly, transforms the results into clean, structured JSON, and streams them to the frontend. This decoupled architecture ensures fast loads, secure data handling, and no client-side upload boxes are required—unlike traditional XML-based workflows where manual uploads are necessary.

## Useful Docker Commands

| Command | Description |
|---------|-------------|
| `docker compose ps` | Check running containers & status |
| `docker compose logs -f` | View real-time console output from all services |
| `docker compose down` | Stop and remove all containers (clean slate) |
| `docker compose build --no-cache && docker compose up -d` | Rebuild images & restart (useful after code changes) |
| `docker compose exec backend sh` | Enter shell inside backend container (for debugging) |

---
## Troubleshooting

| Issue | Likely Fix |
|-------|------------|
| Port 5001/3001 already in use | Kill the conflicting process or edit ports in `docker-compose.yml` |
| Frontend can't connect to API | Ensure both services are running; check network mode in compose file |
| Database connection error on startup | Verify MySQL image tag matches your environment (default works out of the box) |
| Want to see dev logs? | Run `docker compose logs -f` and watch for console output |

---
## Project Structure

```text
Databases_One_Project/
├── Backend/          ← Node.js + Express API server
├── front/            ← Vue.js frontend app
├── db/init.sql       ← Database schema (auto-executed by Docker)
├── docker-compose.yml← Orchestrates containers & network
└── LICENSE           ← ISC License
```

---
## Notes

- All database setup happens automatically via `docker-compose.yml` + `db/init.sql`. No manual SQL needed.
- Environment variables are managed inside the compose file (or `.env` if you have one). Edit there, not locally.
- Frontend builds on every container restart. Run `docker compose build --no-cache && docker compose up -d` to force a fresh rebuild after code changes.

💡 **Accessing MySQL directly**: MySQL container is exposed on `localhost:3301`. Connect with your preferred client (e.g., MySQL Workbench, DBeaver) using:
- Host: localhost
- Port: 3301
- User: johndatabase
- Password: sql

## License

This project is licensed under the [ISC License](LICENSE).

---
*Stuck? Run `docker compose logs -f` or check the Docker Compose file for service-specific configs!* 🐳✨
