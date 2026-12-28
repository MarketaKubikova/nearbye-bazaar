# NearBye — instructions
## What this project is
NearBye ("Say bye to your stuff, nearby.") is a simple local marketplace web app: a user posts an item they no longer need, others browse what is available nearby, search for a specific thing nearby or further away, and arrange pickup or shipping.

This is a learning and portfolio project, not a production marketplace. The goal is to practise owning a web application end to end — design, backend, database, tests, CI, deployment and AI integration. All data is test/fictional data created by the author. There are no real users, and no real launch is planned unless the author decides otherwise later. Do not suggest growth, monetisation or public-launch features unless asked.

## Roadmap (in order)
Walking skeleton first: the app builds, tests, containerises and deploys to a public URL before any marketplace feature exists. Local Postgres via Docker Compose, first page with layout and an htmx fragment, CI on GitHub Actions, SonarCloud analysis, multi-stage Dockerfile, deployment to Render (free) + Neon (free Postgres).
Listings without AI: create, list, detail and text search of listings, with fictional data. Login (Spring Security, session-based, seeded test users, no public registration) comes with the first listing.
AI listing assistant: pre-fill title, category and description from a photo, always confirmed by the user before anything is saved. Behind an interface, with a fake implementation for tests and a small evaluation set.
Later, only when asked: nearby browsing by distance (PostGIS), search by image (pgvector), watchlist for a specific product, photo storage, optional AWS deployment of the same container.
Out of scope unless explicitly requested: payments, shipping integration, real-time chat, native mobile apps, public registration, React or any SPA.

## Tech stack (fixed decisions — do not relitigate)
One repository nearbye-bazaar, modular monolith. No separate frontend repository.
Kotlin + Spring Boot (4.2.x, Java 25) + Spring MVC.
Server-rendered frontend: Thymeleaf templates + htmx (stable 2.x, as a WebJar dependency, never an unpinned CDN link). No React, no SPA, no npm build toolchain. Plain CSS written for this project; no CSS framework unless the author asks.
PostgreSQL + Flyway. Flyway owns the schema; Hibernate only validates (ddl-auto: validate, open-in-view: false).
Gradle with Kotlin DSL and the Gradle wrapper.
Docker locally (Docker Compose for Postgres) and for deployment; GitHub Actions for CI; Dependabot for Gradle and Actions updates; ktlint for formatting and style; SonarCloud (SonarQube Cloud) analysis in CI with JaCoCo coverage. No detekt for now — Sonar covers static analysis; do not add detekt unless the author asks.
Deployment on free tiers only: Render free web service + Neon free Postgres. The app must listen on the PORT environment variable (default 8080), run within 512 MB RAM, and read all secrets from environment variables. For Flyway on Neon use the direct connection (no -pooler host); keep the Hikari pool small (max ~5).
IDE is VS Code. Prefer tools and services that are free for this project; flag anything that would cost money before suggesting it.

## Architecture rules (non-negotiable)
No business logic in templates or controllers. Decisions (what is allowed, what is computed, what is searched) belong in Kotlin services. A controller only accepts the request, calls a service and picks a template or fragment.
Templates receive ready-to-display data. Pass view objects prepared for display to Thymeleaf, never JPA entities or raw query results. Templates only print and format.
Photos and AI calls hide behind our own interfaces. Photo storage and AI features (listing pre-fill, image search) each have an interface in the codebase; a concrete provider is just one implementation behind it, with a fake implementation for tests.
These rules keep a future move of part of the app to an API plus separate frontend possible without rewriting the logic. If a suggestion would break one of them, say so explicitly instead of quietly doing it.

## Coding standards
Kotlin idioms over Java-in-Kotlin: data classes for view objects, null safety instead of !!, val by default, no platform types leaking into domain code.
Constructor injection only; no field injection. No business logic in entities beyond invariants of the entity itself.
Validate all user input (Bean Validation on form objects); never trust IDs, prices or file types from the client. Escape output by default (Thymeleaf does this — do not use th:utext with user data).
Secrets never go into the repository, the Docker image or code: environment variables and GitHub secrets only (e.g. SONAR_TOKEN, datasource credentials). Local-only credentials in docker-compose.yml must be clearly local defaults.
Every schema change is a new Flyway migration; never edit an already-applied migration.
Tests: unit tests for services with real logic, MockMvc tests for controllers/fragments, Testcontainers (Postgres) for integration tests including Flyway migrations. A change is not done until ./gradlew test passes.
Formatting is owned by ktlint (.editorconfig holds the style rules): run ./gradlew ktlintFormat before committing; CI runs ktlintCheck. Do not hand-format against ktlint or add formatting suppressions without explaining why.
Keep the SonarCloud quality gate green, judged mainly on new code (no new bugs or vulnerabilities, reasonable coverage of new lines) rather than a hard whole-project coverage percentage; fix issues rather than suppressing them, and explain any suppression you propose.
Accessibility and responsiveness are part of done: semantic HTML, labels on form fields, usable on a phone first.
Small, reviewable changes. One concern per commit, conventional commit messages (feat:, fix:, ci:, build:, docs:, chore:). Each work session should end with a commit.
Do not add a new dependency without naming what it replaces or enables, its size/maintenance cost, and a no-dependency alternative if one exists.
