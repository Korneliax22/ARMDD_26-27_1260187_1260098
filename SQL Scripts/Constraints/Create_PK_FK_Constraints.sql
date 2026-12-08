IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_Dim_Customer')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_Dim_Customer]
    FOREIGN KEY([CustomerKey]) REFERENCES [dbo].[Dim_Customer] ([CustomerKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_Dim_Customer];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_Dim_Product')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_Dim_Product]
    FOREIGN KEY([ProductKey]) REFERENCES [dbo].[Dim_Product] ([ProductKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_Dim_Product];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_Dim_Employee')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_Dim_Employee]
    FOREIGN KEY([EmployeeKey]) REFERENCES [dbo].[Dim_Employee] ([EmployeeKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_Dim_Employee];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_Dim_Supplier')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_Dim_Supplier]
    FOREIGN KEY([SupplierKey]) REFERENCES [dbo].[Dim_Supplier] ([SupplierKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_Dim_Supplier];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_InvoiceDate')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_InvoiceDate]
    FOREIGN KEY([InvoiceDateKey]) REFERENCES [dbo].[Dim_Date] ([DateKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_InvoiceDate];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_PaymentDate')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_PaymentDate]
    FOREIGN KEY([PaymentDateKey]) REFERENCES [dbo].[Dim_Date] ([DateKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_PaymentDate];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_ExchangeRateDate')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_ExchangeRateDate]
    FOREIGN KEY([ExchangeRateDateKey]) REFERENCES [dbo].[Dim_Date] ([DateKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_ExchangeRateDate];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Fact_Sales_Dim_Currency')
BEGIN
    ALTER TABLE [dbo].[Fact_Sales] WITH CHECK ADD CONSTRAINT [FK_Fact_Sales_Dim_Currency]
    FOREIGN KEY([CurrencyKey]) REFERENCES [dbo].[Dim_Currency] ([CurrencyKey]);
    ALTER TABLE [dbo].[Fact_Sales] CHECK CONSTRAINT [FK_Fact_Sales_Dim_Currency];
END;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Dim_Employee_ChiefKey')
BEGIN
    ALTER TABLE [dbo].[Dim_Employee] WITH CHECK ADD CONSTRAINT [FK_Dim_Employee_ChiefKey]
    FOREIGN KEY([ChiefKey]) REFERENCES [dbo].[Dim_Employee] ([EmployeeKey]);
    ALTER TABLE [dbo].[Dim_Employee] CHECK CONSTRAINT [FK_Dim_Employee_ChiefKey];
END;