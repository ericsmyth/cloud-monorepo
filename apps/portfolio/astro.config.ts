import { existsSync, readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import tailwindcss from '@tailwindcss/vite';
import { defineConfig } from 'astro/config';
import { findPlaceholders, parseConfig } from './src/config/schema.ts';

const repoRoot = fileURLToPath(new URL('../../', import.meta.url));
const exampleFile = resolve(repoRoot, 'config/portfolio/config.example.json');

/**
 * Pick the config file to build from:
 *   1. PORTFOLIO_CONFIG, if set (relative paths start at the repo root)
 *   2. config/portfolio/prod/config.json, your real values (ignored by Git)
 *   3. config/portfolio/config.example.json, so a fresh clone still runs
 */
function findConfigFile(): string {
  const override = process.env.PORTFOLIO_CONFIG;
  if (override) {
    const file = resolve(repoRoot, override);
    if (!existsSync(file)) {
      throw new Error(`PORTFOLIO_CONFIG points to a missing file: ${file}`);
    }
    return file;
  }

  const real = resolve(repoRoot, 'config/portfolio/prod/config.json');
  if (existsSync(real)) return real;

  console.warn('[portfolio] No real config found, using the example values.');
  return exampleFile;
}

const loadConfig = (file: string) => parseConfig(readFileSync(file, 'utf8'), file);

const configFile = findConfigFile();
const config = loadConfig(configFile);

if (configFile !== exampleFile) {
  const placeholders = findPlaceholders(config, loadConfig(exampleFile));
  if (placeholders.length > 0) {
    console.warn(`[portfolio] Still using example text for: ${placeholders.join(', ')}`);
  }
}

// https://astro.build/config
export default defineConfig({
  site: config.site.url,
  // Each page is built as folder/index.html, so its address ends in a slash.
  // This makes the dev server reject links that leave the slash off.
  trailingSlash: 'always',
  vite: {
    plugins: [tailwindcss()],
    resolve: {
      // Lets src/config/index.ts import whichever file was picked above.
      // A pattern, because a plain string wouldn't match the "?raw" suffix.
      alias: [{ find: /^@portfolio-config(?=\?|$)/, replacement: configFile }],
    },
  },
});
