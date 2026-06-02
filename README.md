# BookMyDoctor

**BookMyDoctor** is a full-stack hospital appointment management system built with Java Servlets and JSP. It connects three roles—**Admin**, **Doctor**, and **Patient**—so clinics can manage specialists and staff while patients book and track appointments online.

---

## Features

### Admin
- Secure admin dashboard with live counts (doctors, patients, appointments, specialists)
- Add and manage medical **specialists** (departments)
- **Add, edit, and delete** doctor profiles
- View **all patient appointments** across the hospital

### Doctor
- Personal dashboard with appointment statistics
- View and manage **assigned patient appointments**
- **Edit profile** (name, qualification, specialist, contact details)
- **Change password**
- Add **treatment comments / prescriptions** per appointment

### Patient (User)
- **Self-registration** and login
- **Book appointments** with available doctors
- **View appointment history** and status
- **Change password**

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | Java 17, Jakarta Servlet 6, JSP, JSTL |
| Frontend | HTML, CSS, Bootstrap 5, Font Awesome |
| Database | MySQL 8 |
| Build | Apache Maven |
| Server | Apache Tomcat 10.1+ or 11 (Jakarta EE) |

---

## Project Structure

```
BookMyDoctor/
├── database/
│   └── hospital.sql              # Database schema
├── pom.xml                       # Maven build config
├── README.md
└── src/main/
    ├── java/com/bookmydoctor/
    │   ├── admin/servlet/        # Admin login, doctors, specialists
    │   ├── doctor/servlet/       # Doctor login, profile, comments
    │   ├── user/servlet/         # Registration, login, appointments
    │   ├── dao/                  # JDBC data access layer
    │   ├── db/                   # Database connection
    │   └── entity/               # Domain models
    └── webapp/
        ├── admin/                # Admin JSP pages
        ├── doctor/               # Doctor JSP pages
        ├── component/            # Shared navbar, footer, CSS
        ├── img/                  # Static images
        └── WEB-INF/web.xml
```

---

## Prerequisites

Before you begin, install:

- [JDK 17](https://adoptium.net/) or newer  
- [Apache Maven 3.9+](https://maven.apache.org/download.cgi)  
- [MySQL 8](https://dev.mysql.com/downloads/mysql/)  
- [Apache Tomcat 10.1+ or 11](https://tomcat.apache.org/download-10.cgi) — **required** (Jakarta EE; Tomcat 9 will not work)

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/BookMyDoctor.git
cd BookMyDoctor
```

### 2. Create the database

```bash
mysql -u root -p < database/hospital.sql
```

This creates the `hospital` database and tables: `specialist`, `user_details`, `doctor`, and `appointment`.

### 3. Configure database connection

Edit `src/main/java/com/bookmydoctor/db/DBConnection.java` and set your MySQL credentials:

```java
private static final String URL = "jdbc:mysql://localhost:3306/hospital";
private static final String USER = "root";
private static final String PASSWORD = "your_mysql_password";
```

### 4. Build the application

```bash
mvn clean package
```

The deployable WAR file is generated at:

```
target/BookMyDoctor.war
```

### 5. Deploy to Tomcat

1. Copy `target/BookMyDoctor.war` into Tomcat’s `webapps/` folder.  
2. Start Tomcat.  
3. Open the app in your browser:

```
http://localhost:8080/BookMyDoctor/
```

> **Tip:** If you redeploy, remove the old `webapps/BookMyDoctor/` folder and the previous `.war` before copying the new WAR.

---

## Demo Credentials

| Role | Email | Password | Notes |
|------|-------|----------|--------|
| **Admin** | `admin@gmail.com` | `admin` | Hardcoded in application (no DB entry) |
| **Doctor** | — | — | Create via **Admin → Doctor → Add Doctor** |
| **Patient** | — | — | Use **USER → Sign up**, then log in |

### Suggested first-time flow

1. Log in as **Admin** and add at least one **Specialist**.  
2. Add a **Doctor** with email and password.  
3. Log out, open **USER**, and **register** a patient account.  
4. Book an appointment as the patient.  
5. Log in as the **Doctor** to view the appointment and add a treatment comment.

---

## Application URLs

| Page | URL |
|------|-----|
| Home | `/BookMyDoctor/` or `/BookMyDoctor/index.jsp` |
| Admin login | `/BookMyDoctor/admin_login.jsp` |
| Doctor login | `/BookMyDoctor/doctor_login.jsp` |
| User login | `/BookMyDoctor/user_login.jsp` |
| User signup | `/BookMyDoctor/signup.jsp` |
| Book appointment | `/BookMyDoctor/user_appointment.jsp` |

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| **HTTP 500** / `TagLibraryValidator` error | Use **Tomcat 10.1+ or 11**, not Tomcat 9. Rebuild with `mvn clean package` and redeploy. |
| **Database connection failed** | Ensure MySQL is running, `hospital` DB exists, and `DBConnection.java` credentials are correct. |
| **Admin login fails** | Use exactly `admin@gmail.com` / `admin`. |
| **Doctor login fails** | Doctor must be added by admin first; use the email/password set there. |
| **Blank images on home page** | Confirm `src/main/webapp/img/` is present in the deployed WAR. |

---

## Building for production

- Change the default admin password in `AdminLoginServlet.java` before going live.  
- Use strong MySQL credentials; avoid committing real passwords to a public repo.  
- Consider externalizing DB settings via environment variables or JNDI on Tomcat.

---
---

# Author

**Khushal Durand**  

- Email: d.khushal@iitg.ac.in
- GitHub: https://github.com/ikhushaldurand
