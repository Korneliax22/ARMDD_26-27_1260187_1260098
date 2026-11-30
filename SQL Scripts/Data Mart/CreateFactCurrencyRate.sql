IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Fact_CurrencyRate')
BEGIN
    CREATE TABLE [dbo].[Fact_CurrencyRate](
        [CurrencyKey]  [int]           NOT NULL,
        [DateKey]      [int]           NOT NULL,
        [ExchangeRate] [numeric](18,8) NOT NULL, -- Original ECB quotation: foreign units per 1 EUR (EUR = 1.00000000)
        CONSTRAINT [PK_Fact_CurrencyRate] PRIMARY KEY CLUSTERED
        (
            [CurrencyKey] ASC,
            [DateKey] ASC
        )
    ) ON [PRIMARY];
END;
