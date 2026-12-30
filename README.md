# Bank ATM Management System

A desktop ATM simulator written in Java, with a Swing interface and a MySQL database accessed through JDBC.

> This is a learning project. It is not secure enough for real use and is not affiliated with any bank, including the one named on its screens.

## Features

- **Account application:** a three-page form for personal details, additional details and account type, which issues a card number and PIN
- **Login** with card number and PIN
- **Deposit** and **cash withdrawal**
- **Fast cash:** preset amounts from Tk 100 to Tk 10,000, with a balance check
- **Balance enquiry**
- **Mini statement:** masked card number, transaction history and current balance
- **PIN change**

## Tech stack

| Area | Technology |
|---|---|
| Language | Java |
| Interface | Swing / AWT |
| Database | MySQL (JDBC) |
| Date picker | JCalendar |
| IDE | IntelliJ IDEA |

## Getting started

### Requirements

- Java Development Kit (the project was built with JDK 22)
- MySQL Server
- [MySQL Connector/J](https://dev.mysql.com/downloads/connector/j/) (developed with 8.0.28)
- [JCalendar](https://toedter.com/jcalendar/) (developed with `jcalendar-tz-1.3.3-4.jar`)

### Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/YoushaIbnaWoahed/Bank-s-ATM-Management-System.git
   ```

2. Create the database from the project root:

   ```bash
   mysql -u root -p -e "source schema.sql"
   ```

3. The application reads the database login from environment variables. In IntelliJ IDEA, these go in the run configuration for `Login`:

   | Variable | Value |
   |---|---|
   | `DB_PASSWORD` | Your MySQL password (required) |
   | `DB_USER` | Your MySQL username (optional, defaults to `root`) |

4. Open the `bank management system` folder in IntelliJ IDEA.
5. Add the two JAR files as module dependencies (**File → Project Structure → Modules → Dependencies**).
6. Open **Run → Edit Configurations**, add the variables from step 3 to the `Login` configuration, and run it. If `Login` isn't listed, run `Login.java` once to create it.

After submitting a new application, note the card number and PIN shown, then restart the application to log in.

## Project structure

```
schema.sql                      Database tables
bank management system/
└── src/
    ├── bank/management/system/
    │   ├── Login.java              Entry point and sign-in
    │   ├── SignupOne.java          Application: personal details
    │   ├── SignupTwo.java          Application: additional details
    │   ├── SignupThree.java        Application: account type, card and PIN
    │   ├── Tranjactions.java       Main transaction menu
    │   ├── Deposit.java
    │   ├── Withdrawl.java
    │   ├── FastCash.java
    │   ├── BalanceEnquiry.java
    │   ├── MiniStatement.java
    │   ├── PinChange.java
    │   ├── Conn.java               Database connection
    │   └── BankManagementSystem.java   Unused placeholder
    └── icons/                      Images used by the interface
```

## Known limitations

- SQL queries are built by joining strings, so the application is vulnerable to SQL injection.
- Transactions are linked to the PIN rather than the card number, and PINs are not unique, so accounts can share data.
- PINs come from a very small set of values and are stored in plain text.
- Regular cash withdrawal does not check the balance, and amounts are not validated.
- Only one selected service is saved from the application form.

## Author

[Akand Md. Yousha Ibna Woahed](https://github.com/YoushaIbnaWoahed)
