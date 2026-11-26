# SaaS E-Commerce MySQL Engineering Lab

Enterprise-style multi-tenant SaaS e-commerce database designed to practice schema normalization, analytical SQL queries, indexing, transactions, and database automation.

## Database Architecture
- `users` — Customers, merchants, and platform admins
- `stores` — Multi-tenant merchant storefronts and subscription tiers
- `products` — Store-specific product catalogs and inventory tracking
- `orders` & `order_items` — Normalized order headers and line-item breakdowns
- `payments` — Payment methods and transaction statuses

## Project Progress (30% Complete)
- [x] `01_schema/` — Core normalized relational schema (`users`, `stores`, `products`, `orders`, `order_items`, `payments`)
- [x] `02_seed_data/` — Sample merchant, product, order, and payment records
- [ ] `03_business_queries/` — Multi-table JOINs, revenue aggregations, window functions, and CTEs
- [ ] `04_performance_and_automation/` — Composite indexing, `EXPLAIN` benchmarks, stored procedures, and triggers