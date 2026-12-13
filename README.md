# judaav

A cross-platform social + messaging platform starter: Android app, web app, and shared API.

## Stack
- Android: Flutter
- Web: Next.js (App Router)
- API: Node.js + Express + TypeScript
- Database: PostgreSQL + Prisma
- Realtime messaging: Socket.IO (next implementation phase)

## Repository layout
- `apps/mobile` — Flutter Android client
- `apps/web` — Next.js web client
- `services/api` — Express API and Prisma schema
- `docs/` — product and architecture notes

## Getting started
### API
```bash
cd services/api
cp .env.example .env
npm install
npm run dev
```
Set `DATABASE_URL` in `.env` before running database migrations.

### Web
```bash
cd apps/web
npm install
npm run dev
```

### Android
Open `apps/mobile` in Android Studio or run:
```bash
cd apps/mobile
flutter pub get
flutter run
```

## Initial scope
1. Authentication and profiles
2. Friends/following and feed
3. Posts, media, reactions and comments
4. One-to-one and group messaging
5. Stories and notifications
6. Voice/video calling
7. Privacy, reporting, blocking and admin tools

This is a development scaffold, not a production-ready social network. Before launch, add secure OTP/auth flows, authorization tests, rate limits, moderation, backups, observability, media scanning, and a reviewed end-to-end encryption design.
