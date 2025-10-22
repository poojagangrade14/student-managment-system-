# JSP Student Registration & Management System

This is a simple Java Server Pages (JSP) based web application for student registration, login, search, and update operations connected with a MySQL database.

---

## 🗂 Project Files Overview

| File Name            | Description                                                     |
|----------------------|-----------------------------------------------------------------|
| `regisdemo.jsp`         | User registration form                                          |
| `regisdemo1.jsp`     | Processes registration and inserts data into MySQL table       |
| `logindemo.jsp`      | User login form                                                |
| `logindemo1.jsp`     | Validates login credentials against the database                |
| `menudemo1.jsp`      | Navigation menu included across pages                           |
| `searchdemo1.jsp`    | Search form to find student record by Roll Number (RNO)         |
| `updatedemo_form.html`| Form to input RNO for updating a record                         |
| `updatedemo1.jsp`    | Displays student data fetched from DB for editing                |
| `updatedemo2.jsp`    | Processes update form and saves changes in database             |
| `ShowAll.jsp`        | Lists all student records from the database                      |
| `abc.css`            | Styling sheet for layout, buttons, tables, and menu              |
| `bg.png`             | Background image used in the website                             |

---

## 🖥️ Features

- **User Registration & Login:** New users can register and then log in to access student records.
- **Search Student Records:** Lookup student details using Roll Number.
- **Update Records:** Modify student marks and details with form-based updates.
- **Display All Records:** View all student records in a formatted table.
- **Responsive Menu & Styling:** Navigation menu and consistent UI styling with CSS.
- **Background Image:** Uses `bg.png` for an enhanced visual background.

---

## ⚙️ Technologies Used

- JSP (Java Server Pages)
- MySQL Database
- HTML & CSS (`abc.css`)
- NetBeans IDE 8.2 (recommended)
- Java EE Server (GlassFish or equivalent)
- MySQL JDBC Driver (`mysql-connector-java.jar`)

---

## 📋 Setup Instructions

1. **Database Setup:**

   - Create a MySQL database named `pooja1`.
   - Create required tables (`regis` and `insdemo`) with appropriate columns.
   - Ensure database username and password match those in your JSP files (`root` / `root`).

2. **Project Setup:**

   - Import all files into NetBeans IDE or your preferred Java EE IDE.
   - Add MySQL JDBC driver to the project libraries.
   - Configure your Java EE server (GlassFish recommended).
   - Deploy the project to the server.

3. **Running the Project:**

   - Access the application via browser at `http://localhost:8080/your_project_name/index.html`.
   - Register a new user.
   - Log in with registered credentials.
   - Use the navigation menu to search, update, and view student records.

---

## 🎨 Styling Details

- Background image (`bg.png`) is applied to the entire page.
- Transparent and gradient backgrounds for menus, buttons, and tables.
- Rounded input fields and hover effects for interactive elements.
- Consistent color scheme with black, white, red, and blue accents.
- Navigation menu aligned to the right with inline links.

-

-- Create database
CREATE DATABASE IF NOT EXISTS pooja1;
USE pooja1;

-- Table to store registered users
CREATE TABLE IF NOT EXISTS regis (
    UNAME VARCHAR(50) PRIMARY KEY,
    PASSWORD VARCHAR(50),
    CN VARCHAR(50)
);

-- Table to store student info and marks
CREATE TABLE IF NOT EXISTS insdemo (
    RNO VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100),
    PHY INT,
    CHE INT,
    maths INT
);

## 👤 Author

Your Name Here

--pooja gangrade-

## 📜 License

Specify your license here (e.g., MIT License)

---

