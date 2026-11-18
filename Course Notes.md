# Course Notes

These are the course notes for _Programming Foundations: Databases for AI-Augmented Developers_, a LinkedIn Learning video course.

## Using the sample database

The sample database for this course is provided in several different formats, so you can follow along with the course in many popular database management systems. You can find the database files in the Databases directory in this repository.

### SQLite (Recommended)

In the course, I use [DB Browser for SQLite](https://sqlitebrowser.org) to work with the sample database.

That software is available for Windows, macOS, and Linux, and it's free. So, I recommend that you use that if you don't have another database management system to use. It allows you to open and work with a file-based version of the sample database.

To use the sample database with this software:

- Download and install the software from the link above
- Download `restaurant.db` from this repository
- Open DB Browser for SQLite and use File > Open to open the `restaurant.db` file
- Find the Execute SQL tab to open a script editor window

If you make changes to the database that you want to save, commit them before closing the database file by finding the File item in the menu and clicking Write Changes. Otherwise, changes to the database will not be saved.

A generation script (`restaurant_sqlite.sql`) is also included in case you'd like to recreate the sample database from scratch in SQLite.

### DuckDB

DuckDB is a file-based database solution that's easy to work with on a local system. There are a few software solutions out there that can open a DuckDB file, but I recommend the Community Edition of [DBeaver](https://dbeaver.io), which can be installed on Windows, macOS, and Linux for free.

To use the sample database with this software:

- Download and install the software from the link above
- Open the software and complete the onboarding steps
- Download `restaurant.duckdb` from this repository
- In DBeaver, use File > Open to open the `restaurant.duckdb` file
- Select 'Open as Database'
- You will be prompted to install the DuckDB driver, so complete that process
- Right-click the database on the left sidebar and choose SQL Editor > New SQL Script to open a script editor window
- Press Ctrl+Enter to run SQL code in the editor

A generation script (`restaurant_duckdb.sql`) is also included in case you'd like to recreate the sample database from scratch in DuckDB.

### Microsoft SQL Server

To follow along with Microsoft SQL Server, you'll need to have a SQL Server set up and available. This could be a remote server or a server hosted locally on your system. You can find a suitable version of the software from the [SQL Server Downloads](https://www.microsoft.com/en-us/sql-server/sql-server-downloads) page.

To connect to the SQL Server, you'll need software like [SQL Server Management Studio](https://learn.microsoft.com/en-us/ssms/install/install).

To use the sample database with this software:

- Download and install the software from the links above
- Open SQL Server Management Studio and connect to your database server as appropriate
- In the left sidebar, find your server, select Databases, right-click, and select 'New Database...'
- Name the new database `restaurant`
- With the restaurant database selected, find File > Open > File, and open the file `restaurant_sqlserver.sql`
- Find the Execute button to run the script and create the tables for the database
- Right-click the restaurant database and click New Query to open a script editor window

### MySQL / MariaDB

To follow along with MySQL or MariaDB, you'll need a MySQL or MariaDB server set up and available.

You can find suitable versions of MySQL and MariaDB from the [MySQL Downloads](https://dev.mysql.com/downloads/) and [MariaDB Downloads](https://mariadb.org/download/) pages, respectively.

To use the sample database with your chosen software:

- Open your chosen database management software
- Download the `restaurant_mysql.sql` file from this repository
- In your database management software, create a new database called `restaurant`
- Open the `restaurant_mysql.sql` file and run it to create the tables for the database
- Open a new SQL editor window to run queries

### PostgreSQL

To follow along with PostgreSQL, you'll need a PostgreSQL server set up and available. You can find a suitable version of the software from the [PostgreSQL Downloads](https://www.postgresql.org/download/) page.

To use the sample database with PostgreSQL:

- Download and install the software from the link above
- Open your PostgreSQL client and connect to your database server as appropriate
- Create a new database called `restaurant`
- Download the `restaurant_postgres.sql` file from this repository
- Open the `restaurant_postgres.sql` file and run it to create the tables for the database
- Open a new SQL editor window to run queries

## Explore the sample database

Below are the SQL queries used in the course.

_Note: These queries are written in SQLite syntax and may need minor adjustments depending on your database system. Ask your favorite AI tool for help translating them if needed._

### _Creating tables_

```sql
CREATE TABLE Staff (
    StaffID    INTEGER PRIMARY KEY NOT NULL,
    FirstName  VARCHAR(200) NOT NULL,
    LastName   VARCHAR(200) NOT NULL,
    Role       VARCHAR(50),
    HireDate   DATE NOT NULL
);
```

### _Writing SQL queries_

```sql
SELECT * FROM Customers;
```

```sql
SELECT * FROM Dishes;
```

```sql
SELECT Name FROM Dishes;
```

```sql
SELECT FirstName, LastName, Email FROM Customers;
```

### _Narrowing query results_

```sql
SELECT FirstName, LastName, State FROM Customers;
```

```sql
SELECT FirstName, LastName, State FROM Customers WHERE State = 'CA';
```

```sql
SELECT FirstName, LastName, State FROM Customers WHERE State = 'CA' OR State = 'CO';
```

```sql
SELECT FirstName, LastName, State FROM Customers WHERE State LIKE 'C%';
```

```sql
SELECT CustomerID, FirstName, LastName, State FROM Customers WHERE FirstName = 'Taylor';
```

```sql
SELECT * FROM Reservations;
```

```sql
SELECT * FROM Reservations WHERE Date > '2026-02-06' AND Date < '2026-02-07';
```

```sql
SELECT * FROM Reservations WHERE Date BETWEEN '2026-02-06' AND '2026-02-07';
```

### _Sorting results_

```sql
SELECT * FROM Dishes ORDER BY Name;
```

```sql
SELECT * FROM Dishes ORDER BY Name ASC;
```

```sql
SELECT * FROM Dishes ORDER BY Name DESC;
```

```sql
SELECT * FROM Dishes ORDER BY Price;
```

```sql
SELECT * FROM Reservations ORDER BY Date;
```

```sql
SELECT * FROM Reservations WHERE Date > '2026-02-06' AND Date < '2026-02-07';
```

```sql
SELECT * FROM Reservations 
WHERE Date > '2026-02-06' AND Date < '2026-02-07'
ORDER BY Date;
```

### _Aggregate functions_

```sql
SELECT COUNT(FirstName) FROM Customers;
```

```sql
SELECT COUNT(FirstName) FROM Customers WHERE State = 'CA';
```

```sql
SELECT SUM(Price) FROM Dishes;
```

```sql
SELECT SUM(Price), AVG(Price) FROM Dishes;
```

```sql
SELECT SUM(Price), AVG(Price), MIN(Price), MAX(Price) FROM Dishes;
```

### _Joining tables_

```sql
SELECT FirstName, LastName, FavoriteDish FROM Customers;
```

```sql
SELECT FirstName, LastName, FavoriteDish FROM Customers
JOIN Dishes;
```

```sql
SELECT FirstName, LastName, FavoriteDish FROM Customers
JOIN Dishes ON Customers.FavoriteDish = Dishes.DishID;
```

```sql
SELECT FirstName, LastName, FavoriteDish, Dishes.Name FROM Customers
JOIN Dishes ON Customers.FavoriteDish = Dishes.DishID;
```

```sql
SELECT FirstName, LastName, FavoriteDish, Dishes.DishID, Dishes.Name FROM Customers
JOIN Dishes ON Customers.FavoriteDish = Dishes.DishID;
```

```sql
SELECT Customers.FirstName, Customers.LastName, Dishes.Name FROM Customers
JOIN Dishes ON Customers.FavoriteDish = Dishes.DishID;
```

```sql
SELECT * FROM Reservations;
```

```sql
SELECT 
    Customers.FirstName, 
    Customers.LastName, 
    Reservations.Date,
    Reservations.PartySize
FROM Customers
JOIN Reservations ON Reservations.CustomerID = Customers.CustomerID
ORDER BY Reservations.Date;
```

```sql
SELECT
    OrdersDishes.OrderID,
    Orders.OrderDate,
    Customers.FirstName,
    Customers.LastName,
    Customers.Phone, GROUP_CONCAT(Dishes.Name, ', ') AS Items,
    COUNT(OrdersDishes.DishID) AS Qty,
    SUM(Dishes.Price) AS Total
FROM OrdersDishes
JOIN Dishes ON OrdersDishes.DishID = Dishes.DishID
JOIN Orders ON Orders.OrderID = OrdersDishes.OrderID
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
GROUP BY Orders.OrderID;
```

### _Modifying data_

```sql
INSERT INTO Staff (FirstName, LastName, Role, HireDate) VALUES
    ('Marisol', 'Quinlan', 'Head Chef', '2021-03-15');
```

```sql
INSERT INTO Staff (FirstName, LastName, Role, HireDate) VALUES
    ('Devon', 'Arkwright', 'Sous Chef', '2023-08-01'),
    ('Priya', 'Halvorsen', 'Server', '2025-05-20');
```

```sql
SELECT * FROM Customers WHERE FirstName = 'Taylor' AND LastName = 'Jenkins';
```

```sql
UPDATE Customers SET Email = 'tjenkins@landonhotel.com' WHERE CustomerID = 4;
```

```sql
SELECT * FROM Customers WHERE FirstName = 'Taylor';
```

```sql
DELETE FROM Customers WHERE CustomerID = 26;
```

```sql
SELECT * FROM Customers WHERE FirstName = 'Taylor';
```

## Recommended resources

[Falsehoods Programmers Believe About Names](https://www.kalzumeus.com/2010/06/17/falsehoods-programmers-believe-about-names/)

[SQL Foundations (Video Course)](https://scottsimpson.net/posts/sql-foundations)

[Hands-On SQL Challenges: Test Your Knowledge](https://www.linkedin.com/learning/hands-on-sql-challenges-test-your-knowledge)

[SQL Practice: Window Functions](https://www.linkedin.com/learning/sql-practice-window-functions)

[Advanced SQL Practice: DELETE Operations](https://www.linkedin.com/learning/advanced-sql-practice-delete-operations)

[Advanced SQL Practice: Manage Tables](https://www.linkedin.com/learning/advanced-sql-practice-manage-tables)

[Advanced SQL Practice: INSERT Operations](https://www.linkedin.com/learning/advanced-sql-practice-insert-operations)

[Advanced SQL Practice: UPDATE Database Records](https://www.linkedin.com/learning/advanced-sql-practice-update-database-records)

[Advanced SQL Practice: Schema Changes](https://www.linkedin.com/learning/advanced-sql-practice-schema-changes)

## AI tool practice suggestions

Here are some recommendations for practicing with AI tools:

### Ask a chatbot to explain a SQL query

You can provide a SQL query to a chatbot and ask it to explain what the query does, step by step. This can help you understand complex queries and learn how different SQL clauses work together. For example, you could ask:

```
Explain the following SQL query:
SELECT Orders.OrderID, Customers.FirstName, Customers.LastName
FROM Orders
JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
```

```
Explain the query step by step. Provide a diagram to illustrate the relationships between tables.
SELECT
    OrdersDishes.OrderID,
    Orders.OrderDate,
    Customers.FirstName,
    Customers.LastName,
    Customers.Phone, GROUP_CONCAT(Dishes.Name, ', ') AS Items,
    COUNT(OrdersDishes.DishID) AS Qty,
    SUM(Dishes.Price) AS Total
FROM OrdersDishes
JOIN Dishes ON OrdersDishes.DishID = Dishes.DishID
JOIN Orders ON Orders.OrderID = OrdersDishes.OrderID
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
GROUP BY Orders.OrderID;
```

### Ask for a simple database based on a short prompt

You can ask a chatbot to generate a simple database schema based on a short prompt. For example, you could ask:

```
Help me build a database schema for a home library with tables for Books, Authors, and Notes.
```

```
Create an inventory management database with tables for Products, Suppliers, and Stock Levels.
```

```
Build a recipe management database for a home cook.
```

### Ask for incorrect SQL or table layouts

You can ask a chatbot to generate incorrect SQL queries or table layouts and then try to identify and correct the mistakes. This can help you improve your debugging skills and deepen your understanding of SQL syntax and database design. For example, you could ask:

```
Generate an incorrect SQL query to select all columns from a Customers table where the FirstName is 'Taylor'.
```

```
Generate tables that violate normal form rules.
```

```
Quiz me on identifying incorrect SQL queries or table layouts. Provide explanations for the mistakes.
```

### Ask for recommendations to improve a schema

You can ask a chatbot to review a database schema and suggest improvements. This can help you learn best practices for database design and normalization. For example, you could ask:

```
Review the following database schema and suggest improvements:
Tables:
Books(BookID, Title, AuthorID)
Authors(AuthorID, FirstName, LastName)
Borrowers(BorrowerID, FirstName, LastName)
```

```
How can I improve this schema?
Tables:
Recipes(RecipeID, Title, Description)
Ingredients(IngredientID, Name, Quantity, RecipeID)
Instructions(InstructionID, StepNumber, Description, RecipeID)
```

### Ask to expand an existing database

You can ask a chatbot to expand an existing database schema by adding new tables, columns, or relationships. This can help you practice evolving a database design as requirements change. For example, you could ask:

```
Expand the restaurant database by adding a table for reviews and linking it to the existing tables.
```

### Ask to translate SQL from one dialect to another

You can ask a chatbot to translate SQL queries from one SQL dialect to another, such as from MySQL to PostgreSQL or from SQL Server to SQLite. This can help you understand the differences between SQL dialects and practice writing portable SQL. For example, you could ask:

```
Translate this SQLite statement to T-SQL:

SELECT Orders.OrderID, Orders.OrderDate, Customers.LastName,
       IFNULL(Customers.Phone, 'n/a') AS Phone
FROM Orders
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
WHERE Orders.OrderDate >= date('now', '-30 days')
ORDER BY Orders.OrderDate DESC
LIMIT 5;
```

```
Translate the following MySQL query to PostgreSQL:

SELECT `o`.`OrderID`,
       CONCAT(c.FirstName, ' ', c.LastName) AS Customer,
       DATE_FORMAT(o.OrderDate, '%M %e, %Y') AS OrderDay,
       GROUP_CONCAT(d.Name ORDER BY d.Name SEPARATOR ', ') AS Items,
       IFNULL(c.Phone, 'n/a') AS Phone,
       SUM(d.Price) AS Total
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrdersDishes od ON od.OrderID = o.OrderID
JOIN Dishes d ON d.DishID = od.DishID
WHERE o.OrderDate >= CURDATE() - INTERVAL 30 DAY
GROUP BY o.OrderID
ORDER BY Total DESC
LIMIT 10, 10;
```

### Ask to generate realistic sample data

You can ask a chatbot to generate realistic sample data for your database tables. This can help you test your queries and practice working with data. For example, you could ask:

```
Generate realistic sample data for the library tables: Books, Authors, and Notes.
```

```
Generate a table of 50 fictional customers and their associated orders.
```

```
Generate realistic sample data for the recipe management database: Recipes, Ingredients, and Instructions.
```