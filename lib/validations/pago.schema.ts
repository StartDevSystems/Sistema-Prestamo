import { z } from 'zod';
export const pagoSchema = z.object({ amount: z.number().min(1) });