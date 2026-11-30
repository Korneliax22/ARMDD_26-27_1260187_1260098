IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'STG_ExchangeRates')
    CREATE TABLE [dbo].[STG_ExchangeRates](
        [RateDate]     [date]          NOT NULL,
        [CurrencyCode] [char](3)       NOT NULL,
        [CurrencyName] [varchar](50)   NULL,
        [ExchangeRate] [numeric](18,8) NOT NULL -- Original ECB quotation: foreign units per 1 EUR (EUR = 1.00000000)
    );
ELSE
    TRUNCATE TABLE [dbo].[STG_ExchangeRates];
