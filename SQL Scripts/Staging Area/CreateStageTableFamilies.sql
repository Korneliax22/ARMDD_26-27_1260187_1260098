IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Families')
    CREATE TABLE [dbo].[STG_Families](
        [reference]        [varchar](18) NOT NULL,
        [name]             [varchar](60) NOT NULL,
        [classification]   [varchar](20) NOT NULL,
        [create_date]      [date]        NULL,
        [create_time]      [time](7)     NULL,
        [last_update_date] [date]        NULL,
        [last_update_time] [time](7)     NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Families];
