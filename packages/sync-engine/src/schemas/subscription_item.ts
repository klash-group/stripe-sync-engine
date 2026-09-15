import type { EntitySchema } from './types'

export const subscriptionItemSchema: EntitySchema = {
  properties: [
    'id',
    'object',
    'billing_thresholds',
    'created',
    'deleted',
    'metadata',
    'discounts',
    'quantity',
    'price',
    'subscription',
    'tax_rates',
    'current_period_end',
    'current_period_start',
  ],
} as const
