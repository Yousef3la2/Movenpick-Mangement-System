# Movenpick Management System

A JavaFX desktop app for a hotel front desk, backed by MySQL. It is a university team project and is not connected to Mövenpick Hotels & Resorts.

![Admin dashboard](docs/admin.png)

## What it does

**Receptionist**
- Checks guests in: picks a free room, sets the dates and calculates the total, with voucher codes.
- Checks guests out, which frees the room.
- Searches rooms and current guests.

**Admin**
- Sees today's bookings, today's income and total income, with an income chart.
- Adds, updates and deletes rooms.
- Adds and removes receptionist accounts.
- Searches the reservation report.

![Check-in form](docs/receptionist.png)

## Run it

You need JDK 19 or newer and MySQL 8.

1. Create the database, four sample rooms and the admin account:

   ```
   mysql -u root -p < sql/schema.sql
   ```

2. Set the database password. `HMS_DB_USER` (default `root`) and `HMS_DB_URL` (default `jdbc:mysql://localhost:3306/hms_db`) are optional.

   ```powershell
   $env:HMS_DB_PASSWORD = "your MySQL password"
   ```

3. Start the app from the project folder, because it loads its pictures from there:

   ```powershell
   .\mvnw.cmd javafx:run
   ```

4. Sign in as `admin` with the password `change-me-now`, then change the password in the app.

Run the tests with `.\mvnw.cmd test`.

## Security

- Passwords are stored as salted PBKDF2 hashes.
- Every query that takes input uses parameters.
- The app connects to MySQL directly, so each computer that runs it holds the database password. Use it on a trusted network only.

## Known limits

- Card payment is a form only. No payment is made and no card data is saved.
- "Update employee" opens the form with the current data but cannot save changes to an existing username.

## Built with

Java, JavaFX, FXML, MySQL and Maven, by [four contributors](https://github.com/Yousef3la2/Movenpick-Mangement-System/graphs/contributors).
