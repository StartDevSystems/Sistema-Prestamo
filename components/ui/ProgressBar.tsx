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
