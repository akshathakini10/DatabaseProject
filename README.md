# Smart Hospital Management System 🏥

A comprehensive Database Management System (DBMS) project demonstrating core SQL concepts, relational database design, normalization, and advanced querying techniques. This project is ideal for understanding how large-scale data is managed in a real-world healthcare setting.

## 📌 Project Overview
The Smart Hospital Management System digitizes and automates hospital workflows, including patient registration, appointment scheduling, billing, and inventory management. 

It features a fully normalized relational database schema (3NF) designed for MySQL, featuring complex relationships, data integrity constraints, and dynamic queries.

## 🚀 Features
- **Patient & Doctor Management:** Secure registration and profile tracking.
- **Appointment Scheduling:** Real-time booking with conflict prevention using SQL Triggers.
- **Medical Records & Lab Tests:** Detailed tracking of patient diagnoses and test results.
- **Automated Billing:** Aggregation of consultation fees, pharmacy bills, and lab tests into a single invoice.
- **Pharmacy Inventory:** Stock tracking and expiry management.

## 🗄️ Database Schema & Entities
The database consists of 8 interconnected tables:
1. `Admin`
2. `Patient`
3. `Doctor`
4. `Appointment`
5. `Medical_Record`
6. `Billing`
7. `Medicine`
8. `Lab_Test`

*Key database concepts applied:*
- **Primary & Foreign Keys:** Enforcing referential integrity.
- **Constraints:** `UNIQUE`, `NOT NULL`, `CHECK`.
- **Normalization:** 1NF, 2NF, 3NF compliance.
- **Advanced SQL:** `JOINS`, Subqueries, Aggregation (`GROUP BY`, `HAVING`).
- **Programmability:** Views, Stored Procedures, and Triggers.

## 📂 Project Structure
```text
SmartHospital/
│── database/
│   ├── schema.sql           # DDL statements (Tables & Constraints)
│   └── queries.sql          # DML statements, Procedures, Views, Triggers
│── Project_Documentation.md # Detailed project report, Viva Q&A, Architecture
└── README.md                # Project setup and overview
