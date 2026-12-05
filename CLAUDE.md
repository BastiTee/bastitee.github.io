# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is Basti Tee's personal homepage: a static site with no build step, no dependencies, and no
framework. Plain HTML/CSS/JS files served directly. The site is hosted via GitHub Pages from this repo.

## Running locally

```bash
./serve.sh
```

Opens `http://localhost:8042` and serves the directory with Python's built-in HTTP server
(`python -m http.server 8042`). There is no build, lint, or test tooling in this repo.

## Publishing

```bash
./push.sh                  # commit message "Website"
MSG="Something" ./push.sh  # custom commit message
```

Commits all changes and rewrites history to a single commit, then force-pushes `main`. The repo
intentionally keeps only one commit; don't run it unless asked.

## Structure

- `index.html` — the homepage. A simple nav linking out to other standalone web apps
  (hosted in separate repos under `bastitee.github.io`) plus local sub-pages under `hodgepodge/`.
- `hodgepodge/` — a catch-all for small, self-contained single-page tools. Each subdirectory is
  one independent HTML page (inline `<style>` and `<script>`, no build step) linked from
  `index.html`. Add new mini-tools here following the same pattern: one folder per tool, one
  `index.html`. Libraries come from `res/lib/` via an import map (e.g. `merge-forms` maps
  `three` to `/res/lib/three-0.187.0/three.module.js`).
- `res/` — shared assets: avatar and favicon, `fonts/` (self-hosted woff2 files plus their
  license; `index.html` declares the `@font-face` rules inline), and `lib/` (vendored JS
  libraries, one folder per library named `<name>-<version>`, with the library's LICENSE).

## Rule: no third-party requests (GDPR)

Pages must not make any request to a host other than this GitHub Pages site: no CDNs (jsDelivr,
unpkg, cdnjs, …), no Google/Bunny/other web fonts, no analytics, no embeds. Every visitor request
to a third party transmits their IP address, which is a GDPR issue in Germany.

- Download every JS library and font into `res/lib/` or `res/fonts/` and reference it with a
  root-relative path (`/res/...`). Pin the version in the folder name and keep the license file.
- Ship only what is used: for fonts, only the weights and `latin`/`latin-ext` subsets in woff2;
  for libraries, the files actually imported (check their relative imports, e.g. three.js's
  `three.module.js` imports `./three.core.js`).
- Plain outbound links (`<a href>`) are fine; they send nothing until clicked.
