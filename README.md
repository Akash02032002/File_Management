# File Management System  

A **File Management System** built using **PHP, JavaScript, MySQL, and Tailwind CSS** that enables users to efficiently **upload, preview, delete, and recover files**. It ensures secure file handling with a database storage system.

---

## **🚀 Features**  
✔ Upload files (Images, PDFs, Documents, etc.)  
✔ Preview uploaded files  
✔ Delete files with recovery option  
✔ Secure file validation and database storage  
✔ User-friendly interface  

---

## **🛠️ Technologies Used**  

### **Frontend:**  
- HTML  
- CSS (Tailwind CSS)  
- JavaScript  

### **Backend:**  
- PHP  
- MySQL (Database)  

### **Other Tools:**  
- Git & GitHub (Version Control)  
- XAMPP (Local Server)  

---

## **📥 Installation & Setup**  

1. **Clone the repository:**  
   ```sh
   git clone https://github.com/HarshKumarhk07/File-Management-System.git

   ## Project Explanation

   ### Overview
   This project is a simple PHP + MySQL file management system that lets users upload files to a server, stores file metadata in a database, lists stored files, and supports soft-delete and recovery.

   ### Setup Summary
   - Import the database schema: `mysql -u root -p < db.sql` (or use phpMyAdmin).
   - Update `db_connect.php` with your MySQL credentials.
   - Ensure the `uploads/` directory exists and is writable by the webserver.

   ### Request Flow
   - `index.php` — HTML upload form (file input named `fileUpload`) submits via POST to `upload.php`.
   - `upload.php` — validates the upload, moves the file into `uploads/`, and inserts a row into `uploaded_files` using prepared statements.
   - `list_files.php` — returns JSON list of files (`file_name`, `status`) from the database.
   - `delete.php` — marks a file's `status` as `deleted` (soft-delete) using a prepared statement.
   - `recover.php` — changes a file's `status` back to `active` using a prepared statement.

   ### Key Files
   - `db_connect.php` — MySQL connection helper.
   - `db.sql` — Database and table schema for `file_management` and `uploaded_files`.
   - `index.php` — Upload form and basic frontend.
   - `upload.php` — Server-side upload handling and DB insert.
   - `list_files.php`, `delete.php`, `recover.php` — file listing and state management.

   ### Security Notes & Hardening
   - Do not trust `$_FILES[..]['type']` alone — use `finfo_file()` or `getimagesize()` to verify file content.
   - Sanitize filenames and use unique names (e.g., `uniqid()` prefix) to avoid collisions and path issues.
   - Enforce maximum upload size both in `php.ini` (`upload_max_filesize`, `post_max_size`) and in application logic.
   - Prevent execution of uploaded files: place `uploads/` outside the webroot or add server rules (e.g., `.htaccess`) to deny PHP execution.
   - Keep using prepared statements for DB operations to avoid SQL injection.

   ### Quick Local Test Commands
   ```sh
   # Import DB
   mysql -u root -p < db.sql

   # Lint PHP (requires PHP CLI)
   php -l upload.php recover.php list_files.php delete.php db_connect.php test_connection.php

   # Run DB connection test
   php test_connection.php
   ```

   If you want, I can: add a `README` installation checklist, implement filename sanitization and `finfo` checks, or add a `.htaccess` to harden `uploads/`. Tell me which you'd like next.
