IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Customers')
    CREATE TABLE [dbo].[STG_Customers](
        [number]           [numeric](10,0) NOT NULL,
        [name]             [varchar](55)   NOT NULL,
        [taxpayer_number]  [varchar](20)   NULL,
        [phone]            [varchar](60)   NULL,
        [email]            [varchar](45)   NULL,
        [address]          [varchar](55)   NULL,
        [clity]            [varchar](43)   NULL,
        [zip_code]         [varchar](45)   NULL,
        [zone]             [numeric](5,0)  NULL,
        [type]             [varchar](20)   NULL,
        [segment]          [varchar](25)   NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time](7)       NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time](7)       NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Customers];
