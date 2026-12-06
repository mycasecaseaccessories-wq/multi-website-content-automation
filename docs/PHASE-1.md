# Phase 1 — Foundation

## Implemented
- Repository documentation and environment example
- FastAPI application with health and version endpoints
- Next.js App Router landing page with standalone production output
- Supabase PostgreSQL starter migration with RLS enabled and no public policies
- Docker Compose services with loopback-only ports and health checks
- Multi-stage production frontend image and non-root backend image
- Docker ignore rules for local artifacts and secrets
- GitHub Actions checks for backend lint/tests, frontend build, Docker image builds, and Compose validation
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
- Keep application ports bound to loopback until a reverse proxy and TLS are configured.
- RLS is enabled on the starter tables; no anon/authenticated policies are created yet.
- Collection workflows must respect site terms, robots directives, rate limits, and access permissions. No CAPTCHA, DRM, login, or access-control bypass.

## Acceptance criteria
- [x] Backend dependencies install on Python 3.12
- [x] Ruff checks pass in backend/
- [x] Pytest passes in backend/
- [x] Frontend install and production build pass
- [ ] Docker image builds and Compose configuration validate in CI
- [ ] Supabase migration reviewed and applied only to the intended project
- [ ] Existing VPS projects remain untouched
