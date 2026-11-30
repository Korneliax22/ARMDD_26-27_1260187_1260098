IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Categories')
    CREATE TABLE [dbo].[STG_Categories](
        [Code]     [int]         NOT NULL,
        [Category] [varchar](35) NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Categories];
