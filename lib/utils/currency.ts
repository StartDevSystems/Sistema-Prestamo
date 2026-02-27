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
