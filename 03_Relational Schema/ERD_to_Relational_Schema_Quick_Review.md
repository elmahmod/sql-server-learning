# ERD to Relational Schema — Quick Review

> **Start with business rules. Define cardinalities. Then decide where the keys belong.**

A simple reference for the seven conversion lessons. Focus: ERD and relational schema, not SQL implementation.

---

## 1. Self-Referential Relationship (Recursive)

An entity has a relationship with itself.

**Example:** An employee may manage other employees.

```text
Employee (EmployeeId PK, Name, ManagerId FK)
```

| EmployeeId | Name | ManagerId |
| :--- | :--- | :--- |
| 1 | Omar | NULL |
| 2 | Ahmed | 1 |
| 3 | Ali | 1 |

`ManagerId` references `Employee.EmployeeId`.

**Cardinality:**

- Each employee has zero or one manager (`0..1`).
- Each manager can manage zero or many employees (`0..M`).

> **Rule:** For a recursive 1:M relationship, add an FK to the same table referencing its own PK.

Name the FK according to its role, e.g. `ManagerId` or `ParentCategoryId`.

---

## 2. Composite, Multivalued & Derived Attributes

### Composite Attribute

An attribute that can be divided into meaningful parts.

`Name → FirstName, LastName`

**Rule:** Split it into individual columns.

### Multivalued Attribute

An attribute that can have several values for one entity.

**Example:** A student may have several phone numbers.

```text
Student (StudentId PK, Name)
Phone   (PhoneId PK, PhoneNumber, StudentId FK)
```

**Rule:** Create a separate table and place the owner's PK in it as an FK.

### Derived Attribute

An attribute calculated from other data.

**Example:** `Age` is calculated from `BirthDate` and the current date.

**Rule:** Usually store the source data and calculate the derived attribute when needed.

---

## 3. One-to-One Relationship (1:1)

Each record on either side can relate to at most one record on the other side.

**Example:** An employee may have one access card, and every card belongs to exactly one employee.

```text
Employee   (EmployeeId PK, Name)
AccessCard (CardId PK, EmployeeId FK UNIQUE)
```

**Cardinality:**

- Employee → AccessCard: `0..1`
- AccessCard → Employee: `1..1`

> **Rule:** Place the FK on one appropriate side (usually the dependent side) and make it UNIQUE to preserve the 1:1 relationship.

A required FK cannot be NULL. If both sides are mandatory (`1..1` on both ends), a single FK alone does not guarantee both minimums; an additional rule is needed.

A shared PK/FK is another valid option.

---

## 4. One-to-Many / Many-to-One (1:M / M:1)

**Example:** A department can have many employees.

```text
Department (DepartmentId PK, Name)
Employee   (EmployeeId PK, Name, DepartmentId FK)
```

| EmployeeId | Name | DepartmentId |
| :--- | :--- | :--- |
| 1 | Ahmed | 10 |
| 2 | Ali | 10 |
| 3 | Omar | 20 |

**Cardinality:**

- Department → Employee: `0..M`
- Employee → Department: `1..1` (assuming every employee must belong to a department).

> **Rule:** Take the PK from the One side and place it as an FK on the Many side.

1:M and M:1 describe the same relationship from opposite directions.

---

## 5. Many-to-Many Relationship (M:N)

**Example:** A student can enroll in many courses, and a course can have many students.

```text
Student    (StudentId PK, Name)
Course     (CourseId PK, Name)
Enrollment (EnrollmentId PK, StudentId FK, CourseId FK,
            EnrollDate, Grade)
```

| EnrollmentId | StudentId | CourseId | Grade |
| :--- | :--- | :--- | :--- |
| 1 | 10 | 5 | 90 |
| 2 | 10 | 6 | 80 |
| 3 | 11 | 5 | 75 |

Each enrollment represents one student's registration in one course.

**Cardinality after conversion:**

- Student → Enrollment: `0..M`; Enrollment → Student: `1..1`.
- Course → Enrollment: `0..M`; Enrollment → Course: `1..1`.

> **Rule:** Create a Junction Table and convert M:N into two 1:M relationships. Put both FKs and the relationship attributes (e.g. Grade, EnrollDate) inside the junction table.

**Primary key:** A composite PK (`StudentId`, `CourseId`) works if each pair can occur only once. A separate `EnrollmentId` can support repeated attempts. Define uniqueness according to the business rules (e.g. term or attempt number).

---

## 6. Generalization & Specialization (IS-A)

- **Generalization:** Combine common attributes into a parent entity (bottom-up).
- **Specialization:** Divide a parent into more specific child entities (top-down).

**Example:** An Employee IS A Person; a Teacher IS AN Employee.

```text
Person
├── Student
├── Patient
└── Employee
    ├── Teacher
    └── Secretary
```

Table-per-type mapping, using separate IDs as in our lessons:

```text
Person    (PersonId PK, FirstName, LastName, BirthDate)
Student   (StudentId PK, PersonId FK UNIQUE)
Patient   (PatientId PK, PersonId FK UNIQUE)
Employee  (EmployeeId PK, PersonId FK UNIQUE, Salary)
Teacher   (TeacherId PK, EmployeeId FK UNIQUE)
Secretary (SecretaryId PK, EmployeeId FK UNIQUE, TypingSpeed)
```

**Cardinality:**

- Child → Parent: `1..1` (every child has exactly one parent record).
- Parent → a particular Child: usually `0..1` (or `1..1` if that subtype is mandatory).

> **Rule:** In this mapping, create a table for each type. Store common attributes in the parent. Add the direct parent's PK to the child as a unique FK. A shared PK/FK is also valid.

### Specialization Constraints

| Constraint | Meaning |
| :--- | :--- |
| Disjoint (d) | At most one subtype in the same group |
| Overlapping (o) | Multiple subtypes in the same group are allowed |
| Total (double line) | At least one subtype in the group is required |
| Partial (single line) | Subtype membership is optional |

| Combination | Number of subtypes allowed |
| :--- | :--- |
| Disjoint + Total | Exactly one |
| Disjoint + Partial | Zero or one |
| Overlapping + Total | One or more |
| Overlapping + Partial | Zero or more |

A person can be both Student and Employee if overlapping specialization is allowed.

A specific restriction, such as “a Teacher cannot also be a Student,” is an additional business rule. The basic 1:1 relationships alone do not enforce it.

---

## 7. Associative Entity

An association treated as an entity. It can have its own attributes and participate in other relationships.

**Example:** A student enrolls in a course with a particular teacher.

```text
Student    (StudentId PK, FirstName, LastName, BirthDate)
Course     (CourseId PK, Name, CreditHours)
Teacher    (TeacherId PK, Name)
Enrollment (EnrollmentId PK, StudentId FK, CourseId FK,
            TeacherId FK, EnrollDate, Grade)
```

| EnrollmentId | StudentId | CourseId | TeacherId | Grade |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 10 | 5 | 1 | 95 |
| 2 | 10 | 6 | 2 | 80 |
| 3 | 11 | 5 | 1 | 75 |

Each enrollment represents **one student + one course + one teacher**.

| From one record of... | To related records of... | Cardinality |
| :--- | :--- | :--- |
| Student | Enrollment | 0..M |
| Course | Enrollment | 0..M |
| Teacher | Enrollment | 0..M |
| Enrollment | Student | 1..1 |
| Enrollment | Course | 1..1 |
| Enrollment | Teacher | 1..1 |

> **Rule:** Treat an associative entity like any other entity when adding relationships. Apply the normal conversion rules. Here, all three FKs go inside Enrollment because it is the Many side.

**Business rule variation:** If each teacher is permanently assigned to exactly one course, `CourseId` can be placed in Teacher instead, and Enrollment can reference Student and Teacher. The course is obtained through the teacher. If teachers can change courses, this simple alternative does not preserve the original course of old enrollments.

---

## 8. Cardinality — How to Read It

**Choose one record from the starting entity, then read the symbols at the opposite end.**

| Cardinality | Meaning |
| :--- | :--- |
| `0..1` | Zero or one |
| `1..1` | Exactly one |
| `0..M` | Zero or many |
| `1..M` | One or many |

- Minimum: optional (`0`) or mandatory (`1`).
- Maximum: one (`1`) or many (`M`).

```text
Teacher (1..1) ───────── (0..M) Enrollment
```

One teacher may have zero or many enrollments.

One enrollment must have exactly one teacher.

**Important:** Read each relationship independently. Teacher–Enrollment cardinality does not itself restrict how many different courses a teacher can teach.

---

## 9. Golden Rules — Cheat Sheet

| Situation | Conversion rule |
| :--- | :--- |
| Recursive 1:M | FK references the PK of the same table |
| Composite attribute | Split into columns |
| Multivalued attribute | Separate table + owner's FK |
| Derived attribute | Usually calculate when needed |
| One-to-One | FK on an appropriate side + uniqueness |
| One-to-Many | FK goes on the Many side |
| Many-to-Many | Junction table + both FKs |
| Relationship attributes | Store where the association is represented |
| IS-A (table per type) | Direct parent's PK becomes a unique FK in the child, or a shared PK/FK |
| Associative entity | Apply normal relationship conversion rules |

### Final Checklist

- [ ] Every table has a PK (unique and not NULL).
- [ ] Every FK references a valid key.
- [ ] Every relationship has a minimum and maximum at both ends.
- [ ] Required FKs cannot be NULL; optional FKs may be NULL.
- [ ] One-to-one relationships preserve uniqueness.
- [ ] Connect FK rows to their referenced PK rows in schema diagrams for clarity.
- [ ] Avoid unnecessary duplication of facts.
- [ ] Document additional business rules.

> **Remember:** Cardinality follows business requirements. Keys implement relationships. The best design is the one that correctly represents the rules of the system.
