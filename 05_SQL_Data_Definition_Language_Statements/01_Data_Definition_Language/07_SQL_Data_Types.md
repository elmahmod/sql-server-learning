# SQL Server Data Types

A data type defines the kind of value a column can store, its storage requirements, its range, and its precision.

The goal is not to memorize every data type, but to understand **when to use each one**.

## 1. Data Type Categories

| Category | Data Types |
|---|---|
| Exact Numerics | `TINYINT`, `SMALLINT`, `INT`, `BIGINT`, `BIT`, `DECIMAL`, `NUMERIC`, `MONEY`, `SMALLMONEY` |
| Approximate Numerics | `REAL`, `FLOAT` |
| Character Strings | `CHAR`, `VARCHAR`, `TEXT` |
| Unicode Character Strings | `NCHAR`, `NVARCHAR`, `NTEXT` |
| Date & Time | `DATE`, `TIME`, `DATETIME`, `DATETIME2`, `SMALLDATETIME`, `DATETIMEOFFSET` |
| Binary Strings | `BINARY`, `VARBINARY`, `IMAGE` |
| Other Data Types | `CURSOR`, `ROWVERSION`, `HIERARCHYID`, `UNIQUEIDENTIFIER`, `SQL_VARIANT`, `XML`, `GEOMETRY`, `GEOGRAPHY`, `TABLE` |

---

## 2. Exact Numeric Data Types

Exact numeric types represent integers and fixed-precision decimal values exactly within their supported ranges and scales.

### 2.1 Integer Types

| Data Type | Minimum | Maximum | Storage | Example Use |
|---|---:|---:|---:|---|
| `TINYINT` | 0 | 255 | 1 byte | Age |
| `SMALLINT` | -32,768 | 32,767 | 2 bytes | Manufacturing year |
| `INT` | -2,147,483,648 | 2,147,483,647 | 4 bytes | Student ID |
| `BIGINT` | -9,223,372,036,854,775,808 | 9,223,372,036,854,775,807 | 8 bytes | Very large view count |

> **Memory trick:** TINYINT → SMALLINT → INT → BIGINT = 1 → 2 → 4 → 8 bytes.

Example column definitions:

```sql
Age TINYINT,
ManufacturingYear SMALLINT,
StudentId INT,
ViewsCount BIGINT
```

In real applications, prefer storing `BirthDate` rather than age when age must remain up to date.

### 2.2 BIT

`BIT` is used to represent logical values, similar to `bool` in C#.

| Value | Meaning |
|---|---|
| `0` | False |
| `1` | True |
| `NULL` | Missing or unknown value, if the column allows NULL |

```sql
IsActive BIT NOT NULL,
IsMarried BIT NULL
```

SQL Server packs up to eight `BIT` columns into one byte of value storage. Nine to sixteen require two bytes, and so on. Other row overhead is separate.

### 2.3 DECIMAL and NUMERIC

`DECIMAL` and `NUMERIC` are synonyms in SQL Server. They store numbers with fixed precision and scale.

```sql
Salary DECIMAL(10, 2)
```

- **Precision (p):** Total number of digits.
- **Scale (s):** Number of digits after the decimal point.
- **Integer digits:** `p - s`.

```text
DECIMAL(10, 2)

  99999999 . 99
  └── 8 ──┘  └2┘
  Integer    Fractional

  Total precision = 10 digits
```

| Declaration | Integer Digits | Fractional Digits | Maximum Value |
|---|---:|---:|---:|
| `DECIMAL(5, 2)` | 3 | 2 | 999.99 |
| `DECIMAL(10, 2)` | 8 | 2 | 99,999,999.99 |
| `DECIMAL(8, 3)` | 5 | 3 | 99,999.999 |
| `DECIMAL(4, 0)` | 4 | 0 | 9,999 |

The minimum value is the negative of the maximum value. Precision can range from 1 to 38, and scale can range from 0 to precision.

| Precision | Storage |
|---|---:|
| 1–9 | 5 bytes |
| 10–19 | 9 bytes |
| 20–28 | 13 bytes |
| 29–38 | 17 bytes |

### 2.4 MONEY and SMALLMONEY

These types store monetary values with four fractional digits.

| Data Type | Minimum | Maximum | Storage |
|---|---:|---:|---:|
| `MONEY` | -922,337,203,685,477.5808 | 922,337,203,685,477.5807 | 8 bytes |
| `SMALLMONEY` | -214,748.3648 | 214,748.3647 | 4 bytes |

For new projects, prefer `DECIMAL` for financial values when you need control over precision and scale.

```sql
Price DECIMAL(10, 2),
Salary DECIMAL(12, 2)
```

---

## 3. Approximate Numeric Data Types

Approximate numeric types store floating-point values. They are useful for scientific calculations and measurements where small representation errors are acceptable.

| Data Type | Approximate Precision | Storage | Approximate Largest Magnitude |
|---|---:|---:|---:|
| `REAL` | 7 digits | 4 bytes | 3.40 × 10^38 |
| `FLOAT(24)` | 7 digits | 4 bytes | 3.40 × 10^38 |
| `FLOAT(53)` | 15 digits | 8 bytes | 1.79 × 10^308 |

`FLOAT` defaults to `FLOAT(53)`. SQL Server uses the 4-byte representation for `FLOAT(n)` with n from 1 to 24 and the 8-byte representation for n from 25 to 53.

### Comparison with C#

| SQL Server | Closest C# Type |
|---|---|
| `REAL` | `float` |
| `FLOAT(53)` | `double` |
| `DECIMAL` | `decimal` (precision and range differ) |

> **Rule:** Use `DECIMAL` when exact decimal representation matters, such as prices. Use `FLOAT` or `REAL` when approximate numerical values are acceptable.

---

## 4. Character Strings

Character string types store text with either fixed or variable length.

| Data Type | Length | Maximum Declared Size |
|---|---|---|
| `CHAR(n)` | Fixed | 8,000 bytes |
| `VARCHAR(n)` | Variable | 8,000 bytes |
| `VARCHAR(MAX)` | Variable, large | 2^31 − 1 bytes (about 2 GB) |
| `TEXT` | Legacy large text | Deprecated; avoid in new projects |

### CHAR vs VARCHAR

Suppose we store `Ali` using a declared length of 10 and a single-byte encoding:

```text
CHAR(10)       [A][l][i][ ][ ][ ][ ][ ][ ][ ]
               10 bytes (padded with spaces)

VARCHAR(10)    [A][l][i]
               3 bytes + 2 bytes of length overhead
```

| CHAR | VARCHAR |
|---|---|
| Fixed-length storage | Variable-length storage |
| Pads shorter values with spaces | Uses the actual length of the value |
| Suitable for fixed-length codes | Suitable for variable-length text |

```sql
CountryCode CHAR(2),
Email VARCHAR(100)
```

> **Memory trick:** `VAR` means **Variable**.

The parameter `n` specifies bytes, not necessarily the number of characters. Multibyte encodings, such as UTF-8, can require more than one byte per character.

---

## 5. Unicode Character Strings

Unicode types are useful for multilingual text, such as Arabic, Turkish, English, and Chinese.

| Data Type | Length | Maximum Declared Size |
|---|---|---|
| `NCHAR(n)` | Fixed | 4,000 byte-pairs |
| `NVARCHAR(n)` | Variable | 4,000 byte-pairs |
| `NVARCHAR(MAX)` | Variable, large | About 2 GB |
| `NTEXT` | Legacy large Unicode text | Deprecated; avoid in new projects |

- `NCHAR(n)` normally uses `2 × n` bytes for its value.
- `NVARCHAR(n)` uses the actual number of byte-pairs stored, plus length overhead.
- Common Arabic and English characters typically use two bytes each; supplementary characters can require four bytes.
- `VARCHAR` depends on the collation and encoding. SQL Server 2019 and later also support Unicode in `VARCHAR` with a UTF-8 collation.

For now, use `NVARCHAR` when storing multilingual text.

```sql
FirstName NVARCHAR(50),
LastName NVARCHAR(50),
Address NVARCHAR(250),
Description NVARCHAR(MAX)
```

Use the `N` prefix for Unicode string literals:

```sql
SELECT N'مرحبا';
```

> **Memory trick:** `N` indicates the Unicode text types in this family, and `VAR` indicates variable length.

---

## 6. Date & Time Data Types

These types store dates, times, or both, with different ranges and precision.

| Data Type | Example | Storage | Accuracy / Precision |
|---|---|---:|---|
| `DATE` | `2026-12-09` | 3 bytes | 1 day |
| `TIME` | `14:30:00` | 3–5 bytes | Up to 100 ns |
| `DATETIME` | `2026-12-09 14:30:00` | 8 bytes | Rounded to .000, .003, or .007 seconds |
| `DATETIME2` | `2026-12-09 14:30:00.1234567` | 6–8 bytes | Up to 100 ns |
| `SMALLDATETIME` | `2026-12-09 14:30` | 4 bytes | 1 minute |
| `DATETIMEOFFSET` | `2026-12-09 14:30:00 +03:00` | 8–10 bytes | Up to 100 ns |

| Data Type | Date Range |
|---|---|
| `DATE`, `DATETIME2`, `DATETIMEOFFSET` | 0001-01-01 to 9999-12-31 (offset restrictions also apply for DATETIMEOFFSET) |
| `DATETIME` | 1753-01-01 to 9999-12-31 |
| `SMALLDATETIME` | 1900-01-01 to 2079-06-06 |
| `TIME` | 00:00:00 to 23:59:59.9999999 at maximum precision |

The storage size of `TIME`, `DATETIME2`, and `DATETIMEOFFSET` depends on the fractional-second precision. The sizes shown are normal uncompressed row-storage sizes.

### Choosing the Right Type

| Requirement | Data Type |
|---|---|
| Date only | `DATE` |
| Time only | `TIME` |
| Date and time | `DATETIME2` |
| Date, time, and UTC offset | `DATETIMEOFFSET` |

`DATETIMEOFFSET` stores a UTC offset, not a named time zone or its daylight-saving rules.

For new applications, prefer `DATE`, `TIME`, `DATETIME2`, and `DATETIMEOFFSET` where appropriate rather than the older `DATETIME` and `SMALLDATETIME` types.

```sql
BirthDate DATE,
StartTime TIME,
CreatedAt DATETIME2,
MeetingTime DATETIMEOFFSET
```

---

## 7. Binary Strings

Binary types store raw bytes, such as the contents of images, documents, or other files. They are similar in purpose to `byte[]` in C#.

| Data Type | Length | Maximum Declared Size |
|---|---|---|
| `BINARY(n)` | Fixed | 8,000 bytes |
| `VARBINARY(n)` | Variable | 8,000 bytes |
| `VARBINARY(MAX)` | Variable, large | 2^31 − 1 bytes (about 2 GB) |
| `IMAGE` | Legacy large binary data | Deprecated; avoid in new projects |

`BINARY(n)` reserves a fixed length, while `VARBINARY(n)` stores a variable-length value with length overhead. This is similar to the fixed-length versus variable-length distinction between `CHAR` and `VARCHAR`.

```sql
ProfilePicture VARBINARY(MAX),
DocumentFile VARBINARY(MAX)
```

Use these column definitions when the application stores the actual file content in the database.

---

## 8. Other Data Types

These types serve more specialized purposes. You only need to recognize them at this stage.

| Data Type | Purpose |
|---|---|
| `CURSOR` | Holds a cursor reference for processing query results row by row |
| `ROWVERSION` | Automatically generated binary value used to track row changes; not a date or time |
| `HIERARCHYID` | Represents a position in a hierarchical tree |
| `UNIQUEIDENTIFIER` | Stores a 16-byte GUID |
| `SQL_VARIANT` | Stores values of different supported SQL Server data types |
| `XML` | Stores XML data |
| `GEOMETRY` | Represents spatial data in a flat coordinate system |
| `GEOGRAPHY` | Represents geographic data, such as GPS coordinates on Earth |
| `TABLE` | Holds tabular data temporarily in a table variable, for example |

---

## 9. Deprecated Data Types

Avoid these legacy types in new applications. Use their modern replacements instead.

| Deprecated Type | Recommended Replacement |
|---|---|
| ~~`TEXT`~~ | `VARCHAR(MAX)` |
| ~~`NTEXT`~~ | `NVARCHAR(MAX)` |
| ~~`IMAGE`~~ | `VARBINARY(MAX)` |

---

## 10. Quick Reference — Choosing a Data Type

| What Do You Want to Store? | Suggested Data Type |
|---|---|
| Student or employee ID | `INT` |
| Age (if needed as a stored value) | `TINYINT` |
| Very large integer count | `BIGINT` |
| Price or salary | `DECIMAL(10, 2)` (adjust precision as needed) |
| Scientific measurements | `FLOAT` |
| True / False | `BIT` |
| Fixed-length country code | `CHAR(2)` |
| Email address | `VARCHAR` (or `NVARCHAR` for multilingual requirements) |
| Phone number | `VARCHAR(20)` |
| Person's name | `NVARCHAR(100)` |
| Long multilingual description | `NVARCHAR(MAX)` |
| Birth date | `DATE` |
| Start time | `TIME` |
| Record creation date and time | `DATETIME2` |
| Date and time with UTC offset | `DATETIMEOFFSET` |
| Image or document content | `VARBINARY(MAX)` |

> **Golden Rule:** Choose the smallest suitable data type that meets the application's range, precision, encoding, and storage requirements. Do not use a numeric type for a phone number: it is an identifier, not a quantity used in calculations.

**Focus on understanding the purpose of each data type, not memorizing every limit.**
