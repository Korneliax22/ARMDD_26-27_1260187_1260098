IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Zones')
    CREATE TABLE [dbo].[STG_Zones](
        [code] [numeric](5,0) NOT NULL,
        [zone] [varchar](50)  NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Zones];
