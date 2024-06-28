-- Trigger for FK_Orders_Customers with NO ACTION on update
CREATE TRIGGER fk_orders_customers_on_update_no_action
ON Customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN deleted d ON i.CustomerID = d.CustomerID
        WHERE i.CustomerID <> d.CustomerID
    )
    BEGIN
        RAISERROR ('Update not allowed.', 16, 1);
        ROLLBACK;
    END
END;

-- Trigger for FK_Orders_Customers with CASCADE on update
CREATE TRIGGER fk_orders_customers_on_update_cascade
ON Customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE Orders
    SET CustomerID = i.CustomerID
    FROM Orders o
    JOIN inserted i ON o.CustomerID = i.CustomerID;
END;

-- Trigger for FK_Orders_Shippers with NO ACTION on update
CREATE TRIGGER fk_orders_shippers_on_update_no_action
ON Shippers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN deleted d ON i.ShipperID = d.ShipperID
        WHERE i.ShipperID <> d.ShipperID
    )
    BEGIN
        RAISERROR ('Update not allowed.', 16, 1);
        ROLLBACK;
    END
END;

-- Trigger for FK_Orders_Shippers with CASCADE on update
CREATE TRIGGER fk_orders_shippers_on_update_cascade
ON Shippers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE Orders
    SET ShipVia = i.ShipperID
    FROM Orders o
    JOIN inserted i ON o.ShipVia = i.ShipperID;
END;


-- Update statements to demonstrate triggers for FK_Orders_Customers

-- Disable foreign key constraints
ALTER TABLE Orders NOCHECK CONSTRAINT FK_Orders_Customers;
ALTER TABLE Orders NOCHECK CONSTRAINT FK_Orders_Shippers;

-- Demonstrate FK_Orders_Customers with NO ACTION
BEGIN TRANSACTION;
    DISABLE TRIGGER fk_orders_customers_on_update_no_action ON Customers;

    -- Attempt update (should not raise an error)
    UPDATE Customers
    SET CustomerID = 'NEWID'
    WHERE CustomerID = 'ALFKI';

    ENABLE TRIGGER fk_orders_customers_on_update_no_action ON Customers;
COMMIT;

-- Demonstrate FK_Orders_Customers with CASCADE
BEGIN TRANSACTION;
    DISABLE TRIGGER fk_orders_customers_on_update_no_action ON Customers;
    ENABLE TRIGGER fk_orders_customers_on_update_cascade ON Customers;

    -- Update to trigger the CASCADE trigger
    UPDATE Customers
    SET CustomerID = 'NEWID2'
    WHERE CustomerID = 'NEWID';

    -- Select query to show the update cascaded
    SELECT * FROM Orders WHERE CustomerID = 'NEWID2';

    ENABLE TRIGGER fk_orders_customers_on_update_no_action ON Customers;
    DISABLE TRIGGER fk_orders_customers_on_update_cascade ON Customers;
COMMIT;

-- Re-enable foreign key constraints
ALTER TABLE Orders CHECK CONSTRAINT FK_Orders_Customers;
ALTER TABLE Orders CHECK CONSTRAINT FK_Orders_Shippers;
