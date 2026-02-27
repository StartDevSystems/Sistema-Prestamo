import { z } from 'zod';
export const clienteSchema = z.object({ name: z.string().min(1), phone: z.string().min(1) });