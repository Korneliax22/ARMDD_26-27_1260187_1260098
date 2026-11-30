IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Employee')
BEGIN
    CREATE TABLE [dbo].[Dim_Employee](
        [EmployeeKey]    [int] IDENTITY(1,1) NOT NULL,
        [EmployeeNumber] [numeric](6,0)      NOT NULL,
        [EmployeeCode]   [varchar](20)       NOT NULL,
        [Name]           [varchar](100)      NOT NULL,
        [EmployeeGroup]  [varchar](50)       NOT NULL,
        [Department]     [varchar](50)       NOT NULL,
        [Email]          [varchar](100)      NULL,
        [ChiefNumber]    [numeric](6,0)      NULL,
        [ChiefKey]       [int]               NULL,
        [StartDate]      [datetime2](0)      NOT NULL,
        [EndDate]        [datetime2](0)      NOT NULL,
        [IsCurrent]      [bit]               NOT NULL,
        CONSTRAINT [PK_Dim_Employee] PRIMARY KEY CLUSTERED ([EmployeeKey] ASC)
    ) ON [PRIMARY];

    CREATE NONCLUSTERED INDEX [IX_Dim_Employee_EmployeeNumber] ON [dbo].[Dim_Employee]
    (
        [EmployeeNumber] ASC
    );
END;
