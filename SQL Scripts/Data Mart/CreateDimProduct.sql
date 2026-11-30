IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Product')
BEGIN
    CREATE TABLE [dbo].[Dim_Product](
        [ProductKey]       [int] IDENTITY(1,1) NOT NULL,
        [ProductReference] [char](18)          NOT NULL,
        [Designation]      [varchar](100)      NULL,
        [FamilyReference]  [varchar](18)       NULL,
        [FamilyName]       [varchar](60)       NULL,
        [CategoryCode]     [int]               NULL,
        [CategoryName]     [varchar](50)       NULL,
        [Classification]   [varchar](50)       NULL,
        [VATRate]          [numeric](5,2)      NULL,
        [CurrentSellPrice] [numeric](19,6)     NULL,
        [StartDate]        [datetime2](0)      NOT NULL,
        [EndDate]          [datetime2](0)      NOT NULL,
        [IsCurrent]        [bit]               NOT NULL,
        CONSTRAINT [PK_Dim_Product] PRIMARY KEY CLUSTERED ([ProductKey] ASC)
    ) ON [PRIMARY];

    CREATE NONCLUSTERED INDEX [IX_Dim_Product_ProductReference] ON [dbo].[Dim_Product]
    (
        [ProductReference] ASC
    );
END;
