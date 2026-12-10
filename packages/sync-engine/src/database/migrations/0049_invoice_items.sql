-- Invoice items (Stripe object "invoiceitem").
--
-- References to customers, invoices, subscriptions, subscription items and prices are stored as
-- plain text ids with indexes instead of foreign keys. Invoice items have their own webhooks that
-- can arrive before their parent objects, and the other tables dropped their foreign keys for the
-- same reason (see 0034_remove_foreign_keys.sql). Related entities are backfilled by the sync
-- engine when `backfillRelatedEntities` is enabled.
create table if not exists "{{schema}}"."invoice_items" (
  "id" text primary key,
  "object" text,
  "amount" bigint,
  "currency" text,
  "customer" text,
  "customer_account" text,
  "date" integer,
  "description" text,
  "discountable" boolean,
  "discounts" jsonb,
  "frozen_fields" jsonb,
  "invoice" text,
  "invoicing_rules" jsonb,
  "livemode" boolean,
  "metadata" jsonb,
  "net_amount" bigint,
  "parent" jsonb,
  "period" jsonb,
  "price" text,
  "pricing" jsonb,
  "proration" boolean,
  "proration_details" jsonb,
  "quantity" bigint,
  "quantity_decimal" text,
  "subscription" text,
  "subscription_item" text,
  "tax_rates" jsonb,
  "test_clock" text,
  "unit_amount" bigint,
  "unit_amount_decimal" text,
  "last_synced_at" timestamptz,
  "updated_at" timestamptz default timezone('utc'::text, now()) not null
);

create index stripe_invoice_items_customer_idx on "{{schema}}"."invoice_items" using btree (customer);
create index stripe_invoice_items_invoice_idx on "{{schema}}"."invoice_items" using btree (invoice);
create index stripe_invoice_items_subscription_idx on "{{schema}}"."invoice_items" using btree (subscription);

create trigger handle_updated_at
    before update
    on "{{schema}}"."invoice_items"
    for each row
    execute procedure set_updated_at();
