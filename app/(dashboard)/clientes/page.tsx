import { Metadata } from "next";
import Link from "next/link";
import { Plus, Phone, ChevronRight } from "lucide-react";
import { ProgressBar } from "@/components/ui/ProgressBar";
import { formatDOP } from "@/lib/utils/currency";

export const metadata: Metadata = { title: "Clientes" };

const CLIENTS = [
  { id: "1", name: "Juan Perez",    phone: "809-111-2233", agentName: "Carlos Mendez",  totalBalance: 3666,  totalLoans: 1, progressPct: 33 },
  { id: "2", name: "Maria Santos",  phone: "809-444-5566", agentName: "Rosa Familia",    totalBalance: 2892,  totalLoans: 1, progressPct: 12 },
  { id: "3", name: "Pedro Gomez",   phone: "809-777-8899", agentName: null,              totalBalance: 11200, totalLoans: 1, progressPct: 0 },
  { id: "4", name: "Ana Ramirez",   phone: "809-222-3344", agentName: "Carlos Mendez",  totalBalance: 0,     totalLoans: 2, progressPct: 100 },
];

export default function ClientesPage() {
  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <div><h1 className="page-title">Clientes</h1><p className="page-subtitle">{CLIENTS.length} clientes registrados</p></div>
        <button className="btn-primary"><Plus size={16} />Nuevo Cliente</button>
      </div>
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
        {CLIENTS.map(c => (
          <Link key={c.id} href={`/clientes/${c.id}`}>
            <div className="card-hover group">
              <div className="flex items-start justify-between mb-4">
                <div className="flex items-center gap-3">
                  <div className="avatar avatar-md avatar-accent">{c.name[0]}</div>
                  <div><p className="font-black">{c.name}</p><div className="flex items-center gap-1 text-xs text-foreground-muted mt-0.5"><Phone size={11} />{c.phone}</div></div>
                </div>
                <ChevronRight size={16} className="text-foreground-muted group-hover:text-accent transition-colors mt-1" />
              </div>
              <div className="flex items-end justify-between mb-3">
                <div>
                  <p className="text-xs text-foreground-muted mb-0.5">Saldo pendiente</p>
                  <p className={`mono font-bold text-xl tabular ${c.totalBalance > 0 ? "text-accent" : "text-success"}`}>{formatDOP(c.totalBalance)}</p>
                </div>
                <div className="text-right"><p className="text-xs text-foreground-muted mb-0.5">Prestamos</p><p className="font-black text-lg">{c.totalLoans}</p></div>
              </div>
              <ProgressBar value={c.progressPct} showLabel />
              {c.agentName && <p className="text-xs text-foreground-muted mt-3">Agente: <span className="text-info font-semibold">{c.agentName}</span></p>}
            </div>
          </Link>
        ))}
      </div>
    </div>
  );
}
