# Restaurant Order Management System

A desktop application for running a quick-service sandwich shop:
managing customers, product categories, products, and orders,
backed by a SQL Server database, with a Power BI dashboard for
reporting on top.

## Overview

The app is a Windows Forms front end over a relational database.
A dashboard screen links out to dedicated screens for each part
of the domain, each one bound directly to the database through
ADO.NET typed DataSets / TableAdapters:

- **Dashboard** - main menu, one click to each management screen
- **Customers** - browse, add/edit, search by first and last name
- **Categories** - browse, add/edit, search by name
- **Products** - browse, add/edit, search by name
- **Orders** - browse, add/edit, filter by customer
- **Order details** - browse an order's line items, filter by
  order, running total calculated live from quantity x unit price

## Tech stack

| Layer          | Technology                                     |
|----------------|-------------------------------------------------|
| UI              | C# / .NET Framework 4.7.2, Windows Forms        |
| Data access     | ADO.NET typed `DataSet` + `TableAdapter`s        |
| Database        | Microsoft SQL Server (LocalDB)                   |
| Reporting       | Power BI Desktop                                 |

## Project structure

```
restaurant-database/
├── database/
│   ├── schema.sql            # creates ShopDB and seeds sample data
│   └── sample-queries.sql    # reporting queries + a stored procedure
├── docs/
│   └── Проектиране.pdf       # system design document (Bulgarian)
├── powerbi/
│   └── Събчето.pbix          # Power BI reporting dashboard
├── extras/
│   └── mysql-practice/       # earlier MySQL version of the same domain
└── src/
    └── SubwayManagementSystem/
        └── WindowsFormsApp4/ # the WinForms application
```

## Database schema

Five tables, in `database/schema.sql`:

| Table         | Key columns                                          |
|---------------|-------------------------------------------------------|
| `Customers`   | `CustomerId` PK, `FirstName`, `LastName`, `Email`, `Phone` |
| `Categories`  | `CategoryId` PK, `CategoryName`                         |
| `Products`    | `ProductId` PK, `ProductName`, `Price`, `CategoryId` FK  |
| `Orders`      | `OrderId` PK, `CustomerId` FK, `OrderDate`, `TotalAmount`, `Status` |
| `OrderDetails`| `OrderDetailId` PK, `OrderId` FK, `ProductId` FK, `Quantity`, `UnitPrice` |

`Products.CategoryId -> Categories`, `Orders.CustomerId -> Customers`,
and `OrderDetails` links `Orders` to `Products` as the order line items.

## Getting started

1. **Clone the repo** and open
   `src/SubwayManagementSystem/WindowsFormsApp4.slnx` in Visual
   Studio (2022+, with the .NET Framework 4.7.2 targeting pack).
2. **Create the database** - run `database/schema.sql` against a
   local SQL Server / LocalDB instance (SSMS or `sqlcmd`). This
   creates `ShopDB` and seeds it with sample data.
3. **Check the connection string** in
   `src/.../WindowsFormsApp4/App.config` - it defaults to
   `(localdb)\MSSQLLocalDB`, update it if your instance is named
   differently.
4. **Build and run** (F5). The dashboard opens first, with a
   tile linking to each screen.

> **Note:** the raw SQL Server data files (`.mdf`/`.ldf`) aren't
> committed - they're binary, environment-specific, and easy to
> regenerate from `schema.sql`, which is the more standard way to
> version a database. `.gitignore` already excludes them.

## Sample queries

`database/sample-queries.sql` has a few reporting-style queries
on top of the schema above - revenue by category, best-selling
products, customers with no orders yet - plus a small stored
procedure, `usp_GetOrderTotal`, that recomputes an order's total
from its line items.

## Reporting dashboard

`powerbi/Събчето.pbix` is a Power BI dashboard built on top of
`ShopDB`. Open it in Power BI Desktop and point it at your local
database to refresh the data.

## Extras

`extras/mysql-practice/` holds an earlier, simpler version of the
same kind of ordering domain, implemented directly in MySQL -
kept as a reference to show experience with a second database
engine. It's independent of the main application above.

## License

[MIT](./LICENSE)
