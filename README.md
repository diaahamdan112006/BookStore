# Nova Books - Online Bookstore

An ASP.NET Web Forms (.NET Framework 4.7.2) online bookstore application with a complete shopping experience, user management, and admin dashboard.

## Features

- **Catalog** - Browse, search, filter by category/price, and sort books
- **Book Detail** - View book info, ratings, reviews, and add to cart
- **Shopping Cart** - Manage items, adjust quantities, checkout
- **User Accounts** - Register, login, profile management, password reset via security questions
- **Wishlist / Book Requests** - Request books not in the store and get notified when added
- **Notifications** - Real-time alerts for order updates and fulfilled requests
- **Admin Dashboard** - 7-tab panel: overview stats, book/category CRUD, order management, user management, activity logs, book request management
- **Reviews** - Rate and review books (logged-in users)
- **Responsive Design** - CSS custom properties, Playfair Display + Inter fonts

## Tech Stack

| Layer | Technology |
|---|---|
| Language | C# (.NET Framework 4.7.2) |
| Web Framework | ASP.NET Web Forms |
| Database | SQL Server LocalDB (.mdf) |
| Data Access | Raw ADO.NET (SqlConnection / SqlCommand) |
| Authentication | Forms Auth + PBKDF2-SHA256 hashing |
| Frontend | HTML5, CSS3 (custom properties, grid/flexbox) |
| Build | MSBuild / Visual Studio |

## Project Structure

```
Bookstore/
├── App_Code/                   # Shared C# code
│   ├── Models.cs               # Data model classes
│   ├── DataAccess.cs           # Data access layer (all SQL queries)
│   └── Auth.cs                 # Password hashing & session identity
├── App_Data/                   # ASP.NET data files
├── bin/                        # Compiled output
├── Database/                   # SQL Server LocalDB files
│   ├── BookDB.mdf
│   ├── BookDB_log.ldf
│   └── SeedRealBooks.sql       # 30+ real book seed data
├── docs/                       # Page-by-page documentation (Markdown)
├── obj/                        # Intermediate build artifacts
├── Pages/                      # Application pages
│   ├── Default.aspx            # Home page (hero, featured, bestsellers)
│   ├── Books.aspx              # Catalog with search/filter/sort
│   ├── BookDetail.aspx         # Book details & reviews
│   ├── Cart.aspx               # Shopping cart
│   ├── Checkout.aspx           # Order placement
│   ├── Account.aspx            # Login / profile / order history
│   ├── Register.aspx           # User registration
│   ├── ForgotPassword.aspx     # Password reset
│   ├── Logout.aspx             # Sign out
│   ├── Wishlist.aspx           # Book requests
│   ├── Notifications.aspx      # User notifications
│   ├── Admin.aspx              # Admin dashboard (7 tabs)
│   ├── Contact.aspx            # Contact form
│   └── About.aspx              # About page
├── Properties/
│   └── AssemblyInfo.cs
├── SQL/                        # SQL migration scripts
├── Styles/
│   └── Site.css                # Complete stylesheet
├── HeaderNav.cs                # Header navigation helper
├── NavMenu.cs                  # Main menu helper
├── NotificationWidget.cs       # Notification bell widget
├── Global.asax(.cs)            # Application events
├── Web.config                  # Configuration
├── BookStore.csproj            # Project file
└── BookStore.sln               # Solution file (VS 2022)
```

## Database

The database (SQL Server LocalDB) contains 14 tables:

- **Roles, Users, Categories, Books** - Core entities
- **Cart, Orders, OrderItems, Payments** - Shopping & transactions
- **Reviews** - Book ratings
- **BookRequests, Notifications** - Wishlist/notification system
- **Suppliers, StockMovements, ActivityLogs** - Optional admin/audit features

## Setup

1. Open `BookStore.sln` in Visual Studio 2022
2. The database `Database/BookDB.mdf` auto-attaches via the connection string in `Web.config`
3. Run `SQL/SQLQuery1.sql` to create the schema and seed data (if starting fresh)
4. Build and run (F5)

Default accounts (from `SQL/ResetUsers.sql`):
- **Admin:** wael@gmail.com / password: `Wael@123`
- **Customer:** user1@gmail.com / password: `User@123`
