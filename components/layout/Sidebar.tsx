"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { LayoutDashboard, Users, UserCog, LogOut, ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils/cn";

const NAV = [
  { href: "/dashboard", label: "Dashboard", icon: LayoutDashboard },
  { href: "/clientes",  label: "Clientes",  icon: Users },
  { href: "/agentes",   label: "Agentes",   icon: UserCog },
];

export function Sidebar() {
  const pathname = usePathname();
  return (
    <aside className="fixed top-0 left-0 h-full z-30 flex flex-col"
      style={{ width: "var(--sidebar-width)", background: "var(--color-bg-secondary)", borderRight: "1px solid var(--color-border)" }}>
      <div className="px-5 pt-7 pb-6">
        <div className="flex items-center gap-2.5">
          <div className="w-8 h-8 rounded-lg bg-accent-dim flex items-center justify-center text-accent font-black text-lg">P</div>
          <div>
            <div className="font-black text-base tracking-tight">PrestaTrack</div>
            <div className="text-[10px] text-foreground-muted font-medium uppercase tracking-widest">v0.1.0</div>
          </div>
        </div>
      </div>
      <nav className="flex-1 px-3 space-y-1 overflow-y-auto">
        <p className="section-title px-2 mb-3">Menu</p>
        {NAV.map(({ href, label, icon: Icon }) => {
          const active = pathname === href || pathname.startsWith(href + "/");
          return (
            <Link key={href} href={href} className={cn("nav-item", active && "active")}>
              <Icon size={17} strokeWidth={2} />
              <span className="flex-1">{label}</span>
              {active && <ChevronRight size={13} className="opacity-60" />}
            </Link>
          );
        })}
      </nav>
      <div className="px-3 pb-6 pt-4 border-t border-border">
        <button className="nav-item w-full text-danger hover:text-danger hover:bg-danger-dim">
          <LogOut size={17} />Cerrar Sesion
        </button>
      </div>
    </aside>
  );
}
