-- =============================================
-- LIBRARY MANAGEMENT SYSTEM DATABASE
-- Created by: Nelson Muquissi
-- Date: 08/27/2025
-- =============================================

-- Create database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- =============================================
-- TABLE: Members (Library Members)
-- =============================================
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    national_id VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    membership_date DATE NOT NULL,
    membership_status ENUM('Active', 'Suspended', 'Expired') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_email (email),
    INDEX idx_membership_status (membership_status)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Authors (Book Authors)
-- =============================================
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50),
    biography TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_author_name (last_name, first_name)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Publishers (Book Publishers)
-- =============================================
CREATE TABLE Publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    address TEXT,
    phone VARCHAR(15),
    email VARCHAR(100),
    website VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Books (Book Information)
-- =============================================
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    edition VARCHAR(10),
    publication_year YEAR,
    category VARCHAR(50) NOT NULL,
    language VARCHAR(30) DEFAULT 'English',
    page_count INT,
    description TEXT,
    publisher_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id) ON DELETE SET NULL,
    
    INDEX idx_title (title),
    INDEX idx_category (category),
    INDEX idx_isbn (isbn)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Book_Authors (Many-to-Many Relationship)
-- =============================================
CREATE TABLE Book_Authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Book_Copies (Physical Copies of Books)
-- =============================================
CREATE TABLE Book_Copies (
    copy_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    copy_number INT NOT NULL,
    acquisition_date DATE NOT NULL,
    status ENUM('Available', 'Borrowed', 'Reserved', 'Under Maintenance', 'Lost') DEFAULT 'Available',
    location VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    UNIQUE KEY unique_book_copy (book_id, copy_number),
    
    INDEX idx_status (status)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Loans (Book Borrowing Records)
-- =============================================
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    copy_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status ENUM('Active', 'Returned', 'Overdue', 'Lost') DEFAULT 'Active',
    fine_amount DECIMAL(8,2) DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (copy_id) REFERENCES Book_Copies(copy_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    
    INDEX idx_loan_status (status),
    INDEX idx_due_date (due_date),
    INDEX idx_member_loans (member_id, status)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Reservations (Book Reservations)
-- =============================================
CREATE TABLE Reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    reservation_date DATE NOT NULL,
    status ENUM('Pending', 'Fulfilled', 'Cancelled', 'Expired') DEFAULT 'Pending',
    priority INT DEFAULT 1,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    
    INDEX idx_reservation_status (status),
    INDEX idx_member_reservations (member_id)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Fines (Member Fines Records)
-- =============================================
CREATE TABLE Fines (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    loan_id INT,
    amount DECIMAL(8,2) NOT NULL,
    reason VARCHAR(200) NOT NULL,
    issue_date DATE NOT NULL,
    paid_date DATE,
    status ENUM('Unpaid', 'Paid', 'Waived') DEFAULT 'Unpaid',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id) ON DELETE SET NULL,
    
    INDEX idx_fine_status (status),
    INDEX idx_member_fines (member_id, status)
) ENGINE=InnoDB;

-- =============================================
-- TABLE: Staff (Library Staff Members)
-- =============================================
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    national_id VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    position VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2),
    status ENUM('Active', 'On Leave', 'Terminated') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =============================================
-- INSERT SAMPLE DATA (Optional - for testing)
-- =============================================

-- Insert sample publishers
INSERT INTO Publishers (name, address, phone, email, website) VALUES
('Penguin Random House', '123 Book Ave, New York, NY', '+1-555-0101', 'contact@penguin.com', 'https://www.penguinrandomhouse.com'),
('HarperCollins', '456 Publisher St, London, UK', '+44-20-7946-0958', 'info@harpercollins.co.uk', 'https://www.harpercollins.com'),
('Macmillan', '789 Library Rd, Sydney, Australia', '+61-2-9283-1234', 'aus@macmillan.com', 'https://www.macmillan.com');

-- Insert sample authors
INSERT INTO Authors (first_name, last_name, birth_date, nationality, biography) VALUES
('George', 'Orwell', '1903-06-25', 'British', 'English novelist, essayist, journalist and critic.'),
('J.K.', 'Rowling', '1965-07-31', 'British', 'Author of the Harry Potter fantasy series.'),
('Stephen', 'King', '1947-09-21', 'American', 'Author of horror, supernatural fiction, suspense, and fantasy novels.');

-- Insert sample books
INSERT INTO Books (isbn, title, edition, publication_year, category, language, page_count, description, publisher_id) VALUES
('978-0451524935', '1984', '1st', 1949, 'Fiction', 'English', 328, 'A dystopian social science fiction novel', 1),
('978-0439064873', 'Harry Potter and the Chamber of Secrets', '1st', 1998, 'Fantasy', 'English', 341, 'Second novel in the Harry Potter series', 2),
('978-1501142970', 'It', 'Reprint', 1986, 'Horror', 'English', 1138, 'Horror novel about seven children terrorized by an evil entity', 3);

-- Link books to authors
INSERT INTO Book_Authors (book_id, author_id) VALUES
(1, 1), -- 1984 by George Orwell
(2, 2), -- Harry Potter by J.K. Rowling
(3, 3); -- It by Stephen King

-- Insert sample members
INSERT INTO Members (national_id, first_name, last_name, email, phone, address, membership_date, membership_status) VALUES
('A123456789', 'John', 'Doe', 'john.doe@email.com', '+1-555-0123', '123 Main St, Anytown, USA', '2024-01-15', 'Active'),
('B987654321', 'Jane', 'Smith', 'jane.smith@email.com', '+1-555-0456', '456 Oak Ave, Somewhere, USA', '2024-02-20', 'Active');

-- Insert sample book copies
INSERT INTO Book_Copies (book_id, copy_number, acquisition_date, status, location) VALUES
(1, 1, '2024-01-10', 'Available', 'Fiction Section A'),
(1, 2, '2024-01-10', 'Available', 'Fiction Section A'),
(2, 1, '2024-02-15', 'Borrowed', 'Fantasy Section B'),
(3, 1, '2024-03-01', 'Available', 'Horror Section C');

-- =============================================
-- CREATE VIEWS FOR REPORTING
-- =============================================

-- View for currently borrowed books
CREATE VIEW Current_Loans AS
SELECT 
    m.first_name, 
    m.last_name, 
    b.title, 
    bc.copy_number,
    l.loan_date,
    l.due_date,
    l.status
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Book_Copies bc ON l.copy_id = bc.copy_id
JOIN Books b ON bc.book_id = b.book_id
WHERE l.status = 'Active';

-- View for available books
CREATE VIEW Available_Books AS
SELECT 
    b.title,
    a.first_name AS author_first_name,
    a.last_name AS author_last_name,
    bc.copy_number,
    bc.location
FROM Book_Copies bc
JOIN Books b ON bc.book_id = b.book_id
JOIN Book_Authors ba ON b.book_id = ba.book_id
JOIN Authors a ON ba.author_id = a.author_id
WHERE bc.status = 'Available';

-- =============================================
-- END OF LIBRARY MANAGEMENT SYSTEM DATABASE
-- =============================================