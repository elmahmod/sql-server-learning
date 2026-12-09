USE MASTER;

BACKUP DATABASE SchoolDB
TO DISK = 'D:\DB Backups\SchoolDB.bak'
WITH DIFFERENTIAL;

--A differential back up only backs up the parts of the database that have changed since the last full database backup.

