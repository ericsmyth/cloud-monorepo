import type { Project } from './schema';

// Record<...> makes TypeScript flag this if a status is added to the schema
// without a label here.
export const statusLabels: Record<Project['status'], string> = {
  'in-design': 'In design',
  'in-progress': 'In progress',
  live: 'Live',
};
