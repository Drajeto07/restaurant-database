# MySQL practice schema (`sqlmama`)

A smaller, earlier version of the same kind of ordering domain
(clients, products, orders, order items), built directly in
**MySQL** rather than SQL Server. It's kept here separately, as
a reference, to show hands-on experience with a second RDBMS -
it does not connect to or affect the main WinForms application.

Run [`sqlmama.sql`](./sqlmama.sql) in MySQL Workbench, the `mysql`
CLI, or any MySQL 8.0-compatible client to create and seed the
`sqlmama` database:

```bash
mysql -u root -p < sqlmama.sql
```

| Table         | Purpose                                   |
|---------------|--------------------------------------------|
| `clients`     | Customers placing orders                    |
| `products`    | Items available for purchase                |
| `orders`      | One row per order, linked to a client       |
| `order_items` | Line items linking an order to its products |

For the full-featured schema (categories, order status, contact
info) used by the actual application, see
[`../../database/schema.sql`](../../database/schema.sql).
