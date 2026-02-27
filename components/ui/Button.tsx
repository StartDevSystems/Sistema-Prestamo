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
