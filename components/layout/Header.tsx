"use client";
import { Bell, Search } from "lucide-react";

export function Header() {
  return (
    <header className="fixed top-0 right-0 z-20 flex items-center justify-between px-8 bg-bg/80 backdrop-blur-sm border-b border-border"
      style={{ left: "var(--sidebar-width)", height: "var(--header-height)" }}>
      <div />
      <div className="flex items-center gap-3">
        <button className="btn-icon"><Search size={16} /></button>
        <button className="btn-icon relative">
          <Bell size={16} />
          <span className="absolute -top-0.5 -right-0.5 w-2 h-2 bg-accent rounded-full" />
        </button>
        <div className="avatar avatar-sm avatar-accent">A</div>
      </div>
    </header>
  );
}
