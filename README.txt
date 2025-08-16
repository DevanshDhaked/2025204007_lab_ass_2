==================================================================
CS6.302 Software System Development - Lab 2
==================================================================

Student Name: Devansh Singh
Roll Number: 2025204007


==================================================================
VERY IMPORTANT: GIT REPOSITORY LINK
==================================================================


My Git Repo Link: https://github.com/DevanshDhaked/2025204007_lab_ass_2.git


Execution Order:
----------------

Step 1: Setup the Database and Tables
-------------------------------------
1. Create a new database schema in MySQL Workbench (e.g., `lab2_db`).
2. Use this new schema.
3. Run the entire script provided in the assignment document (the CREATE TABLE and INSERT statements) to set up the tables and load the sample data [cite: 9-59]. This will create the `Shows`, `Subscribers`, and `WatchHistory` tables.

Step 2: Create the Stored Procedures
-------------------------------------
Run the SQL scripts for each question in the following order to create the stored procedures.

1. Run `q1.sql` to create the `ListAllSubscribers` procedure.
2. Run `q2.sql` to create the `GetWatchHistoryBySubscriber` procedure.
3. Run `q3.sql` to create the `AddSubscriberIfNotExists` procedure.
4. Run `q4.sql` to create the `SendWatchTimeReport` procedure.
5. Run `q5.sql` to create the `GetAllSubscribersWatchHistory` procedure.

Step 3: Test the Procedures
-------------------------------------------
After the procedures have been created, you can test them by running the following commands in a query window:

-- Test for Question 1:
CALL ListAllSubscribers();

-- Test for Question 2
CALL GetWatchHistoryBySubscriber(2);

-- Test for Question 3 
CALL AddSubscriberIfNotExists('John Doe');

-- Test for Question 4:
CALL SendWatchTimeReport();

-- Test for Question 5:
CALL GetAllSubscribersWatchHistory();


==================================================================
FILE DESCRIPTIONS
==================================================================

- q1.sql: Contains the stored procedure `ListAllSubscribers()
- q2.sql: Contains the stored procedure `GetWatchHistoryBySubscriber(IN sub_id INT)
- q3.sql: Contains the stored procedure `AddSubscriberIfNotExists(IN subName VARCHAR(100))
- q4.sql: Contains the stored procedure `SendWatchTimeReport()
- q5.sql: Contains the stored procedure `GetAllSubscribersWatchHistory()