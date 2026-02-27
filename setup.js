const fs = require('fs');
const path = require('path');

const projectRoot = path.join('E:', 'Recto fitness', 'Sistema-Prestamo', 'prestatrack');

const directories = [
  'app/(auth)/login',
  'app/(dashboard)/dashboard',
  'app/(dashboard)/clientes/[id]',
  'app/(dashboard)/agentes',
  'app/(dashboard)/prestamos/[id]',
  'app/api/clientes/[id]',
  'app/api/agentes/[id]',
  'app/api/prestamos/[id]',
  'app/api/pagos/[id]',
  'components/ui',
  'components/layout',
  'components/dashboard',
  'components/clientes',
  'components/agentes',
  'components/prestamos',
  'lib/supabase',
  'lib/validations',
  'lib/hooks',
  'lib/store',
  'lib/utils',
  'lib/types',
  'prisma/migrations',
  'supabase/migrations',
  'docs'
];

directories.forEach(dir => {
  fs.mkdirSync(path.join(projectRoot, dir), { recursive: true });
});

const files = {};

const placeholderComponent = (name) => `// TODO: Reemplazar con el componente final
export default function ${name.replace(/\[|\]/g, '')}() {
  return (
    <div className="flex min-h-[50vh] items-center justify-center p-4 text-center">
      <div className="rounded-xl border border-gray-800 bg-gray-900/50 p-8 shadow-2xl">
        <h2 className="text-2xl font-bold text-amber-500">${name}</h2>
        <p className="mt-2 text-gray-400">Placeholder de componente</p>
      </div>
    </div>
  );
}
`;

const placeholderApi = `import { NextResponse } from 'next/server';

export async function GET() {
  return NextResponse.json({ message: 'API Route Placeholder' });
}
`;

// API routes
['clientes/route.ts', 'clientes/[id]/route.ts', 'agentes/route.ts', 'agentes/[id]/route.ts', 
 'prestamos/route.ts', 'prestamos/[id]/route.ts', 'pagos/route.ts', 'pagos/[id]/route.ts']
.forEach(route => files[`app/api/${route}`] = placeholderApi);

// Pages & Layouts
files['app/(auth)/login/page.tsx'] = placeholderComponent('LoginPage');
files['app/(auth)/layout.tsx'] = `export default function AuthLayout({ children }: { children: React.ReactNode }) { return <div className="min-h-screen bg-[#0B0F1A] text-white">{children}</div>; }`;
files['app/(dashboard)/dashboard/page.tsx'] = placeholderComponent('DashboardPage');
files['app/(dashboard)/clientes/page.tsx'] = placeholderComponent('ClientesPage');
files['app/(dashboard)/clientes/[id]/page.tsx'] = placeholderComponent('ClienteDetallePage');
files['app/(dashboard)/agentes/page.tsx'] = placeholderComponent('AgentesPage');
files['app/(dashboard)/prestamos/[id]/page.tsx'] = placeholderComponent('PrestamoDetallePage');
files['app/(dashboard)/layout.tsx'] = `export default function DashboardLayout({ children }: { children: React.ReactNode }) { return <div className="min-h-screen bg-[#0B0F1A] text-white flex"><aside className="w-64 border-r border-gray-800 p-4">Sidebar Placeholder</aside><main className="flex-1 p-8">{children}</main></div>; }`;
files['app/page.tsx'] = `import { redirect } from 'next/navigation';\nexport default function Home() {\n  redirect('/dashboard');\n}`;

// Components
const uiComponents = ['Button', 'Card', 'Modal', 'Input', 'Select', 'Badge', 'ProgressBar', 'Table'];
uiComponents.forEach(c => files[`components/ui/${c}.tsx`] = placeholderComponent(`UI_${c}`));

const layoutComponents = ['Sidebar', 'Header', 'MobileNav'];
layoutComponents.forEach(c => files[`components/layout/${c}.tsx`] = placeholderComponent(`Layout_${c}`));

const dashComponents = ['StatCard', 'LoanProgressList', 'RecentPayments', 'RevenueChart'];
dashComponents.forEach(c => files[`components/dashboard/${c}.tsx`] = placeholderComponent(`Dashboard_${c}`));

const clientComponents = ['ClientCard', 'ClientForm', 'ClientList'];
clientComponents.forEach(c => files[`components/clientes/${c}.tsx`] = placeholderComponent(`Clientes_${c}`));

const agentComponents = ['AgentCard', 'AgentForm', 'AgentStats'];
agentComponents.forEach(c => files[`components/agentes/${c}.tsx`] = placeholderComponent(`Agentes_${c}`));

const loanComponents = ['LoanCard', 'LoanForm', 'PaymentForm', 'PaymentHistory'];
loanComponents.forEach(c => files[`components/prestamos/${c}.tsx`] = placeholderComponent(`Prestamos_${c}`));

// Lib
files['lib/supabase/client.ts'] = `import { createBrowserClient } from '@supabase/ssr'\n\nexport function createClient() {\n  return createBrowserClient(\n    process.env.NEXT_PUBLIC_SUPABASE_URL!,\n    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!\n  )\n}`;
files['lib/supabase/server.ts'] = `// TODO: Setup server client with cookies`;
files['lib/supabase/middleware.ts'] = `// TODO: Setup middleware client`;

files['lib/store/useAppStore.ts'] = `import { create } from 'zustand';\n\ntype AppState = {\n  isLoading: boolean;\n  setLoading: (loading: boolean) => void;\n};\n\nexport const useAppStore = create<AppState>((set) => ({\n  isLoading: false,\n  setLoading: (loading) => set({ isLoading: loading }),\n}));`;

files['lib/utils/currency.ts'] = `export function formatDOP(amount: number): string {\n  return new Intl.NumberFormat('es-DO', {\n    style: 'currency',\n    currency: 'DOP',\n  }).format(amount);\n}\n\nexport function parseDOP(value: string): number {\n  return Number(value.replace(/[^0-9.-]+/g, ''));\n}\n\nexport function formatPct(value: number): string {\n  return value.toFixed(2) + "%";\n}\n`;

files['lib/utils/dates.ts'] = `// TODO: Date helpers using date-fns`;

files['lib/utils/loans.ts'] = `import { Loan, Payment, Agent } from '@prisma/client';\nimport { isBefore, addDays, addWeeks, addMonths } from 'date-fns';\nimport { LoanWithCalculations } from '../types';\n\nexport function calcLoanTotals(loan: Loan, payments: Payment[]): LoanWithCalculations {\n  const totalToPay = loan.amount + (loan.amount * (loan.interestPct / 100));\n  const totalPaid = payments.reduce((acc, p) => acc + p.amount, 0);\n  const balance = totalToPay - totalPaid;\n  const progressPct = totalToPay > 0 ? (totalPaid / totalToPay) * 100 : 0;\n  return { ...loan, totalToPay, totalPaid, balance, progressPct };\n}\n\nexport function calcInstallmentAmount(loan: Loan): number {\n  const totalToPay = loan.amount + (loan.amount * (loan.interestPct / 100));\n  return loan.numPayments > 0 ? totalToPay / loan.numPayments : 0;\n}\n\nexport function getNextPaymentDate(loan: Loan, payments: Payment[]): Date | null {\n  if (payments.length >= loan.numPayments) return null;\n  let date = new Date(loan.startDate);\n  for (let i = 0; i < payments.length + 1; i++) {\n    if (loan.frequency === 'semanal') date = addWeeks(date, 1);\n    else if (loan.frequency === 'quincenal') date = addDays(date, 15);\n    else if (loan.frequency === 'mensual') date = addMonths(date, 1);\n  }\n  return date;\n}\n\nexport function isLoanOverdue(loan: Loan, payments: Payment[]): boolean {\n  const nextDate = getNextPaymentDate(loan, payments);\n  if (!nextDate) return false;\n  return isBefore(nextDate, new Date());\n}\n\nexport function calcAgentCommission(agent: Agent, loans: Loan[]): number {\n  return loans.reduce((acc, loan) => {\n    const interest = loan.amount * (loan.interestPct / 100);\n    return acc + (interest * (agent.commissionPct / 100));\n  }, 0);\n}\n`;

files['lib/types/index.ts'] = `import { Prisma } from '@prisma/client';\n\nexport type { User, Agent, Client, Loan, Payment } from '@prisma/client';\n\nexport type LoanWithCalculations = Prisma.LoanGetPayload<{}> & {\n  totalToPay: number;\n  totalPaid: number;\n  balance: number;\n  progressPct: number;\n};\n\nexport type AgentWithStats = Prisma.AgentGetPayload<{}> & {\n  clientCount: number;\n  totalManaged: number;\n  commissionEarned: number;\n};\n\nexport type DashboardStats = {\n  totalLent: number;\n  totalBalance: number;\n  totalCollected: number;\n  activeLoans: number;\n};\n`;

files['prisma/schema.prisma'] = `generator client {\n  provider = "prisma-client-js"\n}\n\ndatasource db {\n  provider  = "postgresql"\n  url       = env("DATABASE_URL")\n  directUrl = env("DIRECT_URL")\n}\n\nmodel User {\n  id        String   @id @default(uuid())\n  email     String   @unique\n  name      String\n  createdAt DateTime @default(now())\n  agents    Agent[]\n  clients   Client[]\n}\n\nmodel Agent {\n  id              String   @id @default(uuid())\n  name            String\n  phone           String\n  commissionPct   Float\n  userId          String\n  user            User     @relation(fields: [userId], references: [id])\n  clients         Client[]\n  createdAt       DateTime @default(now())\n  updatedAt       DateTime @updatedAt\n}\n\nmodel Client {\n  id        String   @id @default(uuid())\n  name      String\n  phone     String\n  address   String?\n  notes     String?\n  agentId   String?\n  agent     Agent?   @relation(fields: [agentId], references: [id])\n  userId    String\n  user      User     @relation(fields: [userId], references: [id])\n  loans     Loan[]\n  createdAt DateTime @default(now())\n  updatedAt DateTime @updatedAt\n}\n\nmodel Loan {\n  id          String      @id @default(uuid())\n  amount      Float\n  interestPct Float\n  startDate   DateTime\n  frequency   String      // "semanal" | "quincenal" | "mensual" | "libre"\n  numPayments Int\n  status      String      @default("active") // "active" | "completed" | "defaulted"\n  clientId    String\n  client      Client      @relation(fields: [clientId], references: [id])\n  payments    Payment[]\n  createdAt   DateTime    @default(now())\n  updatedAt   DateTime    @updatedAt\n}\n\nmodel Payment {\n  id        String   @id @default(uuid())\n  amount    Float\n  date      DateTime\n  note      String?\n  loanId    String\n  loan      Loan     @relation(fields: [loanId], references: [id])\n  createdAt DateTime @default(now())\n}\n`;

files['.env.local.example'] = `NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url\nNEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key\nSUPABASE_SERVICE_ROLE_KEY=your_service_role_key\nDATABASE_URL=your_postgresql_connection_string\nDIRECT_URL=your_direct_postgresql_connection_string`;

files['tailwind.config.ts'] = `import type { Config } from "tailwindcss";\n\nconst config: Config = {\n  content: [\n    "./pages/**/*.{js,ts,jsx,tsx,mdx}",\n    "./components/**/*.{js,ts,jsx,tsx,mdx}",\n    "./app/**/*.{js,ts,jsx,tsx,mdx}",\n  ],\n  theme: {\n    extend: {\n      colors: {\n        background: "#0B0F1A",\n        foreground: "#ffffff",\n        accent: "#F59E0B",\n      },\n    },\n  },\n  plugins: [],\n};\nexport default config;`;

files['app/globals.css'] = `@tailwind base;\n@tailwind components;\n@tailwind utilities;\n\n:root {\n  --background: #0B0F1A;\n  --foreground: #ffffff;\n  --accent: #F59E0B;\n}\n\n@media (prefers-color-scheme: dark) {\n  :root {\n    --background: #0B0F1A;\n    --foreground: #ffffff;\n    --accent: #F59E0B;\n  }\n}\n\nbody {\n  color: var(--foreground);\n  background: var(--background);\n}\n`;

files['supabase/migrations/001_initial_schema.sql'] = `-- CREATE ENUMS
CREATE TYPE loan_frequency AS ENUM ('semanal', 'quincenal', 'mensual', 'libre');
CREATE TYPE loan_status AS ENUM ('active', 'completed', 'defaulted');

-- CREATE TABLES (Assuming Prisma syncs schema, but this is the raw SQL version for Supabase)
-- To enable RLS on Prisma-generated tables, we do it here:
ALTER TABLE "User" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Agent" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Client" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Loan" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Payment" ENABLE ROW LEVEL SECURITY;

-- POLICIES
CREATE POLICY "Users can view their own agents" ON "Agent" FOR SELECT USING (auth.uid()::text = "userId");
CREATE POLICY "Users can view their own clients" ON "Client" FOR SELECT USING (auth.uid()::text = "userId");

-- INDEXES
CREATE INDEX idx_client_userid ON "Client"("userId");
CREATE INDEX idx_loan_clientid ON "Loan"("clientId");
CREATE INDEX idx_payment_loanid ON "Payment"("loanId");

-- TRIGGER FOR UPDATED AT
CREATE OR REPLACE FUNCTION update_modified_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW."updatedAt" = now();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_agent_modtime BEFORE UPDATE ON "Agent" FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
CREATE TRIGGER update_client_modtime BEFORE UPDATE ON "Client" FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
CREATE TRIGGER update_loan_modtime BEFORE UPDATE ON "Loan" FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
`;

files['supabase/seed.sql'] = `-- SEED DATA
INSERT INTO "User" (id, email, name, "createdAt") VALUES 
('11111111-1111-1111-1111-111111111111', 'admin@prestatrack.com', 'Admin', NOW());

INSERT INTO "Agent" (id, name, phone, "commissionPct", "userId", "createdAt", "updatedAt") VALUES 
('22222222-2222-2222-2222-222222222222', 'Agente 1', '809-555-0001', 10, '11111111-1111-1111-1111-111111111111', NOW(), NOW()),
('33333333-3333-3333-3333-333333333333', 'Agente 2', '809-555-0002', 12.5, '11111111-1111-1111-1111-111111111111', NOW(), NOW());

INSERT INTO "Client" (id, name, phone, "userId", "agentId", "createdAt", "updatedAt") VALUES 
('44444444-4444-4444-4444-444444444441', 'Cliente 1', '809-555-1001', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', NOW(), NOW()),
('44444444-4444-4444-4444-444444444442', 'Cliente 2 (Sin Agente)', '809-555-1002', '11111111-1111-1111-1111-111111111111', NULL, NOW(), NOW());

-- Add loans and payments accordingly
INSERT INTO "Loan" (id, amount, "interestPct", "startDate", frequency, "numPayments", status, "clientId", "createdAt", "updatedAt") VALUES
('55555555-5555-5555-5555-555555555551', 10000, 15, NOW(), 'mensual', 6, 'active', '44444444-4444-4444-4444-444444444441', NOW(), NOW());

INSERT INTO "Payment" (id, amount, date, "loanId", "createdAt") VALUES
('66666666-6666-6666-6666-666666666661', 1916.67, NOW(), '55555555-5555-5555-5555-555555555551', NOW());
`;

files['docs/manual-usuario.md'] = `# Manual de Usuario PrestaTrack\n\n## Introducción\nBienvenido a PrestaTrack, el sistema definitivo de gestión de préstamos personales.\n\n## Gestión de Clientes\nAñade, edita y gestiona tus clientes desde el dashboard principal.\n`;
files['docs/guia-desarrollador.md'] = `# Guía del Desarrollador\n\n## Arquitectura\nNext.js 14 App Router, Supabase, Prisma ORM, TailwindCSS.\n\n## Setup Local\n1. Clonar repo\n2. \`npm install\`\n3. \`npx prisma db push\`\n`;
files['docs/api-reference.md'] = `# Referencia API\n\n## \`GET /api/clientes\`\nRetorna todos los clientes del usuario autenticado.\n`;
files['docs/CHANGELOG.md'] = `# Changelog\n\n## [0.1.0] - Initial Release\n- Implementación inicial del sistema de préstamos\n- Dashboards, cálculos, base de datos y UI base configurados\n`;
files['README.md'] = `# PrestaTrack\n\n![Version](https://img.shields.io/badge/version-0.1.0-blue) ![License](https://img.shields.io/badge/license-MIT-green)\n\nSistema de gestión de préstamos personales con soporte para agentes/cobradores, desplegable en Vercel con base de datos Supabase.\n\n## Quick Start\n1. Clone the repo\n2. Configure \`.env.local\`\n3. \`npm install\`\n4. \`npx prisma generate\`\n5. \`npm run dev\`\n`;

files['lib/validations/cliente.schema.ts'] = `import { z } from 'zod';\nexport const clienteSchema = z.object({ name: z.string().min(1), phone: z.string().min(1) });`;
files['lib/validations/agente.schema.ts'] = `import { z } from 'zod';\nexport const agenteSchema = z.object({ name: z.string().min(1), commissionPct: z.number().min(0) });`;
files['lib/validations/prestamo.schema.ts'] = `import { z } from 'zod';\nexport const prestamoSchema = z.object({ amount: z.number().min(1), interestPct: z.number() });`;
files['lib/validations/pago.schema.ts'] = `import { z } from 'zod';\nexport const pagoSchema = z.object({ amount: z.number().min(1) });`;

files['lib/hooks/useClientes.ts'] = `// TODO: SWR / React Query hook for clients`;
files['lib/hooks/useAgentes.ts'] = `// TODO: SWR / React Query hook for agents`;
files['lib/hooks/usePrestamos.ts'] = `// TODO: SWR / React Query hook for loans`;
files['lib/hooks/usePagos.ts'] = `// TODO: SWR / React Query hook for payments`;

files['middleware.ts'] = `import { NextResponse } from 'next/server'\nimport type { NextRequest } from 'next/server'\n\nexport function middleware(request: NextRequest) {\n  return NextResponse.next()\n}\n\nexport const config = {\n  matcher: [\n    '/((?!_next/static|_next/image|favicon.ico|.*\\\\.(?:svg|png|jpg|jpeg|gif|webp)$).*)',\n  ],\n}\n`;

Object.keys(files).forEach(filepath => {
  fs.writeFileSync(path.join(projectRoot, filepath), files[filepath]);
});

console.log('Project setup complete.');
