import { Metadata } from "next";
import { Plus, Phone, Users, Wallet, TrendingUp } from "lucide-react";
import { formatDOP, formatPct } from "@/lib/utils/currency";

export const metadata: Metadata = { title: "Agentes" };

const AGENTS = [
  { id: "1", name: "Carlos Mendez",      phone: "809-555-0101", commissionPct: 5, clientCount: 3, totalManaged: 18000, totalCollected: 12400, commissionEarned: 900 },
  { id: "2", name: "Rosa Familia",        phone: "809-555-0202", commissionPct: 4, clientCount: 2, totalManaged: 9500,  totalCollected: 4200,  commissionEarned: 380 },
  { id: "3", name: "Miguel Angel Reyes", phone: "809-555-0303", commissionPct: 5, clientCount: 1, totalManaged: 5000,  totalCollected: 0,     commissionEarned: 250 },
];

export default function AgentesPage() {
  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <div><h1 className="page-title">Agentes</h1><p className="page-subtitle">Tu equipo de cobranza · {AGENTS.length} agentes</p></div>
        <button className="btn-primary"><Plus size={16} />Nuevo Agente</button>
      </div>
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
        {AGENTS.map(agent => (
          <div key={agent.id} className="card">
            <div className="flex items-center gap-3 mb-5">
              <div className="avatar avatar-md avatar-info font-black">{agent.name[0]}</div>
              <div><p className="font-black">{agent.name}</p><div className="flex items-center gap-1.5 text-xs text-foreground-muted"><Phone size={11} />{agent.phone}</div></div>
            </div>
            <div className="inline-flex items-center gap-1.5 bg-accent-dim text-accent text-xs font-bold px-3 py-1.5 rounded-lg mb-4">
              <TrendingUp size={13} />{formatPct(agent.commissionPct)} de comision
            </div>
            <div className="grid grid-cols-2 gap-3">
              {[
                { icon: Users, label: "Clientes",        value: agent.clientCount,              color: "text-info" },
                { icon: Wallet, label: "Capital",         value: formatDOP(agent.totalManaged),  color: "text-foreground" },
                { icon: TrendingUp, label: "Cobrado",     value: formatDOP(agent.totalCollected),color: "text-success" },
                { icon: TrendingUp, label: "Comision",    value: formatDOP(agent.commissionEarned), color: "text-accent" },
              ].map(({ icon: Icon, label, value, color }) => (
                <div key={label} className="bg-bg-tertiary rounded-xl p-3">
                  <div className="flex items-center gap-1.5 mb-1.5"><Icon size={12} className="text-foreground-muted" /><span className="text-xs text-foreground-muted">{label}</span></div>
                  <p className={`mono font-bold text-sm tabular ${color}`}>{value}</p>
                </div>
              ))}
            </div>
            <div className="flex gap-2 mt-4 pt-4 border-t border-border">
              <button className="btn-ghost btn-sm flex-1">Editar</button>
              <button className="btn-danger">Eliminar</button>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
