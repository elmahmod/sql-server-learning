# 🔗 Database Relationships — Quick & Easy

> **The goal:** Connect tables without duplicated data or broken relationships.

## 🗝️ Keys in 10 Seconds

- **PK (Primary Key):** Uniquely identifies each row. No duplicates, no `NULL`.
- **FK (Foreign Key):** Points to a key in another table. Repeated values are usually OK.
- **Composite PK:** Two or more columns form **one unique combination**.

## 1️⃣ One-to-One (1:1)

**Example:** `Person ↔ Passport`

✅ Put an **FK in one table** and make it **UNIQUE**.

💡 `UNIQUE` stops multiple passports from pointing to the same person. Use `NOT NULL` if that FK must always have a value; requiring *every person* to have a passport needs an additional rule.

## 2️⃣ One-to-Many (1:N)

**Example:** `Department (1) → (N) Employees`

✅ Put the **FK on the MANY side**: `Employees.DepartmentId`.

🧠 **Remember:** *Many holds the key to One.*

## 3️⃣ Many-to-Many (M:N)

**Example:** `Students ↔ Courses`

- One student takes **many courses**.
- One course has **many students**.

### 💥 What if we skip the third table?

| Our attempt | What breaks? |
|---|---|
| `CourseId` inside `Students` | One student cannot have multiple courses in a single row. |
| `StudentId` inside `Courses` | One course cannot have multiple students in a single row. |
| Duplicate student/course rows | PK conflicts or duplicated data! |

### ✅ The fix: a Junction Table

`Students (1) → (N) Enrollments (N) ← (1) Courses`

| StudentId (FK) | CourseId (FK) | Grade |
|---|---|---|
| 1 | 101 | 90 |
| 1 | 102 | 75 |
| 2 | 101 | 85 |

🔐 Make **`(StudentId, CourseId)` a Composite PK**. Each ID can repeat by itself, but the **same pair cannot repeat**.

💡 `Grade` belongs in `Enrollments` because it describes **a student's result in a specific course**.

## ⚡ Cheat Sheet

| Relationship | Simple rule |
|---|---|
| **1:1** | FK + `UNIQUE` in one table |
| **1:N** | FK goes on the **N** side |
| **M:N** | Create a **junction table** with two FKs |

> 🎯 **Golden rule:** **M:N becomes two 1:N relationships** through a junction table.
