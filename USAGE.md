# Flux Usage Guide

Once the server is running at `http://localhost:3000`, you can interact with the platform through its web interface.

## Homepage – Episode List

The main page displays a list of recent episodes from all podcasts. Each card shows the episode title, podcast name, description, and length.

```bash
curl http://localhost:3000/episodes
```

Click any episode title to see its full details.

## Episode Detail Page

View detailed information about a specific episode, including show notes and a link to the podcast page.

```bash
curl http://localhost:3000/episodes/1
```

Replace `1` with the actual episode ID.

## Podcast Page

Each podcast has a dedicated page that lists all its episodes.

```bash
curl http://localhost:3000/podcasts/1
```

## Search

Find episodes by keyword using the search bar (or directly navigate to the search page).

```bash
curl http://localhost:3000/search?q=security
```

## About Page

Learn more about the Flux platform.

```bash
curl http://localhost:3000/about
```

## Theme Toggle

A dark/light theme switch is available in the interface (powered by the `theme_controller.js` Stimulus controller). It changes the color scheme across the entire application.