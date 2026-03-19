# Dormitory Management System

A comprehensive SQL-based database management system for university dormitories. This project includes a robust schema for managing students, room assignments, payments, maintenance requests, and cleaning services.

## 🚀 Features

- **Student Management**: Track student details, departments, and sponsorship types.
- **Dormitory & Room Management**: Organize dormitories and rooms with capacity and floor details.
- **Automated Assignments**: Manage student room assignments and release dates.
- **Financial Tracking**: Record and monitor student payments with status updates.
- **Maintenance & Cleaning**: Track room maintenance requests and cleaning schedules.
- **Staff Oversight**: Assign proctors to specific dormitories and shifts.
- **Clearance System**: Manage the student checkout process with automated hold reasons.

## 🛠️ Technical Details

This project is implemented using standard SQL. It features:
- **Foreign Key Constraints**: Ensures data integrity across related tables.
- **Check Constraints**: Validates data inputs (e.g., Gender, Status).
- **Default Values**: Simplifies data entry for common statuses.
- **Relational Queries**: Includes complex Joins and Agreggations for reporting.

## 📊 Database Schema

```mermaid
erDiagram
    STUDENT ||--o{ ASSIGNMENT : has
    STUDENT ||--o{ PAYMENT : makes
    STUDENT ||--o{ CLEARANCE : undergoes
    DORMITORY ||--|{ ROOM : contains
    DORMITORY ||--o{ PROCTOR : managed_by
    ROOM ||--o{ ASSIGNMENT : assigned_to
    ROOM ||--o{ MAINTENANCE_REQUEST : requires
    ROOM ||--o{ CLEANING_SERVICE : cleaned_by
    PROCTOR ||--o{ CLEARANCE : handles
```

## 📂 Project Structure

- `dormitary.sql`: The primary SQL file containing the schema definition, sample data, and analytical queries.

## ⚙️ How to Use

1. **Prerequisites**: A SQL-compatible database (PostgreSQL, MySQL, SQL Server, etc.).
2. **Import**: Execute the `dormitary.sql` script in your database management tool.
3. **Explore**: Run the included queries at the bottom of the script to see the system in action.

---
*Created as part of a Dormitory management database project.*