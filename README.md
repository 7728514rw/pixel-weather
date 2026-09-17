# Pixel Weather

A daily weather app in a 16-bit pixel-art style. Melbourne by default, but it works for any city on Earth.

![Pixel Weather — Melbourne at night](docs/screenshot.png)

## What it shows

- **Live pixel scene** — a skyline under a sky that shifts through dawn, day, dusk and night on the city's own clock. Stars and lit windows after dark, drifting clouds, animated rain, snow, fog and lightning to match the current conditions. Melbourne gets its real skyline (Eureka, the Arts Centre spire, Flinders St, a W-class tram); every other city gets a skyline generated from its name.
- **Right now** — temperature, condition, feels-like, hi/lo, rain chance and amount, wind with compass direction and gusts, UV index (now and today's max, with the standard low → extreme scale), humidity, sunrise and sunset.
- **Today's loadout** — umbrella, sunscreen and jacket icons light up when you'll want them.
- **Seasons in one day** — a meter rating today's temperature swing and weather variety.
- **Next 24 hours** and a **7-day forecast** with temperature-range bars.

Weather comes from [Open-Meteo](https://open-meteo.com) (free, no API key). The page caches the last result so it opens instantly and still shows something offline, and refreshes itself every 15 minutes.

## Any city, any units

Click the city name to search. Pick a result and the clock, sunrise/sunset, sky and skyline all switch to that place. Units toggle between °C · km/h · mm and °F · mph · in (US locations default to imperial).

![Searching for a city](docs/screenshot-search.png)

## Running it

**As a Mac app** — `index.html` is wrapped in a small native Swift/WebKit shell:

```sh
./build-app.sh        # needs Xcode or the Command Line Tools
open "Pixel Weather.app"
```

The build produces a universal (Apple Silicon + Intel) app, ad-hoc signed. Drag it to `/Applications` or the Dock. Since it isn't notarised, the first launch on another Mac may need a right-click → Open.

**In a browser** — just open `index.html`. It's a single self-contained file; the only network calls are to Open-Meteo and Google Fonts.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app: styles, pixel sprites, scene renderer, data layer |
| `app/main.swift` | Native macOS shell (window, menus, WebKit view) |
| `build-app.sh` | Compiles the shell and assembles `Pixel Weather.app` |
| `make-icon.py` | Renders the pixel-sun app icon (pure Python, no dependencies) |
| `icon.icns` | The app icon |
