# NearBye

[![Quality gate status](https://sonarcloud.io/api/project_badges/measure?project=mkprojects_nearbye-bazaar&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=mkprojects_nearbye-bazaar)

**Say bye to your stuff, nearby.**

NearBye is a simple local marketplace: post an item you no longer need, browse what people around you are giving up, and search for a specific thing nearby or further away. An AI assistant helps turn a photo into a ready-to-review listing draft.

## About this project
NearBye is a learning and portfolio project. The goal is to practise owning a web application end to end — design, backend, database, tests, CI, deployment and AI integration — rather than to run a public marketplace. All data in the app is test data created by the author; there are no real users or real listings.

## Tech stack
* **Kotlin + Spring Boot** — modular monolith, one repository
* **Thymeleaf + htmx** — server-rendered pages, no SPA toolchain
* **PostgreSQL + Flyway** — schema owned by migrations
* **Docker + GitHub Actions** — containerised app, CI on every push
* **Render + Neon** — free-tier deployment (the app sleeps when idle, so the first load can take about a minute)

Planned next: PostGIS for distance search, pgvector for search by image, and an AI listing assistant that pre-fills title, category and description from a photo — always confirmed by the user before anything is saved.

## Running locally
```console
docker compose up -d   # PostgreSQL
./gradlew bootRun      # http://localhost:8080
```

## Status
Work in progress, built in small sessions.