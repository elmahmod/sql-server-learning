# Reading Database Relationships

## A Rule to Always Remember

| Relationship | How to Read It Aloud |
|---|---|
| 1:1 | Each A can be related to at most one B. |
| 1:N | Each A can be related to multiple Bs. |
| N:1 | Each A can be related to at most one B. |
| N:M | Each A can be related to multiple Bs, and vice versa. |

## Additional Examples

| Relationship | One-to-Many | Many-to-One |
|---|---|---|
| Country — Employee | Each country can have many employees. | Each employee can be associated with at most one country. |
| Customer — Order | Each customer can have multiple orders. | Each order can be associated with at most one customer. |
| Category — Product | Each category can contain multiple products. | Each product can belong to at most one category. |
| Teacher — Student | Each teacher can teach multiple students. | Each student can be associated with at most one teacher. |

## The Trick to Avoid Confusion

When reading any relationship from A to B, imagine that you have selected **only one record from A**. Then ask yourself: How many records in B can it be related to?

- If the answer is at most one → **To-One**.
- If the answer is multiple records → **To-Many**.

Do not let the `N` at the beginning of the relationship confuse you. Always start by looking at one record from the table you are reading from.
