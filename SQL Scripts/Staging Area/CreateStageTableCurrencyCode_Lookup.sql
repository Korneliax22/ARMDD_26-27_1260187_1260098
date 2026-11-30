IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'CurrencyCode_Lookup')
BEGIN
    CREATE TABLE [dbo].[CurrencyCode_Lookup](
        [SourceCurrency] [nvarchar](11) NOT NULL PRIMARY KEY,
        [CurrencyCode]   [char](3)      NOT NULL,
        [CurrencyName]   [nvarchar](50) NOT NULL
    );

    INSERT INTO [dbo].[CurrencyCode_Lookup] ([SourceCurrency], [CurrencyCode], [CurrencyName])
    VALUES
        (N'EURO', 'EUR', N'Euro'),
        (N'EUR',  'EUR', N'Euro'),
        (N'GBP',  'GBP', N'British Pound Sterling'),
        (N'USD',  'USD', N'US Dollar');
END;
