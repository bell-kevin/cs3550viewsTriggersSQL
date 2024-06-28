-- Create table statement for [Order Details Audit Trail]
CREATE TABLE [Order Details Audit Trail] (
    OrderID int,
    ProductID int,
    UserName nvarchar(128),
    TimeStamp datetime,
    OldUnitPrice money,
    NewUnitPrice money
);


-- Create trigger statement for auditing updates on [Order Details]
CREATE TRIGGER trg_UpdateOrderDetails
ON [Order Details]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(UnitPrice)
    BEGIN
        INSERT INTO [Order Details Audit Trail] (OrderID, ProductID, UserName, TimeStamp, OldUnitPrice, NewUnitPrice)
        SELECT 
            d.OrderID,
            d.ProductID,
            SYSTEM_USER,
            GETDATE(),
            d.UnitPrice,
            i.UnitPrice
        FROM 
            deleted d
        JOIN 
            inserted i ON d.OrderID = i.OrderID AND d.ProductID = i.ProductID;
    END
END;

-- Update statement to trigger the audit trail trigger
UPDATE [Order Details]
SET UnitPrice = UnitPrice * 1.1
WHERE OrderID = 10248 AND ProductID = 11;

-- Select query to demonstrate the audit trail
SELECT * FROM [Order Details Audit Trail];
