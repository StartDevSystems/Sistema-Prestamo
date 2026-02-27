# ?? PrestaTrack v0.1.0

![Next.js](https://img.shields.io/badge/Next.js-14-black?style=for-the-badge&logo=next.js)
![TypeScript](https://img.shields.io/badge/TypeScript-5-blue?style=for-the-badge&logo=typescript)
![Tailwind](https://img.shields.io/badge/Tailwind-CSS-38B2AC?style=for-the-badge&logo=tailwind-css)
![Prisma](https://img.shields.io/badge/Prisma-ORM-2D3748?style=for-the-badge&logo=prisma)
![Supabase](https://img.shields.io/badge/Supabase-Auth_&_DB-3ECF8E?style=for-the-badge&logo=supabase)

Sistema profesional de gestión de préstamos personales con soporte para agentes, diseñado para ser rápido, seguro y visualmente impactante.

## ? Características Principales
- **Dashboard Inteligente:** Métricas en tiempo real de capital prestado, cobrado y balances.
- **Gestión de Agentes:** Sistema de cobranza con cálculo automático de comisiones.
- **Cálculos de Amortización:** Soporte para frecuencias Semanal, Quincenal y Mensual.
- **UI Moderna:** Tema oscuro profundo con fuentes Syne y Space Mono para una legibilidad óptima.
- **Seguridad:** Integración con Supabase Auth y Row Level Security (RLS).

## ??? Quick Start (Desarrollo)
1. **Clonar e Instalar:**
   `ash
   npm install
   `
2. **Variables de Entorno:**
   Configura su .env.local basado en .env.local.example.
3. **Base de Datos:**
   `ash
   npx prisma generate
   # Si tienes la DB lista:
   # npx prisma db push
   `
4. **Correr Proyecto:**
   `ash
   npm run dev
   `

## ?? Documentación
- [Manual de Usuario](./docs/manual-usuario.md)
- [Guía del Desarrollador](./docs/guia-desarrollador.md)
- [Referencia API](./docs/api-reference.md)
- [Changelog](./docs/CHANGELOG.md)
