-- 1. Ensure the directory C:\data exists before running this
BACKUP DATABASE FIFA2026 
TO DISK = 'C:\data\FIFA2026_FullBackup.bak'
WITH FORMAT,
     MEDIANAME = 'FIFA2026_Backups',
     NAME = 'Full Backup of FIFA2026';
GO