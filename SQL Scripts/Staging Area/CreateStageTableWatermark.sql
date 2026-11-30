IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'ETL_Watermark')
BEGIN
    CREATE TABLE [dbo].[ETL_Watermark](
        [SourceTableName]       [varchar](50)  NOT NULL,
        [LastExtractedDateTime] [datetime2](0) NOT NULL,
        [LastExtractedKey]      [varchar](50)  NULL,
        CONSTRAINT [PK_ETL_Watermark] PRIMARY KEY CLUSTERED ([SourceTableName] ASC)
    ) ON [PRIMARY];

    INSERT INTO [dbo].[ETL_Watermark] ([SourceTableName], [LastExtractedDateTime], [LastExtractedKey])
    VALUES
        ('invoices',       '1900-01-01 00:00:00', NULL),
        ('invoices_lines', '1900-01-01 00:00:00', NULL),
        ('customers',      '1900-01-01 00:00:00', NULL),
        ('products',       '1900-01-01 00:00:00', NULL),
        ('employees',      '1900-01-01 00:00:00', NULL),
        ('suplliers',      '1900-01-01 00:00:00', NULL),
        ('families',       '1900-01-01 00:00:00', NULL),
        ('ecb_csv',        '1900-01-01 00:00:00', NULL);
END;
