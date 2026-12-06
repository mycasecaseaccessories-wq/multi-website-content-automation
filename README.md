# Multi-Website Content Automation

An extensible platform for collecting permitted product data and media metadata from multiple websites, reviewing content, and publishing approved content to Telegram destinations.

## Phase 1 status

Foundation scaffold. This is not yet a production deployment.

## Approved stack

- Python 3.12, FastAPI, Scrapy, Playwright, Beautiful Soup
- Next.js + TypeScript admin interface
- Supabase PostgreSQL (credentials supplied through environment variables)
- Docker Compose for isolated local/VPS services
- Telegram Bot API integration in a later phase
- FFmpeg for authorized media processing in a later phase
- Firecrawl is an optional future integration, not a core dependency

## Repository layout

- `backend/`: API and application services
- `scraper/`: Scrapy project and website adapters
- `frontend/`: Next.js admin application
- `database/`: SQL migrations
- `tests/`: automated tests
- `infra/`: container and deployment configuration
- `.github/workflows/`: CI checks

## Safety and compliance

Only collect data and media where access and reuse are permitted. Respect each source's terms, robots directives and rate limits. Do not bypass authentication, CAPTCHA, DRM, paywalls, or other access controls. Keep source attribution and original URLs with collected records.

## Configuration

Copy `.env.example` to `.env` for local development. Never commit `.env`, API keys, Telegram bot tokens, Supabase secret/service-role keys, or database passwords.

The Supabase URL and publishable key may be used by the frontend only where appropriate; secret/service-role credentials must remain server-side. Configure database access with least privilege and row-level security.

## Local development

The initial scaffold uses separate backend and frontend services. Configure the environment first, then use:

```bash
docker compose -f infra/docker-compose.yml config
```

Backend tests and frontend build checks are defined in CI. Actual external service integration and VPS deployment are later verification steps.

## Roadmap

1. Foundation and security
2. Scraping engine and adapter contract
3. Product extraction
4. Media metadata and authorized processing
5. Content library and approval workflow
6. Telegram destinations and publishing
7. Scheduling and retries
8. Admin dashboard
9. QA and hardening
10. Production deployment

## License

Project license to be selected before public distribution. Third-party dependencies retain their own licenses.
