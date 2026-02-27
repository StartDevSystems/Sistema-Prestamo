import { z } from 'zod';
export const prestamoSchema = z.object({ amount: z.number().min(1), interestPct: z.number() });