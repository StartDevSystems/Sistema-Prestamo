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
