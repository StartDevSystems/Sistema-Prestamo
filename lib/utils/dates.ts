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
