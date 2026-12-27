import { z } from 'astro/zod';

// Everything in this config is published on the site. Never put secrets in it.
// strictObject rejects unknown keys, which catches typos and stray values.

const text = z.string().trim().min(1, 'must not be empty');
const httpsUrl = z.url({ protocol: /^https$/, error: 'must be an https:// URL' });

const projectSchema = z.strictObject({
  slug: z
    .string()
    .regex(/^[a-z0-9]+(-[a-z0-9]+)*$/, 'must be lowercase words joined by hyphens'),
  title: text,
  summary: text,
  status: z.enum(['in-design', 'in-progress', 'live']),
  tags: z.array(text).default([]),
});

export const configSchema = z.strictObject({
  site: z.strictObject({
    url: httpsUrl,
    title: text,
    description: text,
    accentColor: z.string().regex(/^#[0-9a-f]{6}$/i, 'must be a hex color like #0f766e'),
  }),
  person: z.strictObject({
    name: text,
    headline: text,
    bio: text,
    location: text.optional(),
    email: z.email('must be a valid email address'),
  }),
  links: z.strictObject({
    github: httpsUrl,
    linkedin: httpsUrl,
    repo: httpsUrl.optional(),
  }),
  skills: z.array(z.strictObject({ group: text, items: z.array(text).min(1) })).min(1),
  projects: z
    .array(projectSchema)
    .min(1)
    .refine((projects) => new Set(projects.map((p) => p.slug)).size === projects.length, {
      message: 'each project needs a unique slug',
    }),
});

export type PortfolioConfig = z.infer<typeof configSchema>;
export type Project = PortfolioConfig['projects'][number];

/** List the personal fields that still hold the example file's text. */
export function findPlaceholders(config: PortfolioConfig, example: PortfolioConfig): string[] {
  // accentColor, skills and projects are left out: keeping those is fine.
  const personalFields = ({ site, person, links }: PortfolioConfig): Record<string, unknown> => ({
    'site.url': site.url,
    'site.title': site.title,
    'site.description': site.description,
    'person.name': person.name,
    'person.headline': person.headline,
    'person.bio': person.bio,
    'person.location': person.location,
    'person.email': person.email,
    'links.github': links.github,
    'links.linkedin': links.linkedin,
    'links.repo': links.repo,
  });

  const exampleFields = personalFields(example);
  return Object.entries(personalFields(config))
    .filter(([field, value]) => value !== undefined && value === exampleFields[field])
    .map(([field]) => field);
}

/** Validate raw JSON text, or stop the build with a list of every problem. */
export function parseConfig(json: string, source: string): PortfolioConfig {
  let raw: unknown;
  try {
    raw = JSON.parse(json);
  } catch (error) {
    throw new Error(`${source} is not valid JSON: ${(error as Error).message}`);
  }

  const result = configSchema.safeParse(raw);
  if (result.success) return result.data;

  const problems = result.error.issues.map(
    (issue) => `  - ${issue.path.join('.') || '(top level)'}: ${issue.message}`,
  );
  throw new Error(`Invalid portfolio config in ${source}\n${problems.join('\n')}`);
}
