ALTER TABLE "{{schema}}"."subscriptions" RENAME COLUMN "discount" TO "discounts";

ALTER TABLE "{{schema}}"."subscription_items" ADD COLUMN "discounts" jsonb;
