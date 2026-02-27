import { Metadata } from "next";
import { Wallet, Clock, CheckCircle, FileText, Users, UserCog } from "lucide-react";
import { StatCard } from "@/components/dashboard/StatCard";
import { ProgressBar } from "@/components/ui/ProgressBar";
import { StatusBadge, FrequencyBadge } from "@/components/ui/Badge";
import { formatDOP } from "@/lib/utils/currency";
import { formatDate } from "@/lib/utils/dates";
import type { LoanFrequency, LoanStatus } from "@/lib/types";

export const metadata: Metadata = { title: "Dashboard" };

const STATS = { totalLent: 95000, totalExpected: 107200, totalCollected: 42800, totalBalance: 64400, activeLoans: 8, totalClients: 12, totalAgents: 3, collectionRate: 39.9 };
const LOANS = [
  { id: "1", clientName: "Juan Perez",     amount: 5000,  frequency: "mensual"   as LoanFrequency, status: "active"    as LoanStatus, progressPct: 33,  balance: 3666 },
  { id: "2", clientName: "Maria Santos",   amount: 3000,  frequency: "quincenal" as LoanFrequency, status: "active"    as LoanStatus, progressPct: 12,  balance: 2892 },
  { id: "3", clientName: "Pedro Gomez",    amount: 10000, frequency: "semanal"   as LoanFrequency, status: "active"    as LoanStatus, progressPct: 0,   balance: 11200 },
  { id: "4", clientName: "Ana Ramirez",    amount: 8000,  frequency: "mensual"   as LoanFrequency, status: "completed" as LoanStatus, progressPct: 100, balance: 0 },
];
const PAYMENTS = [
  { id: "1", clientName: "Juan Perez",   amount: 916.67, date: "2025-03-01", note: "Pago mensual" },
  { id: "2", clientName: "Maria Santos", amount: 324,    date: "2025-02-28", note: "Primer pago" },
  { id: "3", clientName: "Ana Ramirez",  amount: 880,    date: "2025-02-25", note: "Cuota final" },
];

export default function DashboardPage() {
  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <div><h1 className="page-title">Dashboard</h1><p className="page-subtitle">Resumen general de tu operacion</p></div>
      </div>
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
        <StatCard label="Capital Prestado"   value={formatDOP(STATS.totalLent)}      icon={<Wallet size={20} />}       accentColor="info" />
        <StatCard label="Saldo Pendiente"    value={formatDOP(STATS.totalBalance)}    icon={<Clock size={20} />}        accentColor="accent" />
        <StatCard label="Total Cobrado"      value={formatDOP(STATS.totalCollected)}  icon={<CheckCircle size={20} />}  accentColor="success" />
        <StatCard label="Prestamos Activos"  value={String(STATS.activeLoans)}        icon={<FileText size={20} />}     accentColor="danger" />
      </div>
      <div className="grid grid-cols-3 gap-4 mb-8">
        <div className="card flex items-center gap-4"><div className="avatar avatar-md avatar-info"><Users size={18} /></div><div><div className="text-2xl font-black tabular">{STATS.totalClients}</div><div className="stat-label">Clientes</div></div></div>
        <div className="card flex items-center gap-4"><div className="avatar avatar-md avatar-accent"><UserCog size={18} /></div><div><div className="text-2xl font-black tabular">{STATS.totalAgents}</div><div className="stat-label">Agentes</div></div></div>
        <div className="card flex items-center gap-4"><div className="avatar avatar-md avatar-success"><CheckCircle size={18} /></div><div><div className="text-2xl font-black tabular text-success">{STATS.collectionRate.toFixed(1)}%</div><div className="stat-label">Tasa de Cobro</div></div></div>
      </div>
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div className="card">
          <h3 className="font-black text-base mb-5">Progreso de Prestamos</h3>
          <div className="space-y-5">
            {LOANS.map(l => (
              <div key={l.id}>
                <div className="flex items-center justify-between mb-2">
                  <div className="flex items-center gap-2"><span className="font-bold text-sm">{l.clientName}</span><FrequencyBadge frequency={l.frequency} /></div>
                  <div className="flex items-center gap-2"><StatusBadge status={l.status} /><span className="mono text-sm text-accent tabular">{formatDOP(l.balance)}</span></div>
                </div>
                <ProgressBar value={l.progressPct} showLabel />
              </div>
            ))}
          </div>
        </div>
        <div className="card">
          <h3 className="font-black text-base mb-5">Ultimos Pagos</h3>
          <div className="space-y-1">
            {PAYMENTS.map(p => (
              <div key={p.id} className="flex items-center justify-between py-3 border-b border-border/40 last:border-0">
                <div><p className="font-bold text-sm">{p.clientName}</p><p className="text-xs text-foreground-muted">{formatDate(p.date)} · {p.note}</p></div>
                <span className="mono text-success font-bold tabular">+{formatDOP(p.amount)}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
