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
