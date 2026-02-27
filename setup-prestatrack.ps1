# ============================================================
# PRESTATRACK - SETUP SCRIPT
# Ejecutar desde la raiz del proyecto:
# cd "E:\Recto fitness\Sistema-Prestamo\prestatrack"
# .\setup-prestatrack.ps1
# ============================================================

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   PRESTATRACK - Setup de Archivos" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Funcion para crear archivo con contenido
function Write-File {
    param($Path, $Content)
    $dir = Split-Path $Path -Parent
    if ($dir -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    Set-Content -LiteralPath $Path -Value $Content
    Write-Host "  [OK] $Path" -ForegroundColor Green
}

# ============================================================
# 1. TAILWIND CONFIG
# ============================================================
Write-Host ""
Write-Host "[1/9] Estilos y configuracion..." -ForegroundColor Yellow

Write-File "tailwind.config.ts" @'
import type { Config } from "tailwindcss";

const config: Config = {
  darkMode: "class",
  content: [
    "./pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["var(--font-syne)", "sans-serif"],
        mono: ["var(--font-space-mono)", "monospace"],
      },
      colors: {
        bg: {
          DEFAULT: "#0B0F1A",
          secondary: "#111827",
          tertiary: "#161D2B",
        },
        border: {
          DEFAULT: "#1E2A3A",
          hover: "#2D3E52",
        },
        foreground: {
          DEFAULT: "#F9FAFB",
          muted: "#6B7280",
          subtle: "#374151",
        },
        accent: {
          DEFAULT: "#F59E0B",
          hover: "#D97706",
          dim: "#78350F",
          glow: "#F59E0B33",
        },
        success: {
          DEFAULT: "#10B981",
          dim: "#064E3B",
          glow: "#10B98133",
        },
        danger: {
          DEFAULT: "#EF4444",
          dim: "#450A0A",
          glow: "#EF444433",
        },
        info: {
          DEFAULT: "#3B82F6",
          dim: "#1E3A5F",
          glow: "#3B82F633",
        },
      },
      borderRadius: {
        "2xl": "14px",
        "3xl": "20px",
      },
      boxShadow: {
        "accent-glow": "0 0 20px rgba(245, 158, 11, 0.15)",
        "card": "0 4px 24px rgba(0, 0, 0, 0.4)",
        "modal": "0 20px 60px rgba(0, 0, 0, 0.6)",
      },
      animation: {
        "fade-in": "fadeIn 0.3s ease-out",
        "slide-up": "slideUp 0.3s ease-out",
        "slide-in-left": "slideInLeft 0.3s ease-out",
      },
      keyframes: {
        fadeIn: {
          "0%": { opacity: "0" },
          "100%": { opacity: "1" },
        },
        slideUp: {
          "0%": { opacity: "0", transform: "translateY(10px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
        slideInLeft: {
          "0%": { opacity: "0", transform: "translateX(-10px)" },
          "100%": { opacity: "1", transform: "translateX(0)" },
        },
      },
    },
  },
  plugins: [],
};

export default config;
'@

# ============================================================
# 2. GLOBALS CSS
# ============================================================
Write-File "app/globals.css" @'
@import url("https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Space+Mono:ital,wght@0,400;0,700;1,400&display=swap");

@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --color-bg: #0B0F1A;
  --color-bg-secondary: #111827;
  --color-bg-tertiary: #161D2B;
  --color-border: #1E2A3A;
  --color-border-hover: #2D3E52;
  --color-text: #F9FAFB;
  --color-text-muted: #6B7280;
  --color-accent: #F59E0B;
  --color-accent-hover: #D97706;
  --color-accent-dim: #78350F;
  --color-accent-glow: rgba(245, 158, 11, 0.2);
  --color-success: #10B981;
  --color-success-dim: #064E3B;
  --color-danger: #EF4444;
  --color-danger-dim: #450A0A;
  --color-info: #3B82F6;
  --color-info-dim: #1E3A5F;
  --font-sans: "Syne", sans-serif;
  --font-mono: "Space Mono", monospace;
  --sidebar-width: 220px;
  --header-height: 64px;
  --transition-base: 200ms ease;
  --shadow-card: 0 4px 24px rgba(0, 0, 0, 0.4);
  --shadow-modal: 0 20px 60px rgba(0, 0, 0, 0.6);
}

@layer base {
  *, *::before, *::after { box-sizing: border-box; }
  html { scroll-behavior: smooth; }
  body {
    @apply bg-bg text-foreground;
    font-family: var(--font-sans);
    font-size: 15px;
    line-height: 1.6;
    -webkit-font-smoothing: antialiased;
    overflow-x: hidden;
  }
  h1, h2, h3, h4, h5, h6 {
    font-family: var(--font-sans);
    font-weight: 800;
    line-height: 1.2;
    letter-spacing: -0.02em;
  }
  h1 { @apply text-3xl; }
  h2 { @apply text-2xl; }
  h3 { @apply text-xl; }
  *:focus-visible { @apply outline-none ring-2 ring-accent ring-offset-2 ring-offset-bg; }
  ::-webkit-scrollbar { width: 6px; height: 6px; }
  ::-webkit-scrollbar-track { @apply bg-bg; }
  ::-webkit-scrollbar-thumb { @apply bg-border rounded-full; }
  ::-webkit-scrollbar-thumb:hover { @apply bg-border-hover; }
  ::selection { background: var(--color-accent-glow); color: var(--color-accent); }
}

@layer components {
  .card { @apply bg-bg-secondary border border-border rounded-2xl p-5; box-shadow: var(--shadow-card); }
  .card-hover { @apply card cursor-pointer transition-colors duration-200 hover:border-border-hover; }

  .btn { @apply inline-flex items-center justify-center gap-2 font-bold rounded-xl transition-all duration-200 cursor-pointer select-none disabled:opacity-50 disabled:pointer-events-none; font-family: var(--font-sans); }
  .btn-sm   { @apply btn text-xs px-3 py-2; }
  .btn-md   { @apply btn text-sm px-4 py-2.5; }
  .btn-lg   { @apply btn text-base px-6 py-3; }
  .btn-primary   { @apply btn-md bg-accent text-black hover:bg-accent-hover; }
  .btn-secondary { @apply btn-md bg-bg-tertiary text-foreground border border-border hover:border-border-hover; }
  .btn-ghost     { @apply btn-md bg-transparent text-foreground-muted border border-border hover:text-foreground hover:border-accent; }
  .btn-danger    { @apply btn-sm bg-transparent text-danger border border-danger/30 hover:bg-danger/10; }
  .btn-success   { @apply btn-md bg-success/10 text-success border border-success/20 hover:bg-success/20; }
  .btn-icon      { @apply btn p-2 text-foreground-muted rounded-lg border border-border hover:text-foreground hover:border-border-hover; }

  .field-label { @apply block text-xs font-bold text-foreground-muted uppercase tracking-widest mb-1.5; }
  .field-input  { @apply w-full bg-bg-tertiary border border-border text-foreground rounded-xl px-4 py-2.5 text-sm placeholder:text-foreground-muted focus:border-accent focus:outline-none transition-colors duration-150; }
  .field-error  { @apply text-xs text-danger mt-1.5; }
  .field-hint   { @apply text-xs text-foreground-muted mt-1.5; }

  .badge         { @apply inline-flex items-center gap-1 text-xs font-bold uppercase tracking-wide px-2.5 py-1 rounded-full; }
  .badge-accent  { @apply badge bg-accent-dim text-accent; }
  .badge-success { @apply badge bg-success-dim text-success; }
  .badge-danger  { @apply badge bg-danger-dim text-danger; }
  .badge-info    { @apply badge bg-info-dim text-info; }
  .badge-muted   { @apply badge bg-bg-tertiary text-foreground-muted border border-border; }

  .progress-track { @apply h-1.5 bg-border rounded-full overflow-hidden; }
  .progress-fill  { @apply h-full rounded-full transition-all duration-500 ease-out; background: var(--progress-color, var(--color-accent)); }

  .nav-item { @apply flex items-center gap-3 w-full px-4 py-2.5 rounded-xl text-foreground-muted font-semibold text-sm transition-all duration-150 text-left cursor-pointer border-0 bg-transparent; }
  .nav-item:hover { @apply bg-bg-tertiary text-foreground; }
  .nav-item.active { @apply bg-accent-dim text-accent; }

  .data-table    { @apply w-full text-sm border-collapse; }
  .data-table th { @apply text-left text-xs font-bold text-foreground-muted uppercase tracking-widest pb-3 border-b border-border; }
  .data-table td { @apply py-3 border-b border-border/30; }
  .data-table tr:last-child td { @apply border-b-0; }
  .data-table tbody tr { @apply transition-colors duration-100; }
  .data-table tbody tr:hover td { @apply bg-bg-tertiary/50; }

  .modal-overlay { @apply fixed inset-0 bg-black/70 backdrop-blur-sm flex items-center justify-center z-50 p-4 animate-fade-in; }
  .modal-box     { @apply bg-bg-secondary border border-border rounded-3xl p-7 w-full max-w-lg max-h-[85vh] overflow-y-auto animate-slide-up; box-shadow: var(--shadow-modal); }

  .stat-value  { font-family: var(--font-mono); @apply text-2xl font-bold; }
  .stat-label  { @apply text-xs font-bold text-foreground-muted uppercase tracking-widest mt-1; }
  .page-header { @apply flex items-start justify-between mb-8; }
  .page-title  { @apply text-3xl font-black tracking-tight mb-1; }
  .page-subtitle { @apply text-sm text-foreground-muted; }
  .section-title { @apply text-xs font-bold uppercase tracking-widest text-foreground-muted mb-4; }

  .avatar    { @apply rounded-full flex items-center justify-center font-black shrink-0; }
  .avatar-sm { @apply avatar w-9 h-9 text-sm; }
  .avatar-md { @apply avatar w-11 h-11 text-lg; }
  .avatar-lg { @apply avatar w-14 h-14 text-xl; }
  .avatar-accent  { @apply bg-accent-dim text-accent; }
  .avatar-info    { @apply bg-info-dim text-info; }
  .avatar-success { @apply bg-success-dim text-success; }

  .empty-state       { @apply flex flex-col items-center justify-center py-16 text-center; }
  .empty-state-icon  { @apply text-4xl mb-4 opacity-40; }
  .empty-state-title { @apply text-lg font-bold text-foreground mb-1; }
  .empty-state-desc  { @apply text-sm text-foreground-muted; }
  .skeleton          { @apply bg-bg-tertiary rounded-lg animate-pulse; }
}

@layer utilities {
  .tabular { font-variant-numeric: tabular-nums; }
  .mono    { font-family: var(--font-mono); }
  .gradient-text { @apply bg-clip-text text-transparent; background-image: linear-gradient(135deg, #F59E0B 0%, #FBBF24 100%); }
  .bg-grid {
    background-image:
      linear-gradient(rgba(245, 158, 11, 0.03) 1px, transparent 1px),
      linear-gradient(90deg, rgba(245, 158, 11, 0.03) 1px, transparent 1px);
    background-size: 40px 40px;
  }
  .glow-accent  { box-shadow: 0 0 20px rgba(245, 158, 11, 0.15); }
  .glow-success { box-shadow: 0 0 20px rgba(16, 185, 129, 0.15); }
  .glow-danger  { box-shadow: 0 0 20px rgba(239, 68, 68, 0.15); }
}
'@

# ============================================================
# 3. ROOT LAYOUT
# ============================================================
Write-File "app/layout.tsx" @'
import type { Metadata } from "next";
import { Syne, Space_Mono } from "next/font/google";
import "./globals.css";

const syne = Syne({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700", "800"],
  variable: "--font-syne",
  display: "swap",
});

const spaceMono = Space_Mono({
  subsets: ["latin"],
  weight: ["400", "700"],
  style: ["normal", "italic"],
  variable: "--font-space-mono",
  display: "swap",
});

export const metadata: Metadata = {
  title: { default: "PrestaTrack", template: "%s | PrestaTrack" },
  description: "Sistema de gestion de prestamos personales.",
  themeColor: "#0B0F1A",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es" className="dark">
      <body className={`${syne.variable} ${spaceMono.variable} antialiased`}>
        {children}
      </body>
    </html>
  );
}
'@

# ============================================================
# 4. ROOT PAGE (redirect)
# ============================================================
Write-File "app/page.tsx" @'
import { redirect } from "next/navigation";
export default function RootPage() { redirect("/dashboard"); }
'@

Write-Host ""
Write-Host "[2/9] Tipos y utilidades..." -ForegroundColor Yellow

# ============================================================
# 5. TYPES
# ============================================================
Write-File "lib/types/index.ts" @'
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
'@

# ============================================================
# 6. UTILITIES
# ============================================================
Write-File "lib/utils/cn.ts" @'
import { type ClassValue, clsx } from "clsx";
import { twMerge } from "tailwind-merge";
export function cn(...inputs: ClassValue[]) { return twMerge(clsx(inputs)); }
'@

Write-File "lib/utils/currency.ts" @'
const DOP = new Intl.NumberFormat("es-DO", { style: "currency", currency: "DOP", minimumFractionDigits: 2 });
export function formatDOP(amount: number): string {
  if (isNaN(amount)) return "RD$ 0.00";
  return DOP.format(amount);
}
export function formatPct(value: number, decimals = 1): string {
  return `${value.toFixed(decimals)}%`;
}
export function parseDOP(value: string): number {
  const parsed = parseFloat(value.replace(/[^0-9.]/g, ""));
  return isNaN(parsed) ? 0 : parsed;
}
'@

Write-File "lib/utils/dates.ts" @'
import { format, parseISO, isToday, isYesterday, formatDistanceToNow } from "date-fns";
import { es } from "date-fns/locale";
export function formatDate(date: string | Date): string {
  const d = typeof date === "string" ? parseISO(date) : date;
  return format(d, "d MMM yyyy", { locale: es });
}
export function formatRelative(date: string | Date): string {
  const d = typeof date === "string" ? parseISO(date) : date;
  if (isToday(d)) return "Hoy";
  if (isYesterday(d)) return "Ayer";
  return formatDistanceToNow(d, { addSuffix: true, locale: es });
}
export function toInputDate(date: Date = new Date()): string {
  return format(date, "yyyy-MM-dd");
}
export function today(): string { return toInputDate(); }
'@

Write-File "lib/utils/loans.ts" @'
import { addDays, addWeeks, addMonths, isAfter, parseISO } from "date-fns";
import type { Loan, Payment, LoanFrequency, LoanCalculations, LoanWithPayments, LoanWithCalculations, DashboardStats } from "@/lib/types";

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
'@

# ============================================================
# 7. VALIDATIONS & STORE
# ============================================================
Write-Host ""
Write-Host "[3/9] Validaciones y store..." -ForegroundColor Yellow

Write-File "lib/validations/schemas.ts" @'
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
'@

Write-File "lib/store/useAppStore.ts" @'
import { create } from "zustand";
import type { Toast, ToastType } from "@/lib/types";

interface ToastStore {
  toasts: Toast[];
  addToast: (message: string, type?: ToastType, duration?: number) => void;
  removeToast: (id: string) => void;
}

export const useToastStore = create<ToastStore>((set) => ({
  toasts: [],
  addToast: (message, type = "success", duration = 3500) => {
    const id = Math.random().toString(36).slice(2);
    set((s) => ({ toasts: [...s.toasts, { id, message, type, duration }] }));
    setTimeout(() => set((s) => ({ toasts: s.toasts.filter((t) => t.id !== id) })), duration);
  },
  removeToast: (id) => set((s) => ({ toasts: s.toasts.filter((t) => t.id !== id) })),
}));

export function useToast() {
  const { addToast } = useToastStore();
  return {
    success: (msg: string) => addToast(msg, "success"),
    error: (msg: string) => addToast(msg, "error"),
    warning: (msg: string) => addToast(msg, "warning"),
    info: (msg: string) => addToast(msg, "info"),
  };
}
'@

# ============================================================
# 8. UI COMPONENTS
# ============================================================
Write-Host ""
Write-Host "[4/9] Componentes UI..." -ForegroundColor Yellow

Write-File "components/ui/Button.tsx" @'
"use client";
import { forwardRef } from "react";
import { cn } from "@/lib/utils/cn";

type Variant = "primary" | "secondary" | "ghost" | "danger" | "success";
type Size = "sm" | "md" | "lg";

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: Variant; size?: Size; loading?: boolean; icon?: React.ReactNode;
}

const variantClass: Record<Variant, string> = {
  primary: "btn-primary", secondary: "btn-secondary",
  ghost: "btn-ghost", danger: "btn-danger", success: "btn-success",
};
const sizeClass: Record<Size, string> = { sm: "btn-sm", md: "btn-md", lg: "btn-lg" };

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(
  ({ variant = "primary", size = "md", loading, icon, children, className, disabled, ...props }, ref) => (
    <button ref={ref} disabled={disabled || loading}
      className={cn(variantClass[variant], sizeClass[size], className)} {...props}>
      {loading
        ? <span className="inline-block w-4 h-4 border-2 border-current border-t-transparent rounded-full animate-spin" />
        : icon ? <span className="shrink-0">{icon}</span> : null}
      {children}
    </button>
  )
);
Button.displayName = "Button";
'@

Write-File "components/ui/Modal.tsx" @'
"use client";
import { useEffect } from "react";
import { X } from "lucide-react";

interface ModalProps {
  isOpen: boolean; onClose: () => void; title: string;
  children: React.ReactNode; size?: "sm" | "md" | "lg";
}

export function Modal({ isOpen, onClose, title, children, size = "md" }: ModalProps) {
  useEffect(() => {
    const h = (e: KeyboardEvent) => { if (e.key === "Escape") onClose(); };
    if (isOpen) document.addEventListener("keydown", h);
    return () => document.removeEventListener("keydown", h);
  }, [isOpen, onClose]);

  useEffect(() => {
    document.body.style.overflow = isOpen ? "hidden" : "";
    return () => { document.body.style.overflow = ""; };
  }, [isOpen]);

  if (!isOpen) return null;
  const maxW = { sm: "max-w-sm", md: "max-w-lg", lg: "max-w-2xl" }[size];

  return (
    <div className="modal-overlay" onClick={(e) => e.target === e.currentTarget && onClose()}>
      <div className={`modal-box w-full ${maxW}`}>
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-lg font-black">{title}</h2>
          <button onClick={onClose} className="btn-icon w-8 h-8" aria-label="Cerrar">
            <X size={16} />
          </button>
        </div>
        {children}
      </div>
    </div>
  );
}

interface FieldProps {
  label: string; error?: string; hint?: string; required?: boolean; children: React.ReactNode;
}
export function Field({ label, error, hint, required, children }: FieldProps) {
  return (
    <div className="mb-4">
      <label className="field-label">{label} {required && <span className="text-danger">*</span>}</label>
      {children}
      {error && <p className="field-error">{error}</p>}
      {hint && !error && <p className="field-hint">{hint}</p>}
    </div>
  );
}
'@

Write-File "components/ui/Badge.tsx" @'
import { cn } from "@/lib/utils/cn";
import type { LoanStatus, LoanFrequency } from "@/lib/types";
import { STATUS_LABELS, FREQUENCY_LABELS } from "@/lib/types";

type BadgeVariant = "accent" | "success" | "danger" | "info" | "muted";
const variantClass: Record<BadgeVariant, string> = {
  accent: "badge-accent", success: "badge-success", danger: "badge-danger",
  info: "badge-info", muted: "badge-muted",
};

export function Badge({ variant = "muted", children, className }: { variant?: BadgeVariant; children: React.ReactNode; className?: string }) {
  return <span className={cn(variantClass[variant], className)}>{children}</span>;
}

export function StatusBadge({ status }: { status: LoanStatus }) {
  const v: Record<LoanStatus, BadgeVariant> = { active: "accent", completed: "success", defaulted: "danger" };
  return <Badge variant={v[status]}>{STATUS_LABELS[status]}</Badge>;
}

export function FrequencyBadge({ frequency }: { frequency: LoanFrequency }) {
  return <Badge variant="info">{FREQUENCY_LABELS[frequency]}</Badge>;
}
'@

Write-File "components/ui/ProgressBar.tsx" @'
import { cn } from "@/lib/utils/cn";

interface ProgressBarProps {
  value: number; color?: "accent" | "success" | "danger" | "info";
  size?: "sm" | "md"; showLabel?: boolean; className?: string;
}

const colorVar: Record<string, string> = {
  accent: "var(--color-accent)", success: "var(--color-success)",
  danger: "var(--color-danger)", info: "var(--color-info)",
};

export function ProgressBar({ value, color = "accent", size = "sm", showLabel = false, className }: ProgressBarProps) {
  const clamped = Math.min(100, Math.max(0, value));
  const autoColor = clamped >= 100 ? "success" : "accent";
  return (
    <div className={className}>
      <div className={cn("progress-track", size === "md" ? "h-2.5" : "h-1.5")}>
        <div className="progress-fill" style={{ width: `${clamped}%`, background: colorVar[color] || colorVar[autoColor] }} />
      </div>
      {showLabel && <p className="text-xs text-foreground-muted mt-1 tabular">{clamped.toFixed(0)}% pagado</p>}
    </div>
  );
}
'@

Write-File "components/ui/Toast.tsx" @'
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
'@

# ============================================================
# 9. LAYOUT COMPONENTS
# ============================================================
Write-Host ""
Write-Host "[5/9] Layout components..." -ForegroundColor Yellow

Write-File "components/layout/Sidebar.tsx" @'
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
'@

Write-File "components/layout/Header.tsx" @'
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
'@

# ============================================================
# 10. DASHBOARD COMPONENTS
# ============================================================
Write-Host ""
Write-Host "[6/9] Dashboard components..." -ForegroundColor Yellow

Write-File "components/dashboard/StatCard.tsx" @'
import { cn } from "@/lib/utils/cn";
import { TrendingUp, TrendingDown, Minus } from "lucide-react";

interface StatCardProps {
  label: string; value: string; icon: React.ReactNode;
  trend?: number; trendLabel?: string;
  accentColor?: "accent" | "success" | "danger" | "info"; className?: string;
}
const styles: Record<string, string> = {
  accent: "border-t-accent", success: "border-t-success", danger: "border-t-danger", info: "border-t-info",
};
const valueColors: Record<string, string> = {
  accent: "text-accent", success: "text-success", danger: "text-danger", info: "text-info",
};

export function StatCard({ label, value, icon, trend, trendLabel, accentColor = "accent", className }: StatCardProps) {
  const TrendIcon = trend === undefined || trend === 0 ? Minus : trend > 0 ? TrendingUp : TrendingDown;
  const trendColor = trend === undefined || trend === 0 ? "text-foreground-muted" : trend > 0 ? "text-success" : "text-danger";
  return (
    <div className={cn("card relative overflow-hidden border-t-2", styles[accentColor], className)}>
      <div className="absolute -right-4 -top-4 w-20 h-20 rounded-full opacity-5" style={{ background: `var(--color-${accentColor})` }} />
      <div className={cn("mb-3", valueColors[accentColor])}>{icon}</div>
      <div className={cn("stat-value mb-0.5 tabular", valueColors[accentColor])}>{value}</div>
      <p className="stat-label">{label}</p>
      {trend !== undefined && (
        <div className={cn("flex items-center gap-1 mt-3 text-xs font-bold", trendColor)}>
          <TrendIcon size={12} />
          <span>{Math.abs(trend).toFixed(1)}% {trendLabel || "vs mes anterior"}</span>
        </div>
      )}
    </div>
  );
}
'@

# ============================================================
# 11. DASHBOARD LAYOUT + PAGES
# ============================================================
Write-Host ""
Write-Host "[7/9] Layouts y paginas..." -ForegroundColor Yellow

Write-File "app/(dashboard)/layout.tsx" @'
import { Sidebar } from "@/components/layout/Sidebar";
import { Header } from "@/components/layout/Header";
import { ToastContainer } from "@/components/ui/Toast";

export default function DashboardLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="min-h-screen bg-bg bg-grid">
      <Sidebar />
      <Header />
      <main className="min-h-screen" style={{ marginLeft: "var(--sidebar-width)", paddingTop: "var(--header-height)" }}>
        <div className="px-8 py-8 max-w-7xl">{children}</div>
      </main>
      <ToastContainer />
    </div>
  );
}
'@

Write-File "app/(dashboard)/dashboard/page.tsx" @'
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
'@

Write-File "app/(dashboard)/clientes/page.tsx" @'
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
'@

Write-File "app/(dashboard)/clientes/[id]/page.tsx" @'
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
'@

Write-File "app/(dashboard)/agentes/page.tsx" @'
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
'@

# ============================================================
# 12. AUTH PAGES
# ============================================================
Write-Host ""
Write-Host "[8/9] Paginas de auth..." -ForegroundColor Yellow

Write-File "app/(auth)/layout.tsx" @'
export default function AuthLayout({ children }: { children: React.ReactNode }) {
  return <>{children}</>;
}
'@

Write-File "app/(auth)/login/page.tsx" @'
import { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Iniciar Sesion" };

export default function LoginPage() {
  return (
    <div className="min-h-screen bg-bg bg-grid flex items-center justify-center p-4">
      <div className="absolute top-1/3 left-1/2 -translate-x-1/2 -translate-y-1/2 w-96 h-96 rounded-full blur-3xl pointer-events-none"
        style={{ background: "radial-gradient(circle, rgba(245,158,11,0.06) 0%, transparent 70%)" }} />
      <div className="w-full max-w-sm relative animate-slide-up">
        <div className="text-center mb-8">
          <div className="w-14 h-14 rounded-2xl bg-accent-dim flex items-center justify-center text-accent font-black text-3xl mx-auto mb-4">P</div>
          <h1 className="text-2xl font-black tracking-tight">PrestaTrack</h1>
          <p className="text-foreground-muted text-sm mt-1">Inicia sesion en tu cuenta</p>
        </div>
        <div className="card">
          <div className="mb-4">
            <label className="field-label">Correo Electronico</label>
            <input type="email" className="field-input" placeholder="tu@correo.com" />
          </div>
          <div className="mb-6">
            <label className="field-label">Contrasena</label>
            <input type="password" className="field-input" placeholder="••••••••" />
          </div>
          <Link href="/dashboard">
            <button className="btn-primary w-full justify-center">Entrar al Sistema</button>
          </Link>
        </div>
        <p className="text-center text-xs text-foreground-muted mt-4">PrestaTrack v0.1.0</p>
      </div>
    </div>
  );
}
'@

# ============================================================
# 13. INSTALAR DEPENDENCIAS
# ============================================================
Write-Host ""
Write-Host "[9/9] Instalando dependencias adicionales..." -ForegroundColor Yellow
npm install clsx tailwind-merge

# ============================================================
# RESUMEN FINAL
# ============================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Setup completado exitosamente!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Archivos creados:" -ForegroundColor White
Write-Host "  Estilos     -> tailwind.config.ts, app/globals.css" -ForegroundColor Gray
Write-Host "  Layout      -> app/layout.tsx, app/page.tsx" -ForegroundColor Gray
Write-Host "  Tipos       -> lib/types/index.ts" -ForegroundColor Gray
Write-Host "  Utils       -> lib/utils/ (cn, currency, dates, loans)" -ForegroundColor Gray
Write-Host "  Validacion  -> lib/validations/schemas.ts" -ForegroundColor Gray
Write-Host "  Store       -> lib/store/useAppStore.ts" -ForegroundColor Gray
Write-Host "  UI          -> components/ui/ (Button, Modal, Badge, ProgressBar, Toast)" -ForegroundColor Gray
Write-Host "  Layout      -> components/layout/ (Sidebar, Header)" -ForegroundColor Gray
Write-Host "  Dashboard   -> components/dashboard/StatCard.tsx" -ForegroundColor Gray
Write-Host "  Paginas     -> dashboard, clientes, agentes, login" -ForegroundColor Gray
Write-Host ""
Write-Host "Siguiente paso:" -ForegroundColor Yellow
Write-Host "  npm run dev" -ForegroundColor Cyan
Write-Host ""
Write-Host "Visita: http://localhost:3000" -ForegroundColor Green
Write-Host ""
