-- Preserve numeric webhook IDs while allowing API v2 UUIDs.
BEGIN;
ALTER TABLE "sepay_transactions" ALTER COLUMN "sepayId" TYPE TEXT USING "sepayId"::text;
CREATE UNIQUE INDEX IF NOT EXISTS "sepay_transactions_accountNumber_referenceCode_key"
ON "sepay_transactions"("accountNumber", "referenceCode");
COMMIT;
