IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Fact_Sales')
BEGIN
    CREATE TABLE [dbo].[Fact_Sales](
        [SalesFactKey]                   [bigint] IDENTITY(1,1) NOT NULL,
        [InvoiceLineStampID]             [char](25)             NOT NULL,
        [InvoiceStampID]                 [char](25)             NOT NULL,
        [CustomerKey]                    [int]                  NOT NULL,
        [ProductKey]                     [int]                  NOT NULL,
        [EmployeeKey]                    [int]                  NOT NULL,
        [SupplierKey]                    [int]                  NOT NULL,
        [InvoiceDateKey]                 [int]                  NOT NULL,
        [PaymentDateKey]                 [int]                  NOT NULL,
        [ExchangeRateDateKey]            [int]                  NOT NULL,
        [CurrencyKey]                    [int]                  NOT NULL,
        [ExchangeRateToEUR]              [numeric](18,8)        NOT NULL,
        [Quantity]                       [numeric](14,4)        NOT NULL,
        [UnitPrice_Original]             [numeric](19,6)        NOT NULL,
        [LineTotalExclVAT_Original]      [numeric](19,6)        NOT NULL,
        [LineVAT_Original]               [numeric](19,6)        NOT NULL,
        [LineTotalInclVAT_Original]      [numeric](19,6)        NOT NULL,
        [AllocatedShippingCost_Original] [numeric](19,6)        NOT NULL,
        [FinalLineTotal_Original]        [numeric](19,6)        NOT NULL,
        [UnitPrice_EUR]                  [numeric](19,6)        NOT NULL,
        [LineTotalExclVAT_EUR]           [numeric](19,6)        NOT NULL,
        [LineVAT_EUR]                    [numeric](19,6)        NOT NULL,
        [LineTotalInclVAT_EUR]           [numeric](19,6)        NOT NULL,
        [AllocatedShippingCost_EUR]      [numeric](19,6)        NOT NULL,
        [FinalLineTotal_EUR]             [numeric](19,6)        NOT NULL,
        CONSTRAINT [PK_Fact_Sales] PRIMARY KEY CLUSTERED ([SalesFactKey] ASC),
        CONSTRAINT [UQ_Fact_Sales_InvoiceLineStampID] UNIQUE NONCLUSTERED ([InvoiceLineStampID] ASC)
    ) ON [PRIMARY];
END;
