IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Currency')
BEGIN
    CREATE TABLE [dbo].[Dim_Currency](
        [CurrencyKey]  [int] IDENTITY(1,1) NOT NULL,
        [CurrencyCode] [char](3)           NOT NULL,
        [CurrencyName] [varchar](50)       NOT NULL,
        CONSTRAINT [PK_Dim_Currency] PRIMARY KEY CLUSTERED ([CurrencyKey] ASC)
    ) ON [PRIMARY];

    CREATE UNIQUE NONCLUSTERED INDEX [IX_Dim_Currency_CurrencyCode] ON [dbo].[Dim_Currency]
    (
        [CurrencyCode] ASC
    );

    INSERT INTO [dbo].[Dim_Currency] ([CurrencyCode], [CurrencyName])
    VALUES ('EUR', 'Euro');
END;
