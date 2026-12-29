# Cloud Monorepo

My working repo for AI platform and cloud infrastructure projects: static sites, the Terraform that hosts them, and the AI projects I'm designing next.

## What's here

| Project | What it is | Status |
| :------ | :--------- | :----- |
| [Portfolio](apps/portfolio/README.md) | Astro site generated from one validated config file | Site built, hosting next |
| AI data pipeline | Airflow pipeline that prepares documents for AI applications | [In design](apps/portfolio/src/content/projects/ai-data-pipeline.md) |
| GraphRAG knowledge platform | Question answering over a knowledge graph, planned on Amazon Neptune | [In design](apps/portfolio/src/content/projects/graphrag-platform.md) |
| [LLC site](apps/llc-site/README.md) | Astro business site on S3 and CloudFront | Live |
| [AWS infrastructure](infra/aws/README.md) | Reusable Terraform modules for static sites and mail DNS | In use |

## Where to start

- [Architecture](docs/architecture.md): how the pieces fit together
- [Decisions](docs/decisions.md): what I chose, why, and what it costs
- [Deployment](docs/deployment.md): how a change reaches production

## Repository layout

```text
cloud-monorepo/
├── .github/workflows/   # Deploy pipelines
├── apps/
│   ├── llc-site/
│   └── portfolio/
├── config/              # Example config per app (real values are ignored by Git)
├── docs/
├── infra/aws/
│   ├── envs/prod/       # Production environment
│   └── modules/         # static-site, mail-dns
└── scripts/             # Config helpers for the LLC site
```

## Run the portfolio locally

You need Node 22.23.4 or newer. From the repository root:

```sh
npm --prefix ./apps/portfolio install
npm --prefix ./apps/portfolio run dev
```

It starts with example content. The [portfolio README](apps/portfolio/README.md) explains how to add your own.

## Deploy

The LLC site and the portfolio each have their own GitHub Actions workflow. Shared build and upload steps live in a reusable workflow. Details are in [docs/deployment.md](docs/deployment.md).

## Config and secrets

Everything under `config/` is ignored by Git except `*.example.json` files. Terraform variable files and state are ignored too. Site config is published with the site, so it should never contain secrets.
