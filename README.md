# SaaS E-Commerce MySQL Lab

Multi-tenant e-commerce database built in MySQL to practice schema design, joins, aggregations, indexing, and stored procedures.

## Tables
- `users`: Customers, store owners, and admins
- `stores`: Merchant storefronts linked to owners
- `products`: Store-level product catalog and stock counts
- `orders` & `order_items`: Customer orders and individual line items
- `payments`: Transaction status and payment method logs

## Folders
- `01_schema/` - Database and table definitions
- `02_seed_data/` - Sample records for testing queries
- `03_business_queries/` - Joins, revenue reports, and analytics queries
- `04_performance_and_automation/` - Indexes, views, procedures, and triggers