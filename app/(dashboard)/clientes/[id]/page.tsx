import { Metadata } from "next";
import Link from "next/link";
import { ArrowLeft, Plus, Phone, MapPin } from "lucide-react";
import { StatusBadge, FrequencyBadge } from "@/components/ui/Badge";
import { ProgressBar } from "@/components/ui/ProgressBar";
import { formatDOP } from "@/lib/utils/currency";
import { formatDate } from "@/lib/utils/dates";
import type { LoanFrequency, LoanStatus } from "@/lib/types";

export const metadata: Metadata = { title: "Detalle Cliente" };

const CLIENT = {
  id: "1", name: "Juan Perez", phone: "809-111-2233",
  address: "Calle 5 #34, Santo Domingo Norte", agentName: "Carlos Mendez",
  loans: [{
    id: "L1", amount: 5000, interestPct: 10, totalToPay: 5500, totalPaid: 1833.34,
    balance: 3666.66, progressPct: 33, frequency: "mensual" as LoanFrequency,
    numPayments: 6, startDate: "2025-01-01", status: "active" as LoanStatus,
    installmentAmount: 916.67, paymentsCount: 2, paymentsRemaining: 4,
    payments: [
      { id: "P1", date: "2025-02-01", amount: 916.67, note: "Pago 1" },
      { id: "P2", date: "2025-03-01", amount: 916.67, note: "Pago 2" },
    ],
  }],
};

export default function ClienteDetailPage() {
  const client = CLIENT;
  return (
    <div className="animate-fade-in">
      <Link href="/clientes" className="inline-flex items-center gap-2 text-sm text-foreground-muted hover:text-foreground mb-6 transition-colors">
        <ArrowLeft size={15} />Volver a Clientes
      </Link>
      <div className="card mb-6">
        <div className="flex items-start justify-between">
          <div className="flex items-center gap-4">
            <div className="avatar avatar-lg avatar-accent text-2xl">{client.name[0]}</div>
            <div>
              <h1 className="text-2xl font-black mb-1">{client.name}</h1>
              <div className="flex flex-wrap gap-4 text-sm text-foreground-muted">
                <span className="flex items-center gap-1.5"><Phone size={13} />{client.phone}</span>
                {client.address && <span className="flex items-center gap-1.5"><MapPin size={13} />{client.address}</span>}
              </div>
              {client.agentName && <p className="text-xs text-info font-semibold mt-2">Agente: {client.agentName}</p>}
            </div>
          </div>
          <button className="btn-primary"><Plus size={15} />Nuevo Prestamo</button>
        </div>
      </div>
      {client.loans.map(loan => (
        <div key={loan.id} className="card">
          <div className="flex items-start justify-between mb-5">
            <div>
              <div className="flex items-center gap-2 mb-1">
                <span className="mono text-2xl font-bold text-accent tabular">{formatDOP(loan.amount)}</span>
                <span className="badge badge-info">{loan.interestPct}% interes</span>
                <FrequencyBadge frequency={loan.frequency} />
                <StatusBadge status={loan.status} />
              </div>
              <p className="text-xs text-foreground-muted">Desde {formatDate(loan.startDate)} · {loan.numPayments} cuotas de <span className="mono font-bold text-foreground">{formatDOP(loan.installmentAmount)}</span></p>
            </div>
            <button className="btn-primary btn-sm"><Plus size={14} />Registrar Pago</button>
          </div>
          <div className="grid grid-cols-3 gap-3 mb-5">
            {[["Total a Pagar", formatDOP(loan.totalToPay), "text-foreground"], ["Pagado", formatDOP(loan.totalPaid), "text-success"], ["Saldo Pendiente", formatDOP(loan.balance), loan.balance > 0 ? "text-accent" : "text-success"]].map(([l, v, c]) => (
              <div key={l as string} className="bg-bg-tertiary rounded-xl p-3">
                <p className="text-xs text-foreground-muted mb-1">{l as string}</p>
                <p className={`mono font-bold text-base tabular ${c as string}`}>{v as string}</p>
              </div>
            ))}
          </div>
          <ProgressBar value={loan.progressPct} showLabel size="md" className="mb-5" color={loan.progressPct >= 100 ? "success" : "accent"} />
          <p className="text-xs text-foreground-muted mb-4">{loan.paymentsCount} pagos realizados · {loan.paymentsRemaining} pagos restantes</p>
          {loan.payments.length > 0 && (
            <div>
              <p className="section-title">Historial de Pagos</p>
              <table className="data-table">
                <thead><tr><th>Fecha</th><th>Monto</th><th>Nota</th></tr></thead>
                <tbody>
                  {loan.payments.map(p => (
                    <tr key={p.id}>
                      <td className="text-foreground-muted">{formatDate(p.date)}</td>
                      <td><span className="mono font-bold text-success tabular">+{formatDOP(p.amount)}</span></td>
                      <td className="text-foreground-muted text-sm">{p.note}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      ))}
    </div>
  );
}
