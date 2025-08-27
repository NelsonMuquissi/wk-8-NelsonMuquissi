# Library Management System Database

## 📚 Project Description
A comprehensive relational database system for managing library operations including book cataloging, member management, loan tracking, reservations, and fine management.

## 🎯 Features
- **Member Management**: Track library members and their membership status
- **Book Catalog**: Complete book information with authors and publishers
- **Inventory Management**: Track physical copies of books
- **Loan System**: Manage book borrowing and returns
- **Reservation System**: Handle book reservations
- **Fine Management**: Track and manage member fines
- **Reporting Views**: Pre-built views for common reports

## 🗃️ Database Structure
- **11 Tables** with proper relationships and constraints
- **Primary and Foreign Keys** for data integrity
- **Indexes** for optimized query performance
- **ENUM types** for controlled value sets
- **Timestamps** for tracking record changes

## 🚀 How to Setup

### Prerequisites
- MySQL Server 5.7 or higher
- MySQL Workbench or command-line client

### Installation
1. Clone the repository:
```bash
git clone <your-repo-url>
cd library-management-db

Import the SQL file:

bash
mysql -u root -p < library_management.sql
Or use MySQL Workbench:

Open MySQL Workbench

Connect to your MySQL server

File → Open SQL Script → select library_management.sql

📊 Sample Queries

-- Find all available books
SELECT * FROM Available_Books;

-- Check current loans
SELECT * FROM Current_Loans;

-- Find books by a specific author
SELECT b.title, b.publication_year 
FROM Books b
JOIN Book_Authors ba ON b.book_id = ba.book_id
JOIN Authors a ON ba.author_id = a.author_id
WHERE a.last_name = 'Orwell';


🛠️ Technical Details
Database Engine: InnoDB

Character Set: UTF-8

Collation: utf8_general_ci

Constraints: PK, FK, NOT NULL, UNIQUE, CHECK

Relationships: 1-1, 1-M, M-M implemented

📝 License
This project is created for educational purposes as part of the PLP Database Design course.

👨‍💻 Author
Nelson Muquissi - Database Design Assignment