# CareerPilot AI 🚀

### Smart Job Portal & Career Management System

CareerPilot AI is a Java-based web application designed to simplify the job search and application process. It allows users to manage their profiles, upload resumes, explore job opportunities, track applications, and receive skill-based job recommendations.

## ✨ Features

### 👤 User Module

- User Registration and Login
- Secure Password Hashing using BCrypt
- User Profile Management
- Resume Upload with PDF Validation
- Automatic Skill Extraction from Resumes
- Browse and Search Job Opportunities
- Apply for Jobs
- Track Application Status
- Skill-Based Job Recommendations

### 🛡️ Admin Module

- Admin Login
- Admin Dashboard
- Add, Edit and Delete Jobs
- Manage Registered Users
- View Job Applications
- Update Application Status

## 🛠️ Technologies Used

| Category        | Technologies               |
| --------------- | -------------------------- |
| Backend         | Java, Servlets, JDBC       |
| Frontend        | HTML, CSS, JavaScript, JSP |
| Database        | MySQL                      |
| ORM             | Hibernate                  |
| Build Tool      | Maven                      |
| Server          | Apache Tomcat 9            |
| Security        | BCrypt                     |
| PDF Processing  | Apache PDFBox              |
| Version Control | Git and GitHub             |

## 🧠 Job Recommendation System

The application includes a skill-based job recommendation feature.

- Extracts technical skills from uploaded PDF resumes.
- Compares user skills with job requirements.
- Calculates skill matching percentages.
- Displays recommended jobs based on matching skills.

## 🔐 Security Features

- BCrypt password hashing for user accounts.
- Session-based authentication.
- Session timeout configuration.
- Resume file validation.
- Protected user and admin sections.

## 📸 Application Screenshots

### 👤 User Module

**1. User Login**

[![User Login](screenshots/user_login.png)](screenshots/user_login.png)

**2. User Dashboard**

[![User Dashboard](screenshots/user_dashboard.png)](screenshots/user_dashboard.png)

**3. User Profile Management**

[![User Profile](screenshots/user_profile.png)](screenshots/user_profile.png)

**4. Resume Upload**

[![Resume Upload](screenshots/user_resume.png)](screenshots/user_resume.png)

**5. Job Search**

[![Job Search](screenshots/user_jobsearch.png)](screenshots/user_jobsearch.png)

**6. Recommended Jobs**

[![Recommended Jobs](screenshots/user_recommendedjobs.png)](screenshots/user_recommendedjobs.png)

**7. My Applications**

[![My Applications](screenshots/user_application.png)](screenshots/user_application.png)

### 🛡️ Admin Module

**1. Admin Dashboard**

[![Admin Dashboard](screenshots/admin_dashboard.png)](screenshots/admin_dashboard.png)

**2. Manage Jobs**

[![Manage Jobs](screenshots/admin_jobs.png)](screenshots/admin_jobs.png)

**3. Manage Job Applications**

[![Manage Applications](screenshots/admin_jobapplications.png)](screenshots/admin_jobapplications.png)

**4. Manage Users**

[![Manage Users](screenshots/admin_manageusers.png)](screenshots/admin_manageusers.png)
## ⚙️ Installation and Setup

### Prerequisites

- Java JDK
- Eclipse IDE
- Apache Tomcat 9
- MySQL Server
- Maven

### Setup Instructions

1. Clone this repository:

   ```bash
   git clone https://github.com/sanjayprathik/CareerPilotAI.git
   ```

2. Import the project into Eclipse as an Existing Maven Project.

3. Configure the MySQL database and create the required database and tables.

4. Configure the database environment variables:

   - `DB_URL`
   - `DB_USER`
   - `DB_PASSWORD`

5. Configure Apache Tomcat 9 in Eclipse.

6. Update Maven dependencies.

7. Run the application on Tomcat.

8. Open the application in your browser:

   ```text
   http://localhost:8080/CarrerPilotAI/
   ```

## 👨‍💻 Developer

**Sanjay Prathik**

Java Full Stack Developer | Fresher

GitHub: [sanjayprathik](https://github.com/sanjayprathik)

Project Repository: [CareerPilot AI](https://github.com/sanjayprathik/CareerPilotAI)

---

⭐ If you find this project useful, consider giving it a star!
