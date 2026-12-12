IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'Dim_Date')
BEGIN
    CREATE TABLE [dbo].[Dim_Date](
        [DateKey]          [int]         NOT NULL,
        [FullDate]         [date]        NULL,
        [DayOfWeekNumber]  [tinyint]     NULL,
        [DayOfWeekName]    [varchar](15) NOT NULL,
        [IsWeekend]        [varchar](3)         NOT NULL,
        [DayOfMonth]       [tinyint]     NULL,
        [IsMonthEnd]       [varchar](3)        NOT NULL,
        [WeekNumberOfYear] [tinyint]     NULL,
        [MonthNumber]      [tinyint]     NULL,
        [MonthName]        [varchar](15) NOT NULL,
        [QuarterNumber]    [tinyint]     NULL,
        [HalfYearNumber]   [tinyint]     NULL,
        [Year]             [smallint]    NULL,
        [Season]           [varchar](15) NOT NULL,
        CONSTRAINT [PK_Dim_Date] PRIMARY KEY CLUSTERED ([DateKey] ASC)
    ) ON [PRIMARY];

    INSERT INTO [dbo].[Dim_Date]
        ([DateKey], [FullDate], [DayOfWeekNumber], [DayOfWeekName], [IsWeekend],
         [DayOfMonth], [IsMonthEnd], [WeekNumberOfYear], [MonthNumber], [MonthName],
         [QuarterNumber], [HalfYearNumber], [Year], [Season])
    VALUES
        (-1, NULL, NULL, 'Not Paid', 'No', NULL, 'No', NULL, NULL, 'Not Paid', NULL, NULL, NULL, 'Not Paid'),
        (-2, NULL, NULL, 'Unknown',  'No', NULL, 'No', NULL, NULL, 'Unknown',  NULL, NULL, NULL, 'Unknown');
END;
