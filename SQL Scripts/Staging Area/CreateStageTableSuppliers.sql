IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Suppliers')
    CREATE TABLE [dbo].[STG_Suppliers](
        [number]           [numeric](10,0) NOT NULL,
        [name]             [varchar](55)   NOT NULL,
        [taxpayer_number]  [varchar](20)   NULL,
        [city]             [varchar](43)   NULL,
        [zip_code]         [varchar](45)   NULL,
        [zone]             [numeric](5,0)  NULL,
        [type]             [varchar](20)   NULL,
        [nationality]      [varchar](20)   NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time](7)       NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time](7)       NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Suppliers];
