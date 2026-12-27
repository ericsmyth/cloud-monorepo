// '@portfolio-config' is an alias set in astro.config.ts, so TypeScript can't
// find it on disk. '?raw' makes Vite import the file as plain text.
declare module '@portfolio-config?raw' {
  const json: string;
  export default json;
}
