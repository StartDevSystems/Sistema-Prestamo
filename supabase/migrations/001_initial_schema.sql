-- CREATE ENUMS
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
