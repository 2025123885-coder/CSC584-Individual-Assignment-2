# CSC584-Individual-Assignment-2

- **Student Name:** NOOR NADHIRAH BINTI MOHD YUSOFF
- **Student ID:** 2025123885

## Brief Project Description
A web-based Student Profile Management System developed using Java EE (**HTML Forms, Java Servlet, JavaBean, JDBC, and JSP**) following the **Model–View–Controller (MVC)** architecture and connected to an **Apache Derby (Java DB)** relational database (`StudentProfilesDB`). The system enables users to register new student profiles, view all stored records in a structured directory, and perform search, inline editing, deletion, and filtering operations.

## Database Configuration
- **Database Name:** `StudentProfilesDB`
- **Table Name:** `PROFILE`
- **Connection URL:** `jdbc:derby://localhost:1527/StudentProfilesDB`
- **Username & Password:** None (Default `APP` schema)
- **Setup Script:** Refer to `database.sql` in this repository.

## List of Implemented Features
- **Add New Profile (`index.html` & `profileServlet.java`):** Registers student information with HTML form validation (enforcing an exact 10-digit numeric Student ID) and stores records into Java DB via JDBC `PreparedStatement`.
- **Profile Confirmation (`profile.jsp`):** Displays the submitted student profile details immediately after saving to the database.
- **View All Profiles (`viewProfiles.jsp`):** Retrieves and displays all student records from `StudentProfilesDB` in a clean, styled HTML table.
- **Option A – Search Profile:** Searches student records dynamically by **Student ID** or **Full Name**.
- **Option B – Edit Profile:** Provides an inline edit form directly within `viewProfiles.jsp` to update student details while keeping the Primary Key (`Student ID`) read-only.
- **Option C – Delete Profile:** Removes student records from the database with a JavaScript confirmation dialog (`confirm()`).
- **Option D – Filter Profiles:** Filters student records dynamically based on **Programme** and **Hobbies**.

## Screenshots of the System

### 1. Student Profile Registration (Insert)
**Before Filling – Empty Registration Form (`index.html`)**
![Empty Registration Form](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 170414.png>)

**Filled Registration Form (`index.html`)**
![Filled Registration Form](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 171057.png>)

**Profile Confirmation Page (`profile.jsp`)**
![Displayed Student Profile](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 171300.png>)

---

### 2. Edit Student Profile (Option B)
**Before Update – Initial Profile Directory (`viewProfiles.jsp`)**
![Before Profile Update](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 171341.png>)

**Inline Edit Form (Read-Only Student ID & Updated Hobbies)**
![Edit Profile Form](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 171641.png>)

**After Update – Updated Profile Directory (`viewProfiles.jsp`)**
![After Profile Update](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 172333.png>)

---

### 3. Search & Filter Profiles (Option A & Option D)
**All Student Profiles – After Adding New Record (`viewProfiles.jsp`)**
![All Student Profiles After Adding New Data](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 172109.png>)

**Filtered Results by Student ID, Programme, and Hobbies**
![Search and Filter Results](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 172429.png>)

---

### 4. Delete Student Profile (Option C)
**Before Delete – JavaScript Confirmation Dialog**
![Delete Confirmation Dialog](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 172453.png>)

**After Delete – Empty Table State (`No student profiles found.`)**
![After Profile Deletion](<PersonalProfileApp/SS OUTPUT (NAD)/Screenshot 2026-11-30 172521.png>)

---

### 4. Delete Student Profile (Option C)
**Before Delete – JavaScript Confirmation Dialog**
![Delete Confirmation Dialog](<screenshots/Screenshot 2026-11-30 172453.png>)

**After Delete – Empty Table State (`No student profiles found.`)**
![After Profile Deletion](<screenshots/Screenshot 2026-11-30 172521.png>)
