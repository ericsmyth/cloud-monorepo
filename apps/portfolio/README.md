# Portfolio

A static portfolio site built with Astro, TypeScript and Tailwind CSS. Personal details come from one config file, so you can make it yours without editing components.

## Quick start

You need Node 22.23.4 or newer. From the repository root:

```sh
npm --prefix ./apps/portfolio install
npm --prefix ./apps/portfolio run dev
```

Open `http://localhost:4321`. Without a config of your own, the site shows the example values.

## Make it yours

1. Copy the example config. Git ignores the copy.

   ```sh
   mkdir -p config/portfolio/prod
   cp config/portfolio/config.example.json config/portfolio/prod/config.json
   ```

2. Replace the example values in `config/portfolio/prod/config.json`.
3. Replace the project write-ups in `apps/portfolio/src/content/projects/`.
4. Review `src/pages/how-this-site-is-built.astro`, which describes this repo's setup.

**Everything in the config is published. Never put secrets in it.**

## Config reference

| Field | Required | Notes |
| :---- | :------- | :---- |
| `site.url` | Yes | Public `https://` address. Restart the dev server after changing it. |
| `site.title`, `site.description` | Yes | Browser tab, search results and link previews |
| `site.accentColor` | Yes | Six-digit hex color, such as `#0f766e` |
| `person.name`, `headline`, `bio`, `email` | Yes | Shown on the home page |
| `person.location` | No | Shown under Contact |
| `links.github`, `links.linkedin` | Yes | `https://` addresses |
| `links.repo` | No | Adds a source code link to "How this site is built" |
| `skills` | Yes | At least one group, each with a name and items |
| `projects` | Yes | At least one project (see below) |

The rules live in `src/config/schema.ts`. The build stops and lists every problem if a value is missing or malformed, or if a field isn't recognized. It only warns about personal details that still match the example.

### Which config file is used

1. The file named by `PORTFOLIO_CONFIG`, if set. Relative paths start at the repository root.
2. `config/portfolio/prod/config.json`
3. `config/portfolio/config.example.json`

If `PORTFOLIO_CONFIG` names a missing file, the build fails instead of falling back.

## Add a project

1. Add an entry to `projects` in your config with a `slug`, `title`, `summary` and `status`. `tags` are optional. `status` is `in-design`, `in-progress` or `live`.
2. For a longer write-up, add `src/content/projects/<slug>.md`. Without it, the page shows only the summary and tags.

The card and the page at `/projects/<slug>/` are created for you.

## Commands

Run these from the repository root:

| Command | What it does |
| :------ | :----------- |
| `npm --prefix ./apps/portfolio run dev` | Start the dev server with live updates |
| `npm --prefix ./apps/portfolio run check` | Check types |
| `npm --prefix ./apps/portfolio run build` | Check types, then build into `apps/portfolio/dist/` |
| `npm --prefix ./apps/portfolio run preview` | Serve the last build locally |

## Structure

```text
apps/portfolio/
├── astro.config.ts      # Picks and checks the config file
├── public/              # Files copied as they are
└── src/
    ├── components/
    │   ├── sections/    # Home page sections
    │   └── ui/          # Shared pieces such as cards and tags
    ├── config/          # Config rules and typed access
    ├── content/projects/ # Project write-ups in Markdown
    ├── layouts/
    ├── pages/           # One file per address
    └── styles/
```
