# PlacementHub – Campus Placement Management System

PlacementHub is a web-based Campus Placement Management System designed to simplify and organize the campus recruitment process. It provides a centralized platform where students can explore job opportunities, apply for eligible positions, and track their application status, while administrators can manage job listings and student applications.

## Features

### Student Module
- Student registration and login
- Secure password hashing
- Student dashboard and profile details
- Browse available placement opportunities
- Search jobs by company and job title
- Check job eligibility based on CGPA
- Apply for job opportunities
- Prevent duplicate applications
- Track application status

### Admin Module
- Admin dashboard with placement statistics
- Manage job listings
- Add, edit, and delete jobs
- View student applications
- Update application status
- Role-based access control

## Tech Stack

| Technology | Purpose |
|---|---|
| Python | Backend programming |
| Flask | Web framework |
| MySQL | Relational database |
| HTML5 | Webpage structure |
| CSS3 | Styling and responsive design |
| JavaScript | Dynamic job search and filtering |
| Werkzeug | Password hashing |
| python-dotenv | Environment configuration |

## Project Structure

```text
PlacementHub/
├── backend/
│   ├── app.py
│   ├── templates/
│   └── static/
│       ├── css/
│       │   └── style.css
│       └── js/
│           └── script.js
├── database/
├── tests/
├── uploads/
├── venv/
├── .env
├── .gitignore
└── requirements.txt
```

## Installation and Setup

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd PlacementHub
```

### 2. Create a Virtual Environment

```bash
python -m venv venv
```

Activate it on Windows PowerShell:

```powershell
.\venv\Scripts\Activate.ps1
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure Environment Variables

Create a `.env` file in the project root:

```env
MYSQL_HOST=localhost
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=placementhub
SECRET_KEY=your_secret_key
```

Replace the example values with your local configuration. Never publish your `.env` file.

### 5. Set Up the MySQL Database

Create a MySQL database named `placementhub` and create the required tables:

- students
- companies
- jobs
- users
- applications

Add sample company and job records to test the application. Refer to the database setup SQL files in the `database/` folder.

### 6. Run the Application

```bash
python backend/app.py
```

Open your browser and visit:

```text
http://127.0.0.1:5000
```

## Application Workflow

1. Students register and log in.
2. Students browse available jobs and check eligibility.
3. Eligible students submit job applications.
4. The system records applications and prevents duplicate submissions.
5. Administrators manage job postings and review applications.
6. Administrators update application statuses.
7. Students view their updated application status through their dashboard.

## Security Features

- Password hashing using Werkzeug
- Session-based authentication
- Role-based access control for administrators
- Duplicate application prevention using database constraints
- Environment-based database credentials

## Future Enhancements

- Email notifications for application updates
- Resume upload and management
- Automated eligibility recommendations
- Placement analytics and reports
- Deployment on a cloud platform

## Author

**Suryakant Parida**

B.Tech – Computer Science and Engineering

SOA ITER, Bhubaneswar
## 📸 Project Screenshots

### Homepage
![Homepage](screenshots/homepage.png)

### Student Dashboard
![Student Dashboard](screenshots/student-dashboard.png)

### My Applications
![My Applications](screenshots/applications.png)

### Admin Dashboard
![Admin Dashboard](screenshots/admin-dashboard.png)