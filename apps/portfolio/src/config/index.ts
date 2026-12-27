import json from '@portfolio-config?raw';
import { parseConfig } from './schema';

/** The validated site config. Pages and components import this, never the JSON. */
export const config = parseConfig(json, 'the portfolio config file');
