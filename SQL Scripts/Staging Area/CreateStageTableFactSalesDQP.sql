IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'FactSalesDQP')
    CREATE TABLE [dbo].[FactSalesDQP](
        [invoice_line_stamp_id] [char](25)      NULL,
        [invoice_stamp_id]      [char](25)      NULL,
        [customer]              [numeric](10,0) NULL,
        [employee]              [numeric](6,0)  NULL,
        [product]               [char](18)      NULL,
        [invoice_date]          [date]          NULL,
        [currency]              [nvarchar](11)  NULL,
        [quantity]              [numeric](14,4) NULL,
        [unit_price]            [numeric](19,6) NULL,
        [line_total]            [numeric](19,6) NULL,
        [line_vat]              [numeric](19,6) NULL,
        [DQP]                   [nvarchar](150) NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[FactSalesDQP];
