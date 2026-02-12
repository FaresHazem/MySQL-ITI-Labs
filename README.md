# MySQL Labs - ITI Course

A comprehensive collection of MySQL laboratory exercises covering fundamental to advanced database concepts including DDL, DML, queries, views, triggers, and stored procedures.

## Overview

This repository contains three progressive lab modules that build upon each other, demonstrating SQL fundamentals and advanced MySQL features.

## Lab Modules

### Lab 1: Database Fundamentals & Queries
**Focus:** Data Definition Language (DDL), Data Modification Language (DML), and SELECT queries

Key Topics:
- Database and table creation
- Data types and constraints (UNIQUE, PRIMARY KEY)
- Basic INSERT and UPDATE operations
- SELECT queries with WHERE, ORDER BY clauses
- Aggregate functions (COUNT)
- String pattern matching
- Data aggregation and grouping

Key Files:
- `00_setup_cms_alex.sql` - Database initialization
- `01_create_database_and_tables.sql` - Schema creation
- `03_modify_student_name.sql` to `08_replace_name_columns.sql` - Data modifications
- `11_all_students.sql` to `19_repeated_names.sql` - Query exercises

### Lab 2: Advanced MySQL Features
**Focus:** Joins, Views, Indexes, User Management, and Date Functions

Key Topics:
- JOIN operations (INNER, LEFT, RIGHT)
- Date functions and formatting
- VIEW creation and management
- CHECK OPTION for views
- Indexes for performance optimization
- User creation and permission management (GRANT, REVOKE)
- Data transformation (CASE, UPPER/LOWER)
- View updatability constraints

Key Files:
- `01_update_registration_dates.sql` - Date operations
- `03_grade_scale_and_join.sql` - JOIN with CASE
- `10_create_female_students_view.sql` to `15_display_table_information.sql` - Views and indexes
- `16_create_index_on_course_id.sql` - Indexing
- `17_create_user_and_grant_permissions.sql` - User management

### Lab 3: Stored Procedures, Functions, Triggers & Events
**Focus:** Advanced automation with functions, procedures, triggers, and events

Key Topics:
- User-defined functions for calculations
- Stored procedures with parameters
- Triggers for automated actions (BEFORE/AFTER)
- Event scheduling for maintenance tasks
- Data auditing and change tracking
- Transaction handling

Key Files:
- `01_function_count_below_80.sql` - Custom functions
- `02_procedure_absent_students.sql` to `03_procedure_average_grade.sql` - Stored procedures
- `04_create_changes_table.sql` to `06_test_trigger.sql` - Triggers
- `07_event_delete_changes.sql` - Events

## Repository Structure

```
MySQL-Labs/
├── Lab 1/
│   ├── MySQL - Lab 1.tex       # LaTeX documentation
│   ├── SQL_Files/              # SQL scripts
│   └── Docs/                   # Additional documentation
├── Lab 2/
│   ├── MySQL - Lab 2.tex
│   ├── SQL_Files/
│   └── Docs/
├── Lab 3/
│   ├── MySQL - Lab 3.tex
│   ├── SQL_Files/
│   └── Docs/
└── README.md                   # This file
```

## Getting Started

### Prerequisites
- MySQL Server (5.7+)
- MySQL Client
- Basic SQL knowledge

### Running the Labs

1. **Connect to MySQL:**
   ```bash
   mysql -u root -p
   ```

2. **For each lab, execute scripts in order:**
   ```bash
   SOURCE Lab1/SQL_Files/00_setup_cms_alex.sql;
   SOURCE Lab1/SQL_Files/01_create_database_and_tables.sql;
   -- Continue with remaining files in numerical order
   ```

3. **Review LaTeX documentation:**
   - Each lab includes a `.tex` file with theoretical background and exercise explanations

## Key Concepts Covered

✓ Database Design (Normalization, Relationships)
✓ Data Types and Constraints
✓ Complex Queries (Subqueries, JOINs, Aggregation)
✓ Views for Data Abstraction
✓ Stored Procedures & Functions
✓ Triggers for Automation
✓ Events & Scheduling
✓ User Management & Permissions
✓ Performance Optimization (Indexes)
✓ Data Integrity & Auditing

## Learning Outcomes

After completing these labs, you will be able to:
- Design and create efficient database schemas
- Write complex SQL queries with multiple conditions
- Implement views for data security and abstraction
- Create functions and procedures for business logic
- Use triggers for automated data management
- Manage users and permissions
- Optimize queries with indexes
- Track changes and maintain audit trails
- Handle date/time operations
- Work with different data types effectively

## Author
Created as part of ITI Course - MySQL Module

## License
Educational use only

## Notes

- Some scripts may require prior execution of setup scripts
- Review `.tex` files for context and exercise requirements
- Modify scripts as needed to fit your MySQL configuration
- Always backup data before executing modification scripts
