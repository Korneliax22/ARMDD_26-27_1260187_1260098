IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Products')
    CREATE TABLE [dbo].[STG_Products](
        [reference]          [char](18)      NOT NULL,
        [designation]        [char](60)      NULL,
        [family]             [varchar](18)   NULL,
        [category]           [int]           NULL,
        [classification]     [varchar](20)   NULL,
        [supplyer]           [numeric](10,0) NULL,
        [vat_rate]           [numeric](2,0)  NULL,
        [current_sell_price] [numeric](19,6) NULL,
        [create_date]        [date]          NULL,
        [create_time]        [time](7)       NULL,
        [last_update_date]   [date]          NULL,
        [last_update_time]   [time](7)       NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Products];
