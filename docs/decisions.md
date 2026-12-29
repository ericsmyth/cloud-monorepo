# Decisions

The main technical choices in this repo, why I made them, and what each one costs.

## One repo for everything

**Choice:** Keep the sites, infrastructure and AI projects together.

**Why:** The projects build on each other. One Terraform module will host both sites, and the data pipeline will feed the GraphRAG platform.

**Cost:** Each app needs its own workflow and path filters, so that changing one doesn't deploy another.

## Astro for the portfolio

**Choice:** Astro, with React added only for the interactive demos. I also considered Next.js.

**Why:** Most pages are static, and Astro sends no JavaScript unless a page needs it. The LLC site already uses Astro, so there is one framework to maintain.

**Cost:** The apps are on different major versions for now: Astro 7 for the portfolio and Astro 6 for the LLC site.

## Portfolio config is read at build time

**Choice:** Check the config and write it into the HTML during the build. The LLC site loads its config in the browser instead.

**Why:** Search engines and link previews see the real content, and a mistake stops the build before it reaches visitors.

**Cost:** Changing any text means rebuilding and deploying.

## Short facts in config, long text in Markdown

**Choice:** Titles, summaries and tags live in the JSON config. Project write-ups are Markdown files.

**Why:** Paragraphs are hard to edit in JSON, and Markdown gives readable diffs.

**Cost:** A project can span two files, matched by its `slug`.

## Demos run on sample data

**Choice:** Run the project demos in the browser on sample data, clearly labeled, with the real code in the repo.

**Why:** Managed Airflow and Neptune are billed even when idle, which is hard to justify for a portfolio.

**Cost:** Visitors see a simulation, not a live system.

## A private bucket behind CloudFront

**Choice:** Block public access to S3 and let only CloudFront read it, using Origin Access Control.

**Why:** Visitors can't bypass HTTPS or the cache, and no bucket is ever public.

**Cost:** S3's website features, such as finding `index.html` in a folder, aren't available. Sub-pages need a CloudFront function.

## Short-lived AWS credentials for the portfolio

**Choice:** Have GitHub Actions request temporary AWS credentials through OIDC.

**Why:** There is no long-lived key to store, leak or rotate.

**Cost:** It needs an identity provider (`github-oidc-provider`) and a per-site role (`github-oidc-deploy`). The portfolio role only accepts jobs from this repo that run in the `portfolio` GitHub environment, and can only upload to the portfolio bucket and clear its cache. The LLC site still uses stored access keys and could move over later by calling `github-oidc-deploy` a second time. Each site has its own GitHub Actions workflow, so a change to one does not deploy the other. Shared steps live in a reusable workflow.
