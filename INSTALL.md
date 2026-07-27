# Flux Installation Guide

## 1. Prerequisites

- **Ruby** version >= 3.3
- **Bundler** (`gem install bundler`)
- **SQLite3** (development) or **PostgreSQL** (production)
- **Git** (to clone the repository)

## 2. Get the code

Clone the repository:

```bash
git clone <repository-url>
cd flux
```

Or download and extract the source archive.

## 3. Install dependencies

Run Bundler to install all required gems:

```bash
bundle install
```

## 4. Set up environment variables

Copy the example environment file and edit it with your own values:

```bash
cp .env.example .env
```

Open `.env` and provide values for:
- `FONTS_DIR` (e.g., `public/fonts`)
- `FONT_FILE` (e.g., `Geist-Regular.woff2`)
- `FONT_URL` (optional, if using an external font)
- `SECRET` (a random string for session security)
- `SECRET_KEY_BASE` (a long random string for production; use `bin/rails secret` to generate one)

## 5. Database setup

Prepare the database (create, migrate, and seed):

```bash
bin/rails db:prepare
```

This will create the SQLite development database, run all migrations from `db/migrate/`, and load the demo data from `db/seeds.rb` (tech podcasts and episodes).

If you later need to run migrations separately:

```bash
bin/rails db:migrate
```

## 6. Start development server

Launch the Rails server with:

```bash
bin/rails server
```

The application will be available at `http://localhost:3000`.

## 7. Running tests

Execute the test suite:

```bash
bin/rails test
```

## 8. Production build

Precompile assets for production:

```bash
bin/rails assets:precompile
```

Make sure to set `RAILS_ENV=production` and configure `config/database.yml` for your production database (PostgreSQL). Run migrations on the production database before deploying.

## 9. Troubleshooting

- **Missing database** – Ensure SQLite3 is installed. The command `bin/rails db:prepare` will create the file `db/development.sqlite3`.
- **Port already in use** – Stop the existing server or use `bin/rails server -p 3001`.
- **Webpacker or importmap errors** – The project uses importmap-rails; no Node.js required. If you see JavaScript errors, check `config/importmap.rb` for correct pinning.
- **Bundler version conflict** – Run `gem install bundler -v <version>` if needed, or `bundle update`.
- **Tailwind CSS not generating** – Run `bin/rails tailwindcss:build` or ensure `tailwindcss-rails` is installed properly.