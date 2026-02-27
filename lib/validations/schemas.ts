import { z } from "zod";

export const createClientSchema = z.object({
  name: z.string().min(2, "Minimo 2 caracteres").max(100),
  phone: z.string().min(7, "Telefono invalido").max(20),
  address: z.string().max(200).optional(),
  notes: z.string().max(500).optional(),
  agentId: z.string().uuid().optional().nullable(),
});

export const createAgentSchema = z.object({
  name: z.string().min(2, "Minimo 2 caracteres").max(100),
  phone: z.string().min(7, "Telefono invalido").max(20),
  commissionPct: z.number().min(0).max(100, "Maximo 100%"),
});

export const createLoanSchema = z.object({
  clientId: z.string().uuid("Cliente invalido"),
  amount: z.number().min(1, "Monto requerido").max(10_000_000),
  interestPct: z.number().min(0).max(1000),
  startDate: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, "Fecha invalida"),
  frequency: z.enum(["semanal", "quincenal", "mensual", "libre"]),
  numPayments: z.number().int().min(1).max(360),
});

export const createPaymentSchema = z.object({
  loanId: z.string().uuid("Prestamo invalido"),
  amount: z.number().min(0.01, "Monto requerido"),
  date: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, "Fecha invalida"),
  note: z.string().max(300).optional(),
});

export type CreateClientInput = z.infer<typeof createClientSchema>;
export type CreateAgentInput = z.infer<typeof createAgentSchema>;
export type CreateLoanInput = z.infer<typeof createLoanSchema>;
export type CreatePaymentInput = z.infer<typeof createPaymentSchema>;
