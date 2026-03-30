ICT Helpdesk Management System

A web-based ICT Helpdesk Management System designed to streamline the reporting, tracking, and resolution of ICT-related issues within an organization.

 OVERVIEW

The ICT Helpdesk System provides a centralized platform where users can submit technical issues as tickets, technicians can resolve them, and administrators can monitor system performance.

This system improves:

Efficiency ⚡
Accountability 📊
Communication 💬
Service delivery 
FEATURES
User Authentication (Login/Register)
Ticket Creation and Tracking
Technician Assignment
Comments and Updates on Tickets
Admin Dashboard and Reports
Categorization of Issues
File Attachments (optional)
👥 USER ROLES
1.End User
  Submit ICT issues
  Track ticket status
  View responses
2.Technician
  View assigned tickets
  Resolve issues
  Update ticket status
3.Administrator
  Manage users
  Assign tickets
  Monitor system performance
SYSTEM ARCHITECTURE
The system follows a three-tier architecture:

User (Browser)
     ↓
Flask Backend (Application Logic)
     ↓
Database (MySQL / SQLite)
TECH STACK
1.Backend
  Python (Flask)
  Flask-SQLAlchemy
  Flask-Login
  Flask-Migrate
2.Frontend
  HTML
  CSS
  Bootstrap
  JavaScript
3.Database
  SQLite / MySQL
Project Structure
ict_helpdesk/
│
├── app/
│   ├── models/        # Database models
│   ├── routes/        # Application routes
│   ├── services/      # Business logic
│   ├── templates/     # HTML templates
│   └── static/        # CSS, JS, images
│
├── migrations/        # Database migrations
├── config.py          # Configuration file
├── run.py             # Entry point
├── requirements.txt   # Dependencies
└── README.md
