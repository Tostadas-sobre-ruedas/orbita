# Órbita

Órbita is a learning management platform: it organizes programs, courses, sessions, assignments, submissions, grades and notifications for four roles: admin, teacher, assistant and student.

## Repository layout

This is a monorepo:

| Path | Contents |
|------|----------|
| `apps/backend/` | Backend: `modules/` for business modules, `shared/` for shared code |
| `apps/web/` | Web app |
| `apps/mobile/` | Mobile app |
| `apps/landing/` | Landing page |
| `packages/` | Packages shared across apps |
| `wiki/` | Team wiki: business and domain knowledge, epics and decision log (in Spanish) |
| `home.json` | Wiki.js home page: redirects to the wiki's front page |

## Wiki

The wiki is the single source of truth for what the team knows and has decided about Órbita's business and domain. Each page is a Markdown file under `wiki/`, and `main` is the only branch it reads from.

Wiki.js serves the wiki and syncs with this repository in both directions. To run it locally (Docker with Docker Compose required):

```
cd wiki/.wikijs
docker compose up -d
```

It is then available at http://localhost:3200. Setup, configuration and editing rules are described in [`wiki/.wikijs/LEEME.md`](wiki/.wikijs/LEEME.md); page naming rules are in [`wiki/.wikijs/CONVENCIONES.md`](wiki/.wikijs/CONVENCIONES.md).
