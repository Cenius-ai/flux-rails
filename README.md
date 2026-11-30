# Flux — Ruby on Rails podcast music player app reference implementation

**Flux** is a free, open-source podcast music player app written in Ruby on Rails. Flux is a public-facing tech podcast platform built with Ruby on Rails. Every Flux file — code, design, seeded demo data — ships in this repository under the Apache-2.0 license. Self-host it, or [remix Flux on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) to get a custom build with full rebrand rights.


[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) ![Stack](https://img.shields.io/badge/Stack-Ruby%20on%20Rails-3b82f6) [![Built with cenius.ai](https://img.shields.io/badge/Built%20with-cenius.ai-8b5cf6)](https://cenius.ai)

[![Open in cenius.ai](https://img.shields.io/badge/▶%20Open%20%26%20edit%20in-cenius.ai-8b5cf6?style=for-the-badge)](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails)

> **▶ [Open & edit in cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails)** — one click to an editable workspace: describe changes in plain English, get an instant preview, one-click deploy and host. Modifications made on the platform come with full rebrand & relicense rights.

_Local clone? See [Quick start](#quick-start) below. cenius.ai is the zero-setup path._

## Demo

![Flux — podcast music player app](.github/media/poster.png)

![Flux demo — podcast music player app built with Ruby on Rails](.github/media/hero_flagship.gif)

▶ **[Watch the full demo video](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails)** — the complete walkthrough, playing on the project's cenius.ai page · [MP4 file](.github/media/demo.mp4)

## Screenshots

<img src=".github/media/shot-1.png" width="32%" alt="Flux music player app screenshot 1"/> <img src=".github/media/shot-2.png" width="32%" alt="Flux music player app screenshot 2"/> <img src=".github/media/shot-3.png" width="32%" alt="Flux music player app screenshot 3"/>

## Quick start

```bash
./install.sh   # installs dependencies + seeds demo data
```

See [`INSTALL.md`](INSTALL.md) for full setup and usage instructions.

## Features

- Home page with episode list
- Podcast detail page
- Episode detail page with audio player
- Search functionality
- Light / dark mode toggle
- Responsive design

## Architecture

A self-contained Ruby on Rails project (2,176 files): top-level directories include `app/`, `bin/`, `config/`, `db/`, `log/`, `public/`, `tmp/`, `{app/`. The setup script (`install.sh`) installs runtime dependencies and loads a starter dataset so the app is immediately usable. For environment-specific setup, see [`INSTALL.md`](INSTALL.md).

## Usage guide

Once the server is running at `http://localhost:3000`, you can interact with the platform through its web interface.

### Homepage – Episode List

The main page displays a list of recent episodes from all podcasts. Each card shows the episode title, podcast name, description, and length.

```bash
curl http://localhost:3000/episodes
```

Click any episode title to see its full details.

### Episode Detail Page

View detailed information about a specific episode, including show notes and a link to the podcast page.

```bash
curl http://localhost:3000/episodes/1
```

Replace `1` with the actual episode ID.

### Podcast Page

Each podcast has a dedicated page that lists all its episodes.

```bash
curl http://localhost:3000/podcasts/1
```

### Search

Find episodes by keyword using the search bar (or directly navigate to the search page).

```bash
curl http://localhost:3000/search?q=security
```

### About Page

Learn more about the Flux platform.

```bash
curl http://localhost:3000/about
```

### Theme Toggle

A dark/light theme switch is available in the interface (powered by the `theme_controller.js` Stimulus controller). It changes the color scheme across the entire application.

_Full guide: [`USAGE.md`](USAGE.md)_

## FAQ

### How do I get Flux running locally?

Grab the repo and run `./install.sh` — it handles packages and seed data in one go. After that, [`INSTALL.md`](INSTALL.md) walks you through starting the server. No external accounts required.

### What if I want to add features to Flux without coding?

[cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) handles the implementation. Tell it what you want in everyday words, pick up the updated build. No coding needed.

### Can I use Flux in a commercial project?

Yes — Apache-2.0-licensed, so commercial use, modification, and distribution are all permitted. Read the full terms in [LICENSE](LICENSE).

### Can I rebrand or white-label Flux?

Absolutely. [Open it on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) and remix it there — platform modifications come with full rebrand and relicense rights over your derivative, so the result is entirely yours.

### How is Flux built technically?

Flux runs on Ruby on Rails. This repo holds the full production source: you can inspect every part of it before deploying. Highlights include search functionality.

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Flux on the marketplace](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
