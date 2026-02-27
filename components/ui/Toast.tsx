"use client";
import { useToastStore } from "@/lib/store/useAppStore";
import { CheckCircle, XCircle, AlertTriangle, Info, X } from "lucide-react";
import type { ToastType } from "@/lib/types";

const ICONS: Record<ToastType, React.ReactNode> = {
  success: <CheckCircle size={16} className="text-success" />,
  error: <XCircle size={16} className="text-danger" />,
  warning: <AlertTriangle size={16} className="text-accent" />,
  info: <Info size={16} className="text-info" />,
};

export function ToastContainer() {
  const { toasts, removeToast } = useToastStore();
  return (
    <div className="fixed bottom-6 right-6 z-50 flex flex-col gap-3 pointer-events-none">
      {toasts.map((t) => (
        <div key={t.id} className="flex items-center gap-3 bg-bg-secondary border border-border rounded-xl px-4 py-3 text-sm font-medium shadow-modal animate-slide-up pointer-events-auto min-w-[260px] max-w-sm">
          {ICONS[t.type]}
          <span className="flex-1">{t.message}</span>
          <button onClick={() => removeToast(t.id)} className="text-foreground-muted hover:text-foreground transition-colors"><X size={14} /></button>
        </div>
      ))}
    </div>
  );
}
