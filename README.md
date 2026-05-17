# CastHub

CastHub is a premium, high-end Podcast Discovery and Streaming System built on the Java Spring MVC framework, employing JDBC for persistent MySQL relational database connectivity, and utilizing custom electric neon-lime and dark charcoal matte custom CSS styling.

---

## Visual Showcase

<p align="center">
  <img src="podcast/src/main/webapp/images/landing_preview.png" width="32%" alt="Landing Page Interface"/>
  <img src="podcast/src/main/webapp/images/dashboard_preview.png" width="32%" alt="Main Streaming Dashboard"/>
  <img src="podcast/src/main/webapp/images/login_preview.png" width="32%" alt="Glassmorphic Registration"/>
</p>

---

## Features

- **Secure Session Authentication**: Sign-up, login validation, and profile management handled via `UserAuthController.java` and Java HTTPSessions.
- **Dynamic RSS Feed Parsing**: Automatic extraction of cover art (`itunes:image` tag) and media URLs (`enclosure` tag) using XML DOM parsing.
- **Keyword Search Engine**: Instant keyword search across titles, authors, and categories using named parameter JDBC queries inside `PodcastDao.java`.
- **Predefined Categorizations**: Rapid sorting by genre (e.g. Comedy, Romance, Horror) mapped with Spring controller endpoints.
- **Dark-Matte UI Elements**: High-contrast layout, responsive sidebar grid, smooth visual hover transitions, and neon-lime highlights.
- **Credentials Isolation**: Separates active TiDB/MySQL connection strings into a secure `db.properties` file excluded from Git.

---

## Tech Stack

| Layer | Component | Version / Library |
|---|---|---|
| **Backend** | Spring MVC | 6.1.8 |
| **Java Platform** | Java JDK | 17 / 21 |
| **Servlet Standard** | Jakarta EE | 10.0.0 |
| **Database Driver** | MySQL Connector/J | 8.3.0 |
| **Database** | MySQL / AWS TiDB Cloud | 8.0+ |
| **Build Tool** | Apache Maven | 3.9+ |
| **Frontend** | JSP, Custom CSS3, Vanilla JS | Google Fonts, FontAwesome |

---

## Directory Structure

```text
PodcastManagement/
├── podcast/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/mycompany/casthub/
│   │       │   ├── config/          # DBConnection.java (Spring DataSource & Template loader)
│   │       │   ├── controller/      # PodcastController.java, UserAuthController.java
│   │       │   ├── dao/             # PodcastDao.java, UserDao.java
│   │       │   └── model/           # Podcast.java, Users.java
│   │       │
│   │       ├── resources/
│   │       │   ├── db.properties            # Active database credentials (ignored by Git)
│   │       │   └── db.properties.example    # Public credentials setup template
│   │       │
│   │       └── webapp/
│   │           ├── CSS/             # Style.css (Electric neon-lime & dark matte UI)
│   │           ├── WEB-INF/
│   │           │   ├── dispatcher-servlet.xml   # Spring MVC resolvers & component scan
│   │           │   └── jsp/pages/               # JSP templates (landing, home, profile, search)
│   │           ├── images/          # Podcast cover arts and screenshot.png
│   │           └── js/              # script.js (media stream controls & modal triggers)
│   │
│   └── pom.xml                      # Maven build descriptor
│
├── LICENSE                          # MIT License
└── README.md                        # Master documentation (this file)
```

---

## Database Configuration

### 1. Database Creation
```sql
CREATE DATABASE IF NOT EXISTS user;
USE user;
```

### 2. Table Schemas
```sql
CREATE TABLE IF NOT EXISTS users (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS podcasts (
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

## Installation & Setup

### 1. Configure Local Environment
1. Navigate to: `podcast/src/main/resources/`
2. Copy `db.properties.example` and rename to `db.properties`.
3. Configure your local database credentials:
   ```properties
   db.url=jdbc:mysql://localhost:3306/user?useSSL=false&serverTimezone=UTC
   db.username=your_username
   db.password=your_password
   ```

### 2. Build the Package
Run the following inside the `podcast` folder:
```bash
mvn clean package
```

### 3. Server Launch
1. Deploy the generated `.war` file to **Tomcat 10+**.
2. Run Tomcat and open your browser at:
   ```text
   http://localhost:8081/CastHub/
   ```

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
