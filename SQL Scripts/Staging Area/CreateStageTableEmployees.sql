IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Employees')
    CREATE TABLE [dbo].[STG_Employees](
        [number]           [numeric](6,0) NOT NULL,
        [code]             [varchar](20)  NOT NULL,
        [name]             [varchar](30)  NOT NULL,
        [group]            [varchar](20)  NOT NULL,
        [departament]      [varchar](20)  NOT NULL,
        [email]            [varchar](100) NULL,
        [chief]            [numeric](6,0) NULL,
        [create_date]      [date]         NULL,
        [create_time]      [time](7)      NULL,
        [last_update_date] [date]         NULL,
        [last_update_time] [time](7)      NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Employees];
