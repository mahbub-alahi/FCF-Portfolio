# Free Canada Finder (FCF)

**Independent software project by Mahbub Alahi — founder and developer, with AI-assisted development and research.**

Free Canada Finder is a Canada-focused directory that helps people discover free activities, learning opportunities, resources and community services. The initial geographic focus is Toronto and the Greater Toronto Area.

**Status:** Private beta; not yet publicly launched.  
**Verified project snapshot (December 25, 2026):** 1,033 visible, source-verified listings across nine categories.

## Product capabilities

- Responsive photo-first homepage and compact, search-first category pages.
- Keyword and location search, filters, category counts and map-based discovery.
- Time-sensitive free events and concert discovery with an upcoming-events section.
- Official-source links, eligibility notes, registration details and verification dates.
- Owner administration, review queue, duplicate checks and automatic handling of expired listings.
- Scheduled source verification, automated database backups and restore testing.

## Technology and architecture

HTML, CSS, JavaScript, Python, SQLite, Linux VPS, Nginx, HTTPS and systemd timers.

```mermaid
flowchart LR
    A[Visitor interface] --> B[Search and category results]
    B --> C[Listing read layer]
    D[Official public sources] --> E[Verification and review]
    E --> F[(SQLite category databases)]
    F --> C
    G[Owner administration] --> E
    F --> H[Scheduled encrypted recovery workflow]
```

The public-facing interface is separated from owner-only administration. Source checks and scheduled review help keep the directory useful without publishing uncertain or expired records. Database backup integrity and restoration are tested independently.

## My role

I own the project and set its product vision, scope, design, requirements and launch decisions. I oversee implementation, verification, testing, security and maintenance, using AI assistance to accelerate development and research. This is an independent personal business project, not a team coursework project.

## Repository scope

This repository is a portfolio case study, not a deployment copy. Production source code, full listing data, credentials and infrastructure configuration are intentionally not published here. See [the simplified listing schema](examples/listing-schema.sql) for a demonstration of the original verification constraint. Screenshots will be added after review. A live link will be added after the public launch is approved.
