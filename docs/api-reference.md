# ?? Referencia de API - PrestaTrack

Todos los endpoints están bajo /api/*.

## Clientes
- GET /api/clientes: Lista todos los clientes.
- POST /api/clientes: Crea un nuevo cliente.
- GET /api/clientes/[id]: Detalle de cliente con préstamos.

## Préstamos
- GET /api/prestamos: Lista general de préstamos.
- POST /api/prestamos: Crea un préstamo (requiere clientId).
- GET /api/prestamos/[id]: Detalle con historial de pagos.

## Pagos
- POST /api/pagos: Registra un abono a un préstamo.
  - Body: { loanId: string, amount: number, date: string, note?: string }

## Seguridad
Todas las rutas están protegidas. Se requiere una sesión activa de Supabase Auth para acceder.
