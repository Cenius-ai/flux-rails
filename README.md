# Flux — Ruby on Rails podcast music player app reference implementation

**Flux** is a free, open-source podcast music player app built with Ruby on Rails. Flux is a public-facing tech podcast platform built with Ruby on Rails. Run it locally, deploy it as a self-hosted music player app, or [remix it on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) to make it your own — the whole application (code, design, seeded demo data) ships in this repository under the Apache-2.0 license.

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

## Features

- Home page with episode list
- Podcast detail page
- Episode detail page with audio player
- Search functionality
- Light / dark mode toggle
- Responsive design

## Quick start

```bash
./install.sh   # installs dependencies + seeds demo data
```

See [`INSTALL.md`](INSTALL.md) for full setup and usage instructions.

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

## Architecture

Ruby on Rails application, delivered as a complete, runnable project (2177 files). Top-level layout: `app/`, `bin/`, `config/`, `db/`, `log/`, `public/`, `tmp/`, `{app/`. `install.sh` provisions dependencies and seeds demo data, so the app boots with something to show. Setup details live in [`INSTALL.md`](INSTALL.md).

## FAQ

### How do I run Flux on my own server?

Clone this repository and run `./install.sh`, then start the app as described in [`INSTALL.md`](INSTALL.md). Flux is fully self-hostable — no external services are required to try it.

### Can I rebrand or white-label Flux?

Absolutely. [Open it on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) and remix it there — platform modifications come with full rebrand and relicense rights over your derivative, so the result is entirely yours.

### How can I customize Flux without editing code?

Open it on [cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) and describe the changes you want in plain English — the platform modifies the app and gives you a new, downloadable build.

### What powers Flux under the hood?

The app is built with Ruby on Rails. What you see in this repo is the full production source, demo data included. Highlights include search functionality.

### Can I use Flux in a commercial project?

Yes — it ships under the Apache-2.0 license, which permits commercial use, modification and redistribution. The full text is in [LICENSE](LICENSE).

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Flux on the marketplace](https://cenius.ai/marketplace/p/flux?ref=gh&utm_campaign=flux-rails) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
