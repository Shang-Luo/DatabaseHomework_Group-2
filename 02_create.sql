-- Du Yifan 21909467
PRAGMA foreign_keys=ON;

CREATE TABLE Dealer (
    DealerID INTEGER NOT NULL PRIMARY KEY,
    Name TEXT NOT NULL,
    Address TEXT NOT NULL,
    Postcode TEXT,
    Telephone TEXT NOT NULL,
    Email TEXT NOT NULL COLLATE NOCASE UNIQUE
);

CREATE TABLE Supplier (
    SupplierID INTEGER NOT NULL PRIMARY KEY,
    Name TEXT NOT NULL,
    Address TEXT NOT NULL,
    Postcode TEXT,
    Telephone TEXT NOT NULL,
    Email TEXT NOT NULL COLLATE NOCASE UNIQUE,
    IsManufacturer INTEGER NOT NULL CHECK(IsManufacturer IN (0,1))
);

CREATE TABLE BoatType (
    TypeID INTEGER NOT NULL PRIMARY KEY,
    Classification TEXT NOT NULL CHECK(Classification IN ('Sailboat','Motorboat','Rowing boat')),
    Size TEXT NOT NULL CHECK(Size IN ('Very large','Large','Standard','Small')),
    HalfDayRate NUMERIC NOT NULL CHECK(HalfDayRate>0),
    FullDayRate NUMERIC NOT NULL CHECK(FullDayRate>=HalfDayRate) ,
    UNIQUE(Classification,Size)
);

CREATE TABLE Customer (
    CustomerID INTEGER NOT NULL PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Address TEXT NOT NULL,
    Postcode TEXT,
    Telephone TEXT NOT NULL,
    Email TEXT NOT NULL COLLATE NOCASE UNIQUE CHECK(trim(Email)<>'' AND Email LIKE '%_@_%._%')
);

CREATE TABLE Boat (
    BoatID INTEGER NOT NULL PRIMARY KEY,
    TypeID INTEGER NOT NULL REFERENCES BoatType(TypeID),
    SupplierID INTEGER NOT NULL REFERENCES Supplier(SupplierID),
    DealerID INTEGER REFERENCES Dealer(DealerID),
    ModelName TEXT NOT NULL,
    PurchaseDate TEXT NOT NULL CHECK(date(PurchaseDate) IS NOT NULL AND date(PurchaseDate)=PurchaseDate),
    PurchasePrice NUMERIC NOT NULL CHECK(PurchasePrice>=0),
    LastServiceDate TEXT CHECK(LastServiceDate IS NULL OR date(LastServiceDate)=LastServiceDate),
    SaleDate TEXT CHECK(SaleDate IS NULL OR date(SaleDate)=SaleDate),
    SalePrice NUMERIC CHECK(SalePrice IS NULL OR SalePrice>=0) ,
    CHECK(SaleDate IS NULL OR SaleDate>=PurchaseDate),
    CHECK((SaleDate IS NULL AND SalePrice IS NULL AND DealerID IS NULL) OR (SaleDate IS NOT NULL AND SalePrice IS NOT NULL AND DealerID IS NOT NULL))
);

CREATE TABLE Enquiry (
    EnquiryID INTEGER NOT NULL PRIMARY KEY,
    CustomerID INTEGER NOT NULL REFERENCES Customer(CustomerID),
    EnquiryDate TEXT NOT NULL,
    Channel TEXT NOT NULL CHECK(Channel IN ('Telephone','In person','Writing','Email')),
    Details TEXT NOT NULL,
    FollowUpDate TEXT,
    FollowUpOutcome TEXT ,
    CHECK(EnquiryDate IS NULL OR (date(EnquiryDate) IS NOT NULL AND date(EnquiryDate)=EnquiryDate)),
    CHECK(FollowUpDate IS NULL OR (date(FollowUpDate) IS NOT NULL AND date(FollowUpDate)=FollowUpDate))
);

CREATE TABLE Reservation (
    ReservationID INTEGER NOT NULL PRIMARY KEY,
    CustomerID INTEGER NOT NULL REFERENCES Customer(CustomerID),
    TypeID INTEGER NOT NULL REFERENCES BoatType(TypeID),
    ReservationDate TEXT NOT NULL,
    RentStart TEXT NOT NULL,
    DueBack TEXT NOT NULL,
    HirePeriod NUMERIC NOT NULL CHECK(HirePeriod>=0.5 AND HirePeriod*2=CAST(HirePeriod*2 AS INTEGER)) ,
    PaidAmount NUMERIC NOT NULL DEFAULT 0 CHECK(PaidAmount>=0),
    PaidDate TEXT,
    CHECK(DueBack>=RentStart),
    CHECK(ReservationDate<=RentStart),
    CHECK((PaidAmount=0 AND PaidDate IS NULL) OR (PaidAmount>0 AND PaidDate IS NOT NULL)),
    CHECK(PaidDate IS NULL OR (date(PaidDate) IS NOT NULL AND date(PaidDate)=PaidDate)),
    CHECK(ReservationDate IS NULL OR (date(ReservationDate) IS NOT NULL AND date(ReservationDate)=ReservationDate)),
    CHECK(RentStart IS NULL OR (date(RentStart) IS NOT NULL AND date(RentStart)=RentStart)),
    CHECK(DueBack IS NULL OR (date(DueBack) IS NOT NULL AND date(DueBack)=DueBack))
);

CREATE TABLE Hire (
    HireID INTEGER NOT NULL PRIMARY KEY,
    CustomerID INTEGER NOT NULL REFERENCES Customer(CustomerID),
    ReservationID INTEGER UNIQUE REFERENCES Reservation(ReservationID),
    BoatID INTEGER NOT NULL REFERENCES Boat(BoatID),
    CreatedDate TEXT NOT NULL,
    RentStart TEXT NOT NULL,
    DueBack TEXT NOT NULL,
    ActualBack TEXT,
    HirePeriod NUMERIC NOT NULL CHECK(HirePeriod>=0.5 AND HirePeriod*2=CAST(HirePeriod*2 AS INTEGER)),
    AgreedPrice NUMERIC NOT NULL CHECK(AgreedPrice>=0),
    AmountPaid NUMERIC NOT NULL DEFAULT 0 CHECK(AmountPaid>=0 AND AmountPaid<=AgreedPrice),
    PaymentDate TEXT ,
    CHECK(DueBack>=RentStart),
    CHECK(CreatedDate<=RentStart),
    CHECK(ActualBack IS NULL OR ActualBack>=RentStart),
    CHECK((AmountPaid=0 AND PaymentDate IS NULL) OR (AmountPaid>0 AND PaymentDate IS NOT NULL)),
    CHECK(CreatedDate IS NULL OR (date(CreatedDate) IS NOT NULL AND date(CreatedDate)=CreatedDate)),
    CHECK(RentStart IS NULL OR (date(RentStart) IS NOT NULL AND date(RentStart)=RentStart)),
    CHECK(DueBack IS NULL OR (date(DueBack) IS NOT NULL AND date(DueBack)=DueBack)),
    CHECK(ActualBack IS NULL OR (date(ActualBack) IS NOT NULL AND date(ActualBack)=ActualBack)),
    CHECK(PaymentDate IS NULL OR (date(PaymentDate) IS NOT NULL AND date(PaymentDate)=PaymentDate))
);

CREATE TABLE Maintenance (
    MaintenanceID INTEGER NOT NULL PRIMARY KEY,
    BoatID INTEGER NOT NULL REFERENCES Boat(BoatID),
    JobType TEXT NOT NULL CHECK(JobType IN ('Service','Repair')),
    FaultDetails TEXT,
    FaultDate TEXT,
    StartDate TEXT,
    ActionTaken TEXT,
    ActionDate TEXT,
    Priority INTEGER NOT NULL DEFAULT 2 CHECK(Priority BETWEEN 1 AND 3) ,
    CHECK(Priority BETWEEN 1 AND 3),
    CHECK(ActionDate IS NULL OR StartDate IS NULL OR ActionDate>=StartDate),
    CHECK(FaultDate IS NULL OR (date(FaultDate) IS NOT NULL AND date(FaultDate)=FaultDate)),
    CHECK(StartDate IS NULL OR (date(StartDate) IS NOT NULL AND date(StartDate)=StartDate)),
    CHECK(ActionDate IS NULL OR (date(ActionDate) IS NOT NULL AND date(ActionDate)=ActionDate))
);

CREATE TABLE Part (
    PartID INTEGER NOT NULL PRIMARY KEY,
    SupplierID INTEGER NOT NULL REFERENCES Supplier(SupplierID),
    PartName TEXT NOT NULL,
    OpeningQuantity INTEGER NOT NULL DEFAULT 0 CHECK(OpeningQuantity>=0)
);

CREATE TABLE PartAlternateSupplier (
    PartID INTEGER NOT NULL PRIMARY KEY REFERENCES Part(PartID),
    SupplierID INTEGER NOT NULL REFERENCES Supplier(SupplierID)
);

CREATE TABLE PurchaseOrder (
    OrderNumber INTEGER NOT NULL PRIMARY KEY,
    SupplierID INTEGER NOT NULL REFERENCES Supplier(SupplierID),
    OrderDate TEXT NOT NULL ,
    CHECK(OrderDate IS NULL OR (date(OrderDate) IS NOT NULL AND date(OrderDate)=OrderDate))
);

CREATE TABLE PurchaseOrderLine (
    OrderNumber INTEGER NOT NULL REFERENCES PurchaseOrder(OrderNumber),
    LineNumber INTEGER NOT NULL CHECK(LineNumber>0),
    PartID INTEGER NOT NULL REFERENCES Part(PartID),
    QuantityOrdered INTEGER NOT NULL CHECK(QuantityOrdered>0),
    UnitPrice NUMERIC NOT NULL CHECK(UnitPrice>=0) ,
    PRIMARY KEY(OrderNumber,LineNumber)
);

CREATE TABLE Delivery (
    DeliveryID INTEGER NOT NULL PRIMARY KEY,
    SupplierID INTEGER NOT NULL REFERENCES Supplier(SupplierID),
    SupplierDeliveryNoteNo TEXT NOT NULL ,
    UNIQUE(SupplierID,SupplierDeliveryNoteNo)
);

CREATE TABLE PartReceipt (
    ReceiptID INTEGER NOT NULL PRIMARY KEY,
    OrderNumber INTEGER NOT NULL,
    LineNumber INTEGER NOT NULL,
    ReceivedDate TEXT NOT NULL,
    QuantityReceived INTEGER NOT NULL CHECK(QuantityReceived>0),
    DeliveryID INTEGER NOT NULL REFERENCES Delivery(DeliveryID) ,
    FOREIGN KEY(OrderNumber,LineNumber) REFERENCES PurchaseOrderLine(OrderNumber,LineNumber),
    CHECK(ReceivedDate IS NULL OR (date(ReceivedDate) IS NOT NULL AND date(ReceivedDate)=ReceivedDate))
);

CREATE TABLE MaintenancePart (
    MaintenanceID INTEGER NOT NULL REFERENCES Maintenance(MaintenanceID),
    PartID INTEGER NOT NULL REFERENCES Part(PartID),
    QuantityUsed INTEGER NOT NULL CHECK(QuantityUsed>0) ,
    PRIMARY KEY(MaintenanceID,PartID)
);

CREATE TRIGGER boat_manufacturer_insert
BEFORE INSERT ON Boat
WHEN NOT EXISTS(SELECT 1 FROM Supplier WHERE SupplierID=NEW.SupplierID AND IsManufacturer=1)
BEGIN
    SELECT RAISE(ABORT, 'C4: boat requires a manufacturer');
END;

CREATE TRIGGER part_manufacturer_insert
BEFORE INSERT ON Part
WHEN NOT EXISTS(SELECT 1 FROM Supplier WHERE SupplierID=NEW.SupplierID AND IsManufacturer=1)
BEGIN
    SELECT RAISE(ABORT, 'Part original supplier must be a manufacturer');
END;

CREATE TRIGGER part_alternate_insert
BEFORE INSERT ON PartAlternateSupplier
WHEN EXISTS(SELECT 1 FROM Part WHERE PartID=NEW.PartID AND SupplierID=NEW.SupplierID)
BEGIN
    SELECT RAISE(ABORT, 'Alternative must differ from original supplier');
END;

CREATE TRIGGER part_original_update_insert
BEFORE INSERT ON Part
WHEN EXISTS(SELECT 1 FROM PartAlternateSupplier WHERE PartID=NEW.PartID AND SupplierID=NEW.SupplierID)
BEGIN
    SELECT RAISE(ABORT, 'Original supplier cannot equal alternative');
END;

CREATE TRIGGER hire_customer_insert
BEFORE INSERT ON Hire
WHEN NEW.ReservationID IS NOT NULL AND NOT EXISTS(SELECT 1 FROM Reservation WHERE ReservationID=NEW.ReservationID AND CustomerID=NEW.CustomerID)
BEGIN
    SELECT RAISE(ABORT, 'Hire and reservation customer must agree');
END;

CREATE TRIGGER receipt_delivery_supplier_insert
BEFORE INSERT ON PartReceipt
WHEN NOT EXISTS(SELECT 1 FROM Delivery d JOIN PurchaseOrder p ON p.SupplierID=d.SupplierID WHERE d.DeliveryID=NEW.DeliveryID AND p.OrderNumber=NEW.OrderNumber)
BEGIN
    SELECT RAISE(ABORT, 'Delivery supplier must match order supplier');
END;

CREATE TRIGGER receipt_quantity_insert
BEFORE INSERT ON PartReceipt
WHEN NEW.QuantityReceived+COALESCE((SELECT SUM(QuantityReceived) FROM PartReceipt WHERE OrderNumber=NEW.OrderNumber AND LineNumber=NEW.LineNumber),0) > (SELECT QuantityOrdered FROM PurchaseOrderLine WHERE OrderNumber=NEW.OrderNumber AND LineNumber=NEW.LineNumber)
BEGIN
    SELECT RAISE(ABORT, 'Received quantity exceeds order line');
END;

CREATE TRIGGER order_part_supplier_insert
BEFORE INSERT ON PurchaseOrderLine
WHEN NOT EXISTS(SELECT 1 FROM PurchaseOrder o JOIN Part p ON p.PartID=NEW.PartID WHERE o.OrderNumber=NEW.OrderNumber AND (o.SupplierID=p.SupplierID OR EXISTS(SELECT 1 FROM PartAlternateSupplier a WHERE a.PartID=p.PartID AND a.SupplierID=o.SupplierID)))
BEGIN
    SELECT RAISE(ABORT, 'Part is not supplied by order supplier');
END;

CREATE TRIGGER customer_email_insert
BEFORE INSERT ON Customer
WHEN EXISTS(SELECT 1 FROM Supplier WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Dealer WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER supplier_email_insert
BEFORE INSERT ON Supplier
WHEN EXISTS(SELECT 1 FROM Customer WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Dealer WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER dealer_email_insert
BEFORE INSERT ON Dealer
WHEN EXISTS(SELECT 1 FROM Customer WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Supplier WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER boat_manufacturer_update
BEFORE UPDATE ON Boat
WHEN NOT EXISTS(SELECT 1 FROM Supplier WHERE SupplierID=NEW.SupplierID AND IsManufacturer=1)
BEGIN
    SELECT RAISE(ABORT, 'C4: boat requires a manufacturer');
END;

CREATE TRIGGER part_manufacturer_update
BEFORE UPDATE ON Part
WHEN NOT EXISTS(SELECT 1 FROM Supplier WHERE SupplierID=NEW.SupplierID AND IsManufacturer=1)
BEGIN
    SELECT RAISE(ABORT, 'Part original supplier must be a manufacturer');
END;

CREATE TRIGGER part_alternate_update
BEFORE UPDATE ON PartAlternateSupplier
WHEN EXISTS(SELECT 1 FROM Part WHERE PartID=NEW.PartID AND SupplierID=NEW.SupplierID)
BEGIN
    SELECT RAISE(ABORT, 'Alternative must differ from original supplier');
END;

CREATE TRIGGER part_original_update_update
BEFORE UPDATE ON Part
WHEN EXISTS(SELECT 1 FROM PartAlternateSupplier WHERE PartID=NEW.PartID AND SupplierID=NEW.SupplierID)
BEGIN
    SELECT RAISE(ABORT, 'Original supplier cannot equal alternative');
END;

CREATE TRIGGER hire_customer_update
BEFORE UPDATE ON Hire
WHEN NEW.ReservationID IS NOT NULL AND NOT EXISTS(SELECT 1 FROM Reservation WHERE ReservationID=NEW.ReservationID AND CustomerID=NEW.CustomerID)
BEGIN
    SELECT RAISE(ABORT, 'Hire and reservation customer must agree');
END;

CREATE TRIGGER receipt_delivery_supplier_update
BEFORE UPDATE ON PartReceipt
WHEN NOT EXISTS(SELECT 1 FROM Delivery d JOIN PurchaseOrder p ON p.SupplierID=d.SupplierID WHERE d.DeliveryID=NEW.DeliveryID AND p.OrderNumber=NEW.OrderNumber)
BEGIN
    SELECT RAISE(ABORT, 'Delivery supplier must match order supplier');
END;

CREATE TRIGGER receipt_quantity_update
BEFORE UPDATE ON PartReceipt
WHEN NEW.QuantityReceived+COALESCE((SELECT SUM(QuantityReceived) FROM PartReceipt WHERE OrderNumber=NEW.OrderNumber AND LineNumber=NEW.LineNumber AND ReceiptID<>OLD.ReceiptID),0) > (SELECT QuantityOrdered FROM PurchaseOrderLine WHERE OrderNumber=NEW.OrderNumber AND LineNumber=NEW.LineNumber)
BEGIN
    SELECT RAISE(ABORT, 'Received quantity exceeds order line');
END;

CREATE TRIGGER order_part_supplier_update
BEFORE UPDATE ON PurchaseOrderLine
WHEN NOT EXISTS(SELECT 1 FROM PurchaseOrder o JOIN Part p ON p.PartID=NEW.PartID WHERE o.OrderNumber=NEW.OrderNumber AND (o.SupplierID=p.SupplierID OR EXISTS(SELECT 1 FROM PartAlternateSupplier a WHERE a.PartID=p.PartID AND a.SupplierID=o.SupplierID)))
BEGIN
    SELECT RAISE(ABORT, 'Part is not supplied by order supplier');
END;

CREATE TRIGGER customer_email_update
BEFORE UPDATE ON Customer
WHEN EXISTS(SELECT 1 FROM Supplier WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Dealer WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER supplier_email_update
BEFORE UPDATE ON Supplier
WHEN EXISTS(SELECT 1 FROM Customer WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Dealer WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER dealer_email_update
BEFORE UPDATE ON Dealer
WHEN EXISTS(SELECT 1 FROM Customer WHERE lower(Email)=lower(NEW.Email)) OR EXISTS(SELECT 1 FROM Supplier WHERE lower(Email)=lower(NEW.Email))
BEGIN
    SELECT RAISE(ABORT, 'C2: email must be unique across contact tables');
END;

CREATE TRIGGER supplier_manufacturer_update
BEFORE UPDATE ON Supplier
WHEN OLD.IsManufacturer=1 AND NEW.IsManufacturer=0 AND (EXISTS(SELECT 1 FROM Boat WHERE SupplierID=OLD.SupplierID) OR EXISTS(SELECT 1 FROM Part WHERE SupplierID=OLD.SupplierID))
BEGIN
    SELECT RAISE(ABORT, 'Manufacturer is referenced by a boat or part');
END;

CREATE TRIGGER order_supplier_update
BEFORE UPDATE ON PurchaseOrder
WHEN NEW.SupplierID<>OLD.SupplierID AND (EXISTS(SELECT 1 FROM PurchaseOrderLine WHERE OrderNumber=OLD.OrderNumber) OR EXISTS(SELECT 1 FROM PartReceipt WHERE OrderNumber=OLD.OrderNumber))
BEGIN
    SELECT RAISE(ABORT, 'Cannot change supplier of a populated order');
END;

CREATE TRIGGER delivery_supplier_update
BEFORE UPDATE ON Delivery
WHEN NEW.SupplierID<>OLD.SupplierID AND EXISTS(SELECT 1 FROM PartReceipt WHERE DeliveryID=OLD.DeliveryID)
BEGIN
    SELECT RAISE(ABORT, 'Cannot change supplier of a used delivery');
END;

CREATE TRIGGER order_quantity_update
BEFORE UPDATE ON PurchaseOrderLine
WHEN NEW.QuantityOrdered<COALESCE((SELECT SUM(QuantityReceived) FROM PartReceipt WHERE OrderNumber=OLD.OrderNumber AND LineNumber=OLD.LineNumber),0)
BEGIN
    SELECT RAISE(ABORT, 'Order quantity below receipts');
END;

CREATE TRIGGER reservation_customer_update
BEFORE UPDATE ON Reservation
WHEN NEW.CustomerID<>OLD.CustomerID AND EXISTS(SELECT 1 FROM Hire WHERE ReservationID=OLD.ReservationID)
BEGIN
    SELECT RAISE(ABORT, 'Cannot change customer of converted reservation');
END;
