# University Management System

> Database Design Project — System Requirements

## Project Overview

Design a database for a small university to manage people, employees, students, departments, courses, student cards, and enrollments.

The goal is to practice conceptual database design (ERD) and convert it into a relational schema.

---

## 01. People

- Each person has a unique ID, a first name, a last name, and a birth date.
- A person's age is calculated from their birth date.
- A person may have zero or multiple phone numbers.

---

## 02. People Specialization

- A person may be a student, an employee, both, or neither.
- Each student has a unique university number and an admission date.
- Each employee has a salary and a hiring date.

---

## 03. Employees

- An employee may be a teacher, a secretary, or a regular employee who is neither.
- An employee cannot be both a teacher and a secretary at the same time.
- Each teacher has a specialization.
- Each secretary has a typing speed.
- An employee may manage zero or multiple employees.
- Each employee may have at most one manager.

---

## 04. Departments

- Each department has a unique ID, a name, and a location.
- Each employee must work in exactly one department.
- A department may have zero or multiple employees.

---

## 05. Student Cards

- Each student must have exactly one student card.
- Each student card must belong to exactly one student.
- Each card has a unique ID, an issue date, and an expiration date.

---

## 06. Courses

- Each course has a unique ID, a name, and a number of credit hours.
- Each course must belong to exactly one department.
- A department may offer zero or multiple courses.

---

## 07. Enrollments

- A student may enroll in zero or multiple courses.
- A course may have zero or multiple students.
- For each enrollment, the university stores the enrollment date and the student's grade.
- Each enrollment must be associated with exactly one teacher.
- A teacher may be associated with zero or multiple enrollments.
- A student may retake the same course later.
- A grade may be unavailable until the course is completed.

---

## Project Checklist

- [ ] Read and analyze all requirements.
- [ ] Identify the entities.
- [ ] Identify attributes and their types.
- [ ] Identify relationships.
- [ ] Determine minimum and maximum cardinality from both sides.
- [ ] Draw the conceptual ERD.
- [ ] Convert the ERD into a relational schema.
- [ ] Identify primary and foreign keys.
- [ ] Create sample data for each table.
- [ ] Review data integrity and business rules.

---

**Workflow:** Requirements → ERD → Relational Schema → Sample Data

**Approach:** Build small, verify, then extend.

- **At most → Maximum**
    
- **At least → Minimum**
    
- **Exactly → Minimum = Maximum**