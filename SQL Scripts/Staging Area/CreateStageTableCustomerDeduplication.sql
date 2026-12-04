IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Customer_Survivors')
    CREATE TABLE [dbo].[Customer_Survivors](
        [_key_in]          [int]           NULL,
        [_key_out]         [int]           NULL,
        [number]           [numeric](10,0) NOT NULL,
        [name]             [varchar](55)   NULL,
        [taxpayer_number]  [varchar](20)   NULL,
        [email]            [varchar](45)   NULL,
        [phone]            [varchar](60)   NULL,
        [address]          [varchar](55)   NULL,
        [clity]            [varchar](43)   NULL,
        [zip_code]         [varchar](45)   NULL,
        [zone]             [numeric](5,0)  NULL,
        [type]             [varchar](20)   NULL,
        [segment]          [varchar](25)   NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[Customer_Survivors];

IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Customer_DuplicatesBetweenSources')
    CREATE TABLE [dbo].[Customer_DuplicatesBetweenSources](
        [number]               [numeric](10,0) NOT NULL,
        [name]                 [varchar](55)   NULL,
        [taxpayer_number]      [varchar](20)   NULL,
        [address]              [varchar](55)   NULL,
        [clity]                [varchar](43)   NULL,
        [MasterCustomerNumber] [numeric](10,0) NOT NULL,
        [MasterName]           [varchar](100)  NULL,
        [MasterTaxpayerNumber] [varchar](20)   NULL,
        [_Similarity]          [real]          NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[Customer_DuplicatesBetweenSources];

IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Customer_DuplicatesInsideSource')
    CREATE TABLE [dbo].[Customer_DuplicatesInsideSource](
        [_key_in]          [int]           NULL,
        [_key_out]         [int]           NULL,
        [number]           [numeric](10,0) NULL,
        [name]             [varchar](55)   NULL,
        [taxpayer_number]  [varchar](20)   NULL,
        [address]          [varchar](55)   NULL,
        [clity]            [varchar](43)   NULL,
        [name_clean]       [varchar](55)   NULL,
        [address_clean]    [varchar](55)   NULL,
        [_Similarity]      [real]          NULL
    );
ELSE
    TRUNCATE TABLE [dbo].[Customer_DuplicatesInsideSource];

IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Customer_Mapping')
    CREATE TABLE [dbo].[Customer_Mapping](
        [OriginalCustomerNumber] [numeric](10,0) NOT NULL,
        [MasterCustomerNumber]   [numeric](10,0) NOT NULL,
        [MatchMethod]            [varchar](20)   NOT NULL,
        [DecisionDate]           [datetime2](0)  NOT NULL,
        CONSTRAINT [PK_Customer_Mapping] PRIMARY KEY CLUSTERED ([OriginalCustomerNumber] ASC)
    );