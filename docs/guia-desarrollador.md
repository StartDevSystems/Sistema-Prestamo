# ?? Guía del Desarrollador - PrestaTrack

## ??? Arquitectura
- **Frontend:** Next.js 14 (App Router)
- **Estilos:** Tailwind CSS (Custom Dark Theme)
- **Estado:** Zustand (Global)
- **Base de Datos:** PostgreSQL (vía Supabase)
- **ORM:** Prisma v7
- **Validación:** Zod + React Hook Form

## ?? Sistema de Diseño
- **Colores:**
  - Fondo: #0B0F1A
  - Acento: #F59E0B (Amber)
  - Éxito: #10B981 (Emerald)
- **Fuentes:**
  - Syne: Para encabezados y branding.
  - Space Mono: Para números, tablas y moneda.

## ?? Estructura Crítica
- /app: Rutas y Layouts.
- /components/ui: Componentes base reutilizables (Botones, Modales).
- /lib/utils/loans.ts: Motor de cálculos de amortización.
- /lib/store: Manejo de estado de notificaciones (Toasts).

## ?? Lógica de Préstamos
La función calcLoanTotals es el motor principal. Toma un préstamo y su historial de pagos para retornar:
1. 	otalToPay: (Monto * (1 + Interés%))
2. alance: (Total - Suma de pagos)
3. progressPct: (Pagado / Total * 100)
