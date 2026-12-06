# Phase 1 — Foundation

## Implemented scaffold
- Repository documentation and environment example
- FastAPI application with health and version endpoints
- Next.js App Router landing page
- Supabase PostgreSQL starter migration
- Docker Compose services for API and frontend
- GitHub Actions CI workflow for backend and frontend checks
- Scraper workspace placeholder for Phase 2

## Not included yet
- Live Supabase connection or migration execution
- Authentication and role-based authorization
- Scrapy spiders or production website adapters
- Media downloading or transcoding
- Telegram bot credentials, destinations, or publishing
- VPS deployment or public ingress

## Security notes
- Repository currently has Public visibility; change it to Private before adding operational configuration or sensitive business logic.
- Never commit .env or secret keys.
- Supabase service-role credentials are server-only.
- Keep application ports bound to loopback in the initial Compose configuration.
- RLS is enabled on the starter tables; no anon/authenticated policies are created yet.

## Acceptance criteria
- [ ] Backend dependencies install on Python 3.12
- [ ] Ruff checks pass in backend/
- [ ] Pytest passes in backend/
- [ ] Frontend install and production build pass
- [ ] Docker Compose configuration validates after creating .env
- [ ] Supabase migration reviewed and applied only to the intended project
- [ ] Existing VPS projects remain untouched
