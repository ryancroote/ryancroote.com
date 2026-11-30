# ryancroote.com

Personal site, built with [Zola](https://www.getzola.org/).

## Run it

```sh
brew install zola
zola serve        # http://127.0.0.1:1111, reloads on save
zola build        # outputs the site to public/
```

## Deploy (Cloudflare Pages)

### Option A — automatic, from GitHub (recommended)

1. Push this folder to a GitHub repo.
2. In Cloudflare: **Workers & Pages → Create → Pages → Connect to Git**, and pick the repo.
3. Build settings:

   | Setting | Value |
   |---|---|
   | Framework preset | Zola |
   | Production branch | `main` |
   | Build command | `bash build.sh` |
   | Build output directory | `public` |
   | Environment variable | `ZOLA_VERSION` = `0.22.1` |

4. Save and deploy. Every push to `main` goes live; other branches get a preview URL.

### Option B — from your Mac

```sh
npx wrangler login      # first time only
bash deploy.sh          # builds and uploads to the ryancroote-com project
```

### Custom domain

In the Pages project: **Custom domains → Set up a custom domain → `ryancroote.com`** (and `www.ryancroote.com` if you want it).

Security headers and caching live in `static/_headers`.

## Where things live

| What | File |
|---|---|
| Greeting, intro, About text | `content/_index.md` |
| Projects (one file each, ordered by `weight`) | `content/projects/*.md` |
| Email, GitHub, LinkedIn, location | `config.toml` → `[extra]` |
| Colors, type, spacing | `static/style.css` (variables at the top) |
| Page layouts | `templates/` |
| Résumé | `static/resume.pdf` |

## Adding a project

Create `content/projects/my-project.md`:

```toml
+++
title = "My Project"
description = "One line shown in the project list."
weight = 6

[extra]
summary = "Subtitle on the project page."    # optional
role = "Your role"                          # optional
built_with = "Rust, PostgreSQL"             # optional
stat = "−94%"                               # optional headline number
stat_label = "what the number means"        # optional
links = [{ label = "GitHub", url = "https://…" }]  # optional
+++

## The problem
…
```
