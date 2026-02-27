import { z } from 'zod';
export const agenteSchema = z.object({ name: z.string().min(1), commissionPct: z.number().min(0) });