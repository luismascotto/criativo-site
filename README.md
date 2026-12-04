# criativo-site

Website and visual identity repository for **crIAtivo**, a creative hub: AI concierge/mentoring, and Drum and Bass.

The name joins "criativo" (Portuguese for "creative") with **IA** (inteligência artificial). Domain: [criativo.work](https://criativo.work).

## Preview

Open `index.html` in a browser (static, no build). Hero uses `assets/banners/banner-purple-neural-wave.jpg`.

## Pack for Cloudflare Pages

Zip only what the site needs (`index.html` at the archive root, plus assets it references). Logo concepts, `.git`, README stay out.

```bash
bash pack.sh
```

Writes `dist/criativo-work.zip`. In Cloudflare: Workers & Pages → Create → Pages → Upload assets, drop that zip. Do not zip the parent folder — `index.html` has to sit at the root of the archive, or Pages serves a 404.

## Assets

Early logo and banner concepts live in `assets/`:

- `assets/logos/` — logo concepts (neon waveform, vinyl emblem, terminal) and a site logo
- `assets/banners/` — horizontal banners (purple neural wave, orange sequencer)
