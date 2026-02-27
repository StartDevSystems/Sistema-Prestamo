-- SEED DATA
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
