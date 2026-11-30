IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Supplier')
BEGIN
    CREATE TABLE [dbo].[Dim_Supplier](
        [SupplierKey]    [int] IDENTITY(1,1) NOT NULL,
        [SupplierNumber] [numeric](10,0)     NOT NULL,
        [Name]           [varchar](100)      NOT NULL,
        [TaxpayerNumber] [varchar](20)       NULL,
        [City]           [varchar](50)       NULL,
        [ZipCode]        [varchar](45)       NULL,
        [ZoneCode]       [numeric](5,0)      NULL,
        [ZoneName]       [varchar](50)       NULL,
        [SupplierType]   [varchar](50)       NULL,
        [Nationality]    [varchar](50)       NULL,
        [StartDate]      [datetime2](0)      NOT NULL,
        [EndDate]        [datetime2](0)      NOT NULL,
        [IsCurrent]      [bit]               NOT NULL,
        CONSTRAINT [PK_Dim_Supplier] PRIMARY KEY CLUSTERED ([SupplierKey] ASC)
    ) ON [PRIMARY];

    CREATE NONCLUSTERED INDEX [IX_Dim_Supplier_SupplierNumber] ON [dbo].[Dim_Supplier]
    (
        [SupplierNumber] ASC
    );
END;
