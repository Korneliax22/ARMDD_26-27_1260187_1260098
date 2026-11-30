IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Customer')
BEGIN
    CREATE TABLE [dbo].[Dim_Customer](
        [CustomerKey]    [int] IDENTITY(1,1) NOT NULL,
        [CustomerNumber] [numeric](10,0)     NOT NULL,
        [Name]           [varchar](100)      NOT NULL,
        [TaxpayerNumber] [varchar](20)       NULL,
        [Email]          [varchar](100)      NULL,
        [Phone]          [varchar](60)       NULL,
        [Address]        [varchar](150)      NULL,
        [City]           [varchar](50)       NULL,
        [ZipCode]        [varchar](45)       NULL,
        [ZoneCode]       [numeric](5,0)      NULL,
        [ZoneName]       [varchar](50)       NULL,
        [CustomerType]   [varchar](30)       NULL,
        [Segment]        [varchar](30)       NULL,
        [StartDate]      [datetime2](0)      NOT NULL,
        [EndDate]        [datetime2](0)      NOT NULL,
        [IsCurrent]      [bit]               NOT NULL,
        CONSTRAINT [PK_Dim_Customer] PRIMARY KEY CLUSTERED ([CustomerKey] ASC)
    ) ON [PRIMARY];

    CREATE NONCLUSTERED INDEX [IX_Dim_Customer_CustomerNumber] ON [dbo].[Dim_Customer]
    (
        [CustomerNumber] ASC
    );
END;
