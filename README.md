# Court Colour Study — GreenSet surface options (Loiret 45)

A single static page comparing eleven two-tone GreenSet resurfacing options on the
same indoor tennis court. Each option shows the photo render plus a top-down court
schematic filled with the two colours (playing surface + run-off surround).

It's a plain static site — one `index.html`, no build step, no framework.

## 1. Add the renders (one time)

The photo renders aren't checked in, because their source links are **time-limited**.
Fetch them into `images/` from a machine with internet:

```bash
bash download-images.sh
```

This writes `images/original.jpg` and `images/01.png … 11.png`.

> Windows: run it from **Git Bash**, or download each file manually into `images/`
> using the URLs inside `download-images.sh`.
>
> If a link has expired, ask Claude to regenerate that render, paste the new URL
> into `download-images.sh`, and re-run.

The page still deploys and looks intentional without the photos — each tile falls
back to its colour schematic and shows a small "render pending" tag.

## 2. Deploy to Vercel

**Option A — Vercel CLI (fastest):**

```bash
npm i -g vercel      # if you don't have it
vercel               # preview deploy, follow the prompts
vercel --prod        # promote to production
```

Accept the defaults — Vercel detects a static site automatically (no framework,
no build command, output = project root).

**Option B — Git import (dashboard):**

1. Push this folder to a GitHub/GitLab/Bitbucket repo.
2. In the Vercel dashboard: **Add New → Project → Import** the repo.
3. Framework preset: **Other**. Leave build & output settings empty. **Deploy.**

## Files

```
index.html          the whole site (HTML + CSS + JS inline)
vercel.json         static config + long cache on /images
download-images.sh  fetches the renders into images/
images/             render files live here (added by the script)
```

## Editing colours

All combinations live in the `items` array near the bottom of `index.html`:
`{ file, court:[name,hex], surround:[name,hex] }`. Add, remove, or reorder entries
there and the grid, schematics, and hero update themselves.
