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

\<a href="screenshots/user_login.png" target="\_blank">   \<img src="screenshots/user_login.png" width="700" alt="User Login"> \</a>

**2. User Dashboard**

\<a href="screenshots/user_dashboard.png" target="\_blank">   \<img src="screenshots/user_dashboard.png" width="700" alt="User Dashboard"> \</a>

**3. User Profile Management**

\<a href="screenshots/user_profile.png" target="\_blank">   \<img src="screenshots/user_profile.png" width="700" alt="User Profile"> \</a>

**4. Resume Upload**

\<a href="screenshots/user_resume.png" target="\_blank">   \<img src="screenshots/user_resume.png" width="700" alt="User Resume"> \</a>

**5. Job Search**

\<a href="screenshots/user_jobsearch.png" target="\_blank">   \<img src="screenshots/user_jobsearch.png" width="700" alt="Job Search"> \</a>

**6. Recommended Jobs**

\<a href="screenshots/user_recommendedjobs.png" target="\_blank">
&#x20; \<img src="screenshots/user_recommendedjobs.png" width="700" alt="Recommended Jobs">
\</a>

**7. My Applications**

\<a href="screenshots/user_application.png" target="\_blank">
&#x20; \<img src="screenshots/user_application.png" width="700" alt="My Applications">
\</a>

### 🛡️ Admin Module

**1. Admin Dashboard**

\<a href="screenshots/admin_dashboard.png" target="\_blank">
&#x20; \<img src="screenshots/admin_dashboard.png" width="700" alt="Admin Dashboard">
\</a>

**2. Manage Jobs**

\<a href="screenshots/admin_jobs.png" target="\_blank">   \<img src="screenshots/admin_jobs.png" width="700" alt="Admin Jobs"> \</a>

**3. Manage Job Applications**

\<a href="screenshots/admin_jobapplications.png" target="\_blank">   \<img src="screenshots/admin_jobapplications.png" width="700" alt="Admin Job Applications"> \</a>

**4. Manage Users**

\<a href="screenshots/admin_manageusers.png" target="\_blank">   \<img src="screenshots/admin_manageusers.png" width="700" alt="Admin Manage Users"> \</a>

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
