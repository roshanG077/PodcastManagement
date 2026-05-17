# CastHub

CastHub is a Java-based Podcast Management System designed to discover, manage, listen to podcasts, categorize members, search and stream episodes, and configure administrative settings.

The application is built using Spring MVC, JDBC, MySQL, and AJAX with a responsive frontend and role-based access control.

---

## Features

### Authentication & Authorization
- Session-based user registration and authentication
- Secured routes redirecting users to the main dashboard
- Profile settings management (change password, email, and name)

### Dashboard & Podcast Management
- Premium dark-matte sidebar and topbar layout
- Dynamic search functionality to instantly query podcasts by title or author
- Intelligent grid visualization showcasing podcasts categorized by genre (Comedy, Romance, Horror, etc.)
- Beautiful modal-based detailed view to read full podcast descriptions
- Interactive members display tracking user signups and profiles

### System Features
- Modern premium dark theme with electric neon-lime accents
- Fluid custom horizontal grid layout with custom rounded podcast artwork
- Spring MVC-driven controllers for clean routing and request mapping
- Clean Maven project layout

---

## Tech Stack

| Layer      | Technology |
|------------|------------|
| Backend    | Spring MVC Framework (Java) |
| Database   | MySQL |
| Frontend   | HTML5, CSS3, Vanilla JavaScript |
| Server     | Apache Tomcat |
| Build Tool | Apache Maven |

---

## Project Structure

```text
PodcastManagement/
├── podcast/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/mycompany/casthub/
│   │       │   ├── config/          # Database connection settings (DBConnection.java)
│   │       │   ├── controller/      # Spring MVC controllers for routing
│   │       │   ├── dao/             # Data Access Objects (MySQL queries)
│   │       │   └── model/           # Java Bean Models (Podcast, Users)
│   │       │
│   │       ├── resources/           # Spring config files (dispatcher-servlet, applicationContext)
│   │       └── webapp/
│   │           ├── CSS/             # Unified premium stylesheet (Style.css)
│   │           ├── WEB-INF/
│   │           │   └── jsp/pages/   # JSP View Templates (landing, home, profile, search)
│   │           ├── images/          # Realistic podcast cover arts and icons
│   │           ├── js/              # Client-side routing and action scripts (script.js)
│   │           └── redirect.jsp     # Dynamic startup index redirection
│   │
│   └── pom.xml                      # Maven dependency configuration
│
├── LICENSE                          # MIT License
└── README.md                        # Project documentation
```

---

## Database Configuration

### Secure Credentials Isolation
For industry-standard security and separation of configurations, database credentials are saved in a properties file (`db.properties`) inside the resources directory, which is excluded from Git tracking to prevent credential leaks.

1. Locate the configuration template in:
   ```text
   podcast/src/main/resources/db.properties.example
   ```
2. Copy or rename this file to `db.properties` in the same directory:
   ```text
   podcast/src/main/resources/db.properties
   ```
3. Open `db.properties` and configure your credentials:
   ```properties
   db.url=jdbc:mysql://localhost:3306/your_database_name
   db.username=your_username
   db.password=your_password
   ```

Create a MySQL database named:

```sql
user
```

### Table Schemas

```sql
CREATE TABLE users (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
);

CREATE TABLE podcasts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    description TEXT,
    cover_image_url VARCHAR(500),
    feed_url VARCHAR(500),
    audio_url VARCHAR(500),
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(ID) ON DELETE CASCADE
);
```

---

## Setup & Installation

### Prerequisites
- JDK 17 or higher
- Apache Tomcat 10+
- MySQL 8+ / TiDB Cloud MySQL Instance
- NetBeans, IntelliJ IDEA, or Eclipse
- Apache Maven

### Run the Project

1. Clone the repository
2. Import the project into your IDE
3. Configure Apache Tomcat Server (version 10+)
4. Create the MySQL database and run the table schema commands
5. Update database credentials in `DBConnection.java`
6. Build the Maven package and run the project

Open in browser:

```text
http://localhost:8081/CastHub/
```

## License

This project is licensed under the MIT License.
