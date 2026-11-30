IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_Invoices')
    CREATE TABLE [dbo].[STG_Invoices](
        [invoice_stamp_id] [char](25)      NOT NULL,
        [invoice_date]     [date]          NOT NULL,
        [customer]         [numeric](10,0) NOT NULL,
        [employee]         [numeric](6,0)  NOT NULL,
        [payment_date]     [date]          NULL,
        [currency]         [varchar](11)   NOT NULL,
        [products_total]   [numeric](19,6) NULL,
        [shipping_cost]    [numeric](19,6) NULL,
        [total_for_vat]    [numeric](19,6) NULL,
        [vat_value]        [numeric](19,6) NULL,
        [final_total]      [numeric](19,6) NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time](7)       NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time](7)       NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_Invoices];
