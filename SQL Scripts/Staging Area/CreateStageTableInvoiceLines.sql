IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_InvoiceLines')
    CREATE TABLE [dbo].[STG_InvoiceLines](
        [invoice_line_stamp_id] [char](25)      NOT NULL,
        [invoice_stamp_id]      [char](25)      NOT NULL,
        [product]               [char](18)      NOT NULL,
        [quantity]              [numeric](14,4) NOT NULL,
        [unit_price]            [numeric](19,6) NOT NULL,
        [line_total]            [numeric](19,6) NOT NULL,
        [line_vat]              [numeric](19,6) NULL,
        [create_date]           [date]          NULL,
        [create_time]           [time](7)       NULL,
        [last_update_date]      [date]          NULL,
        [last_update_time]      [time](7)       NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_InvoiceLines];
