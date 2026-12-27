import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';

// Long-form project text. Each file name must match a project slug in the
// config file, which still holds the title, summary, status and tags.
const projects = defineCollection({
  loader: glob({ pattern: '*.md', base: './src/content/projects' }),
});

export const collections = { projects };
