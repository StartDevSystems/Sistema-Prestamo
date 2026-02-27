export type LoanFrequency = "semanal" | "quincenal" | "mensual" | "libre";
export type LoanStatus = "active" | "completed" | "defaulted";

export interface Agent {
  id: string; name: string; phone: string; commissionPct: number;
  userId: string; createdAt: string; updatedAt: string;
}
export interface Client {
  id: string; name: string; phone: string; address?: string | null;
  notes?: string | null; agentId?: string | null; userId: string;
  createdAt: string; updatedAt: string;
}
export interface Loan {
  id: string; amount: number; interestPct: number; startDate: string;
  frequency: LoanFrequency; numPayments: number; status: LoanStatus;
  clientId: string; createdAt: string; updatedAt: string;
}
export interface Payment {
  id: string; amount: number; date: string; note?: string | null;
  loanId: string; createdAt: string;
}
export interface ClientWithRelations extends Client {
  agent?: Agent | null;
  loans: LoanWithPayments[];
}
export interface LoanWithPayments extends Loan {
  payments: Payment[];
  client?: Client;
}
export interface AgentWithClients extends Agent {
  clients: Client[];
}
export interface LoanCalculations {
  totalToPay: number; totalPaid: number; balance: number;
  progressPct: number; installmentAmount: number; paymentsCount: number;
  paymentsRemaining: number; isOverdue: boolean; nextPaymentDate: Date | null;
}
export interface LoanWithCalculations extends LoanWithPayments {
  calculations: LoanCalculations;
}
export interface AgentStats {
  clientCount: number; totalManaged: number; totalExpected: number;
  totalCollected: number; commissionEarned: number; activeLoans: number;
}
export interface DashboardStats {
  totalLent: number; totalExpected: number; totalCollected: number;
  totalBalance: number; activeLoans: number; totalClients: number;
  totalAgents: number; collectionRate: number;
}
export type ToastType = "success" | "error" | "warning" | "info";
export interface Toast { id: string; type: ToastType; message: string; duration?: number; }

export const FREQUENCY_LABELS: Record<LoanFrequency, string> = {
  semanal: "Semanal", quincenal: "Quincenal", mensual: "Mensual", libre: "Pago Libre",
};
export const STATUS_LABELS: Record<LoanStatus, string> = {
  active: "Activo", completed: "Completado", defaulted: "En Mora",
};
