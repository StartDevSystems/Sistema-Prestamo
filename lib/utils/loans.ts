import { addDays, addWeeks, addMonths, isAfter, parseISO } from "date-fns";
import type { Loan, Payment, LoanFrequency, LoanCalculations, LoanWithPayments, DashboardStats } from "@/lib/types";

export function calcLoanTotals(loan: Loan, payments: Payment[]): LoanCalculations {
  const totalToPay = loan.amount * (1 + loan.interestPct / 100);
  const totalPaid = payments.reduce((s, p) => s + p.amount, 0);
  const balance = Math.max(0, totalToPay - totalPaid);
  const progressPct = totalToPay > 0 ? Math.min(100, (totalPaid / totalToPay) * 100) : 0;
  const installmentAmount = loan.numPayments > 0 ? totalToPay / loan.numPayments : 0;
  const paymentsCount = payments.length;
  const paymentsRemaining = Math.max(0, loan.numPayments - paymentsCount);
  const nextPaymentDate = getNextPaymentDate(loan, payments);
  const isOverdue = loan.status === "active" && loan.frequency !== "libre" && nextPaymentDate ? isAfter(new Date(), nextPaymentDate) : false;
  return { totalToPay, totalPaid, balance, progressPct, installmentAmount, paymentsCount, paymentsRemaining, isOverdue, nextPaymentDate };
}

export function getNextPaymentDate(loan: Loan, payments: Payment[]): Date | null {
  if (loan.status !== "active" || loan.frequency === "libre") return null;
  const start = parseISO(loan.startDate);
  const n = payments.length;
  if (n >= loan.numPayments) return null;
  switch (loan.frequency as LoanFrequency) {
    case "semanal":    return addWeeks(start, n + 1);
    case "quincenal":  return addDays(start, (n + 1) * 15);
    case "mensual":    return addMonths(start, n + 1);
    default:           return null;
  }
}

export function calcInstallmentAmount(loan: Loan): number {
  if (loan.numPayments === 0) return 0;
  return (loan.amount * (1 + loan.interestPct / 100)) / loan.numPayments;
}

export function calcDashboardStats(loans: LoanWithPayments[], clientCount: number, agentCount: number): DashboardStats {
  const totalLent = loans.reduce((s, l) => s + l.amount, 0);
  const totalExpected = loans.reduce((s, l) => s + l.amount * (1 + l.interestPct / 100), 0);
  const totalCollected = loans.reduce((s, l) => s + l.payments.reduce((ps, p) => ps + p.amount, 0), 0);
  const totalBalance = totalExpected - totalCollected;
  const activeLoans = loans.filter(l => l.status === "active").length;
  const collectionRate = totalExpected > 0 ? (totalCollected / totalExpected) * 100 : 0;
  return { totalLent, totalExpected, totalCollected, totalBalance, activeLoans, totalClients: clientCount, totalAgents: agentCount, collectionRate };
}
