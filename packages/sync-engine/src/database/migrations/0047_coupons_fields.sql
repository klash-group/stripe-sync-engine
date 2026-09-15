ALTER TABLE "{{schema}}"."coupons" ADD COLUMN "currency_options" jsonb;
ALTER TABLE "{{schema}}"."coupons" ADD COLUMN "applies_to" jsonb;
