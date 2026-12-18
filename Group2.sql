DROP TABLE IF EXISTS MaintenancePart;
DROP TABLE IF EXISTS PartReceipt;
DROP TABLE IF EXISTS Delivery;
DROP TABLE IF EXISTS PurchaseOrderLine;
DROP TABLE IF EXISTS PurchaseOrder;
DROP TABLE IF EXISTS PartAlternateSupplier;
DROP TABLE IF EXISTS Part;
DROP TABLE IF EXISTS Maintenance;
DROP TABLE IF EXISTS Hire;
DROP TABLE IF EXISTS Reservation;
DROP TABLE IF EXISTS Enquiry;
DROP TABLE IF EXISTS Boat;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS BoatType;
DROP TABLE IF EXISTS Supplier;
DROP TABLE IF EXISTS Dealer;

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
    Priority INTEGER NOT NULL DEFAULT 2 CHECK(Priority BETWEEN 1 AND 3),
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

-- Case-study values and explicitly documented required mappings.

-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (1, 'Dalis Vannoort', '77 A828, Appin', NULL, '07574137463', 'dvannoort0@salon.com');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (2, 'Joe''s Junk', '15 Back Lane, Buxton', 'BU27 3LP', '07365534221', 'JoesJunk@zdnet.com');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (3, 'Hoebart Kubera', '4 Finedon House, Marine Parade, Littlestone', NULL, '07874051869', 'hkubera2@who.int');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (4, 'Eva Iacomettii', '9 Hartlands, Onslow Road, Newent', NULL, '07880072148', 'eiacomettii3@admin.ch');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (5, 'Alley Pate', '07610 Arizona Alley', NULL, '07822040557', 'apate4@gnu.org');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (6, 'Korrie Legge', '1076 Evesham Road, Astwood Bank', NULL, '07380018233', 'klegge5@reference.com');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (7, 'Minne Hinkens', '53 Balby Road, Balby', NULL, '07978390430', 'mhinkens6@smh.com.au');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (8, 'Inigo MacAllaster', '1910 Farwell Plaza', NULL, '07893419552', 'imacallaster7@blogspot.com');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (9, 'Linell Skeeles', '57 Great Russell Street, London', NULL, '07532931207', 'lskeeles8@goo.gl');
-- Appendix C p16
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (10, 'Sioux Drogan', '75 Thomas Parsons Square, Ely', NULL, '07417098738', 'sdrogan9@dropbox.com');
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (1, 'SuperBoat', 'Unit 7 Centurion Court, Leyland', 'PR25 3UO', '01772459666', 'admin@superboat.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (2, 'Explorer Boats UK', 'Meadow Lane, Burscough', NULL, '01704807654', 'admin@explorerboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (3, 'The Northwich Boat Company', 'Unit 1 Kings Lock Boatyard Booth Lane, Middlewich', NULL, '01270160160', 'admin@northwichboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (4, 'Collingwood Boat Builders', '29 Townsend Street', NULL, '01513742985', 'admin@collingwoodboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (5, 'Elton Moss Boat Builders', 'Unit 4 Kings Lock Boatyard Booth Lane, Middlewich', NULL, '01270760160', 'admin@eltonmossboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (6, 'Aintree Boat Company Ltd', 'Brookfield Drive, Liverpool', NULL, '01515239000', 'admin@aintreeboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (7, 'Braidbar Boats Ltd', 'Lord Vernons Wharf Lyme Road Higher, Poynton', NULL, '01625873471', 'admin@braidbarboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (8, 'Bourne Boat Builders Ltd', 'Teddesley Road, Penkridge', NULL, '01785714692', 'admin@bourneboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (9, 'Stoke on Trent Boat Building Co Ltd', 'Longport Wharf Station Street, Stoke-on-Trent', NULL, '01782813831', 'admin@stokeboats.co.uk', 1);
-- Appendix C p16
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (10, 'MGM Boats Narrowboat Builders', '27 Mill Lane, Leicester', NULL, '01162640009', 'admin@mgmboats.co.uk', 1);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (1, 'Sailboat', 'Very large', 170, 240);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (2, 'Sailboat', 'Large', 120, 180);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (3, 'Sailboat', 'Standard', 100, 160);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (4, 'Sailboat', 'Small', 90, 140);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (5, 'Motorboat', 'Very large', 175, 280);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (6, 'Motorboat', 'Large', 150, 240);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (7, 'Motorboat', 'Standard', 125, 200);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (8, 'Motorboat', 'Small', 110, 170);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (9, 'Rowing boat', 'Very large', 100, 160);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (10, 'Rowing boat', 'Large', 90, 140);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (11, 'Rowing boat', 'Standard', 80, 120);
-- Appendix C p17 complete price list
INSERT INTO BoatType (TypeID, Classification, Size, HalfDayRate, FullDayRate) VALUES (12, 'Rowing boat', 'Small', 70, 110);
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (1, 'Dion', 'Brodnecke', '9 Oak Street, Liverpool', NULL, '07174826351', 'dbroes1d@who.int');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (2, 'Scarlett', 'Galley', '886 Northport Parkway, Liverpool', NULL, '03260476982', 'scargr1c@imgur.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (3, 'Sissy', 'Gadson', '95 Putney Road, Liverpool', NULL, '04924556740', 'sgadson1b@ucoz.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (4, 'Tabby', 'Minichi', '6 Amoth Court, Warrington', NULL, '07795213673', 'minitabc@imgur.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (5, 'Nellie', 'Greenmon', '40 Graceland Crossing, Liverpool', NULL, '03816078215', 'nelliegreen12@patch.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (6, 'Hanny', 'Marsters', '2 Almo Trail, Liverpool', NULL, '07075576685', 'hmarsters@netlog.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (7, 'Oswell', 'Aspinell', '64 Jackson Road, Liverpool', NULL, '09931348133', 'OsAspinell@digg.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (8, 'Florance', 'Baston', '40 Magdeline Lane, Warrington', NULL, '07315082134', 'FloBar@dirtg.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (9, 'Candice', 'Tumilson', '1 Farragut Parkway, Liverpool', NULL, '016398246574', 'canditum15@bloomberg.com');
-- Appendix C p17
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (10, 'Clair', 'Bavin', '87 Toban Drive, Liverpool', NULL, '06245985897', 'clairBav@sprog.it');
-- Appendix B p15; ID and email constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (201, 'John', 'Terry', '54 Posh Row, Chelsea', 'SE10 1NH', '020177222', 'john.terry@example.org');
-- Appendix B p15; ID and email constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (202, 'Justin', 'Bieber', '21 Grimshaw Lane, LA', 'LABC564', '016775641', 'justin.bieber@example.org');
-- Appendix B p15; ID and email constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (203, 'David', 'Hockney', '21 Boss Street, Newcastle', 'N1 1XY', '015432641', 'david.hockney@example.org');
-- Appendix B p15; ID and email constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (204, 'David', 'Blaine', '21 Boss Street, Newcastle', 'N1 1XY', '015432641', 'david.blaine@example.org');
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (1, 7, 1, 2, 'Explorer', '2010-11-22', 3910, '2020-10-22', '2020-01-02', 1500);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (2, 1, 2, 2, 'TurboSail', '2009-10-12', 3840, '2019-10-08', '2019-10-10', 1600);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (3, 2, 2, NULL, 'MasterSail', '2015-10-12', 3240, '2020-10-12', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (4, 4, 3, NULL, 'SmallSailor', '2015-11-12', 2040, '2020-10-14', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (5, 4, 3, NULL, 'SmallSailor', '2015-11-12', 2040, '2020-10-13', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (6, 6, 5, NULL, 'Grande', '2015-01-14', 5440, '2020-10-15', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (7, 6, 5, NULL, 'Grande', '2015-01-14', 5440, '2020-09-13', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (8, 7, 2, NULL, 'Turbo Mid', '2015-01-14', 5440, '2020-09-13', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (9, 10, 3, NULL, 'RowStream', '2015-01-12', 440, '2020-08-10', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (10, 11, 4, NULL, 'RowerX', '2015-01-12', 320, '2020-09-22', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (11, 2, 1, NULL, 'Explorer', '2016-01-10', 3320, '2020-03-03', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (12, 3, 1, NULL, 'Navigator', '2016-01-10', 3320, '2020-04-03', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (13, 7, 2, NULL, 'Turbo Mid', '2018-02-14', 4440, '2020-09-14', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (14, 7, 2, NULL, 'Turbo Mid', '2018-02-14', 4440, '2020-09-13', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (15, 6, 7, NULL, 'MasterBlaster', '2018-01-14', 5440, '2019-10-14', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (16, 12, 8, NULL, 'HappyRower', '2018-01-10', 340, '2020-10-02', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (17, 12, 8, NULL, 'HappyRower', '2018-01-10', 340, '2020-10-02', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (18, 9, 3, NULL, 'Streamer', '2017-01-09', 640, '2020-10-07', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (19, 9, 4, NULL, 'Great Row', '2019-01-19', 650, '2020-09-12', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (20, 5, 7, NULL, 'SuperBlaster', '2018-01-14', 7440, '2020-08-07', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (21, 11, 6, NULL, 'Lizard', '2017-01-09', 340, '2020-10-04', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (22, 6, 5, NULL, 'Grande', '2018-02-14', 5440, '2020-09-13', NULL, NULL);
-- Appendix C p18 (authoritative where Appendix A conflicts)
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (23, 2, 2, NULL, 'MasterSail', '2015-10-12', 3240, '2020-01-27', NULL, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5344, 1, 10, '2020-10-20', '2020-10-20', '2020-10-20', 1, 280, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5345, 2, 12, '2020-10-20', '2020-10-20', '2020-10-20', 1, 220, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5346, 4, 6, '2020-10-20', '2020-10-20', '2020-10-20', 1, 240, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5347, 9, 6, '2020-10-20', '2020-10-20', '2020-10-20', 1, 240, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5348, 6, 6, '2020-10-20', '2020-10-20', '2020-10-20', 1, 240, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5349, 7, 10, '2020-10-20', '2020-10-20', '2020-10-20', 1, 140, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5350, 2, 2, '2020-10-20', '2020-10-20', '2020-10-20', 1, 180, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5351, 2, 2, '2020-10-20', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5352, 5, 12, '2020-10-20', '2020-10-20', '2020-10-20', 1, 110, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5353, 5, 12, '2020-10-20', '2020-10-20', '2020-10-20', 1, 110, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5354, 9, 7, '2020-10-20', '2020-10-20', '2020-10-21', 2, 400, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5355, 9, 7, '2020-10-20', '2020-10-20', '2020-10-21', 2, 400, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5356, 1, 7, '2020-10-20', '2020-10-20', '2020-10-20', 1, 200, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5357, 6, 7, '2020-10-20', '2020-10-20', '2020-10-20', 1, 200, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5358, 7, 11, '2020-10-20', '2020-10-20', '2020-10-20', 1, 120, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5359, 10, 3, '2020-10-20', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5360, 4, 5, '2020-10-20', '2020-10-20', '2020-10-20', 1, 280, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5361, 8, 1, '2020-10-20', '2020-10-20', '2020-10-20', 1, 240, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5362, 3, 9, '2020-10-20', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5363, 3, 9, '2020-10-20', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5364, 8, 4, '2020-10-20', '2020-10-20', '2020-10-20', 1, 110, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5365, 3, 11, '2020-10-20', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5366, 10, 11, '2020-10-20', '2020-10-20', '2020-10-20', 0.5, 80, '2020-10-20');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5341, 4, 6, '2019-10-20', '2019-10-20', '2019-10-20', 1, 0, NULL);
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5342, 1, 2, '2020-04-27', '2020-04-27', '2020-04-27', 1, 180, '2020-04-27');
-- Appendix C pp19-25; ReservationDate and DueBack constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (5343, 2, 6, '2019-12-09', '2019-12-09', '2019-12-09', 1, 240, '2019-12-09');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5344, 1, 5344, 9, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 280, 280, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5345, 2, 5345, 16, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 220, 220, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5346, 4, 5346, 6, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 240, 240, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5347, 9, 5347, 7, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 240, 240, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5348, 6, 5348, 15, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 240, 240, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5349, 7, 5349, 9, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 140, 140, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5350, 2, 5350, 9, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 180, 180, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5351, 2, 5351, 11, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 180, 0, NULL);
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5352, 5, 5352, 16, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 110, 110, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5353, 5, 5353, 17, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 110, 110, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5354, 9, 5354, 14, '2020-10-20', '2020-10-20', '2020-10-21', NULL, 2, 400, 400, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5355, 9, 5355, 13, '2020-10-20', '2020-10-20', '2020-10-21', NULL, 2, 400, 400, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5356, 1, 5356, 8, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 200, 200, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5357, 6, 5357, 1, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 200, 200, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5358, 7, 5358, 10, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 120, 120, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5360, 4, 5360, 20, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 280, 280, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5361, 8, 5361, 2, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 240, 240, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5364, 8, 5364, 4, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 110, 110, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5366, 10, 5366, 21, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 0.5, 80, 80, '2020-10-20');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5341, 4, 5341, 6, '2019-10-20', '2019-10-20', '2019-10-20', NULL, 1, 240, 0, NULL);
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5342, 1, 5342, 16, '2020-04-27', '2020-04-27', '2020-04-27', NULL, 1, 180, 180, '2020-04-27');
-- Appendix C pp19-25; HireID=card number; ActualBack unknown NULL
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (5343, 2, 5343, 6, '2019-12-09', '2019-12-09', '2019-12-09', NULL, 1, 240, 240, '2019-12-09');
-- Appendix B p15; CustomerID and AgreedPrice/PaymentDate constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (4734, 201, NULL, 1, '2019-05-02', '2019-05-02', '2019-05-02', '2019-05-02', 0.5, 180, 180, '2019-05-02');
-- Appendix B p15; CustomerID and AgreedPrice/PaymentDate constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (4745, 202, NULL, 1, '2019-05-03', '2019-05-03', '2019-05-03', '2019-05-03', 0.5, 170, 170, '2019-05-03');
-- Appendix B p15; CustomerID and AgreedPrice/PaymentDate constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (4812, 203, NULL, 1, '2019-05-04', '2019-05-04', '2019-05-05', '2019-05-06', 2, 240, 240, '2019-05-06');
-- Appendix B p15; CustomerID and AgreedPrice/PaymentDate constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (4875, 204, NULL, 1, '2019-05-06', '2019-05-06', '2019-05-06', '2019-05-06', 1, 240, 240, '2019-05-06');
-- Appendix A p15; StartDate constructed from known fault/action date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (1, 1, 'Repair', 'Chipped propeller', '2015-02-15', '2015-02-15', 'Replace Propeller', '2015-02-27', 2);
-- Appendix A p15; StartDate constructed from known fault/action date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (2, 1, 'Repair', 'Bilge pumps gone', '2015-07-10', '2015-07-10', 'New bilge pumps', '2015-08-27', 2);
-- Appendix A p15; StartDate constructed from known fault/action date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (3, 1, 'Repair', NULL, NULL, '2015-08-15', 'New head pumps', '2015-08-15', 2);
-- Appendix A p15; StartDate constructed from known fault/action date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (4, 1, 'Service', NULL, NULL, '2016-03-20', 'Normal Service', '2016-03-20', 2);
-- Appendix A p15; StartDate constructed from known fault/action date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (5, 1, 'Repair', 'Cutless bearing worn through', '2016-12-02', '2016-12-02', 'Fit new bearing', '2017-01-27', 2);

-- Uncollected-card original quotations (no price column exists in Reservation):
-- ReservationID=5359; HirePrice=160; Paid=blank; BoatNo=blank.
-- ReservationID=5362; HirePrice=100; Paid=blank; BoatNo=blank.
-- ReservationID=5363; HirePrice=100; Paid=blank; BoatNo=blank.
-- ReservationID=5365; HirePrice=120; Paid=blank; BoatNo=blank.

-- New test rows, distinct from the case-study data.

-- Constructed
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (101, 'Test Dealer 1', '1 Harbour Road, Appin', 'AB1 2CD', '07000000101', 'dealer1@example.org');
-- Constructed
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (102, 'Test Dealer 2', '2 Harbour Road, Appin', 'AB1 2CD', '07000000102', 'dealer2@example.org');
-- Constructed
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (103, 'Test Dealer 3', '3 Harbour Road, Appin', 'AB1 2CD', '07000000103', 'dealer3@example.org');
-- Constructed
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (104, 'Test Dealer 4', '4 Harbour Road, Appin', 'AB1 2CD', '07000000104', 'dealer4@example.org');
-- Constructed
INSERT INTO Dealer (DealerID, Name, Address, Postcode, Telephone, Email) VALUES (105, 'Test Dealer 5', '5 Harbour Road, Appin', 'AB1 2CD', '07000000105', 'dealer5@example.org');
-- Constructed
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (101, 'Test Parts Supplier 1', '1 Marine Road, Appin', 'AB1 2CD', '07000000201', 'supplier1@example.org', 0);
-- Constructed
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (102, 'Test Parts Supplier 2', '2 Marine Road, Appin', 'AB1 2CD', '07000000202', 'supplier2@example.org', 0);
-- Constructed
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (103, 'Test Parts Supplier 3', '3 Marine Road, Appin', 'AB1 2CD', '07000000203', 'supplier3@example.org', 0);
-- Constructed
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (104, 'Test Parts Supplier 4', '4 Marine Road, Appin', 'AB1 2CD', '07000000204', 'supplier4@example.org', 0);
-- Constructed
INSERT INTO Supplier (SupplierID, Name, Address, Postcode, Telephone, Email, IsManufacturer) VALUES (105, 'Test Parts Supplier 5', '5 Marine Road, Appin', 'AB1 2CD', '07000000205', 'supplier5@example.org', 0);
-- Constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (101, 'Taylor', 'Turner', '1 Test Street, Appin', 'AB1 2CD', '07000000301', 'customer1@example.org');
-- Constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (102, 'Alex', 'Archer', '2 Test Street, Appin', 'AB1 2CD', '07000000302', 'customer2@example.org');
-- Constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (103, 'Robin', 'Lake', '3 Test Street, Appin', 'AB1 2CD', '07000000303', 'customer3@example.org');
-- Constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (104, 'Tessa', 'Stone', '4 Test Street, Appin', 'AB1 2CD', '07000000304', 'customer4@example.org');
-- Constructed
INSERT INTO Customer (CustomerID, FirstName, LastName, Address, Postcode, Telephone, Email) VALUES (105, 'Morgan', 'North', '5 Test Street, Appin', 'AB1 2CD', '07000000305', 'customer5@example.org');
-- Constructed
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (101, 7, 1, NULL, 'TestBlaster', '2015-01-01', 1100, NULL, NULL, NULL);
-- Constructed
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (102, 2, 2, NULL, 'TestSail', '2015-01-01', 1200, NULL, NULL, NULL);
-- Constructed
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (103, 4, 3, NULL, 'TestSmall', '2015-01-01', 1300, NULL, NULL, NULL);
-- Constructed
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (104, 6, 4, NULL, 'TestGrande', '2015-01-01', 1400, NULL, NULL, NULL);
-- Constructed
INSERT INTO Boat (BoatID, TypeID, SupplierID, DealerID, ModelName, PurchaseDate, PurchasePrice, LastServiceDate, SaleDate, SalePrice) VALUES (105, 9, 5, NULL, 'TestRow', '2015-01-01', 1500, NULL, NULL, NULL);
-- Constructed
INSERT INTO Enquiry (EnquiryID, CustomerID, EnquiryDate, Channel, Details, FollowUpDate, FollowUpOutcome) VALUES (101, 101, '2020-10-01', 'Telephone', 'Request availability and current hire prices', '2020-10-02', 'Reservation requested');
-- Constructed
INSERT INTO Enquiry (EnquiryID, CustomerID, EnquiryDate, Channel, Details, FollowUpDate, FollowUpOutcome) VALUES (102, 102, '2020-10-01', 'In person', 'Request availability and current hire prices', '2020-10-02', 'Reservation requested');
-- Constructed
INSERT INTO Enquiry (EnquiryID, CustomerID, EnquiryDate, Channel, Details, FollowUpDate, FollowUpOutcome) VALUES (103, 103, '2020-10-01', 'Writing', 'Request availability and current hire prices', '2020-10-02', 'Reservation requested');
-- Constructed
INSERT INTO Enquiry (EnquiryID, CustomerID, EnquiryDate, Channel, Details, FollowUpDate, FollowUpOutcome) VALUES (104, 104, '2020-10-01', 'Email', 'Request availability and current hire prices', '2020-10-02', 'Reservation requested');
-- Constructed
INSERT INTO Enquiry (EnquiryID, CustomerID, EnquiryDate, Channel, Details, FollowUpDate, FollowUpOutcome) VALUES (105, 105, '2020-10-01', 'Telephone', 'Request availability and current hire prices', '2020-10-02', 'Reservation requested');
-- Constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (6001, 101, 7, '2020-10-01', '2020-10-22', '2020-10-22', 1, 0, NULL);
-- Constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (6002, 102, 2, '2020-10-01', '2020-10-20', '2020-10-20', 1, 180, '2020-10-01');
-- Constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (6003, 103, 4, '2020-10-01', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (6004, 104, 6, '2020-10-01', '2020-10-20', '2020-10-20', 1, 0, NULL);
-- Constructed
INSERT INTO Reservation (ReservationID, CustomerID, TypeID, ReservationDate, RentStart, DueBack, HirePeriod, PaidAmount, PaidDate) VALUES (6005, 105, 9, '2020-10-01', '2020-10-20', '2020-10-20', 1, 160, '2020-10-01');
-- Constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6001, 101, 6001, 101, '2020-10-22', '2020-10-22', '2020-10-22', '2020-10-22', 1, 200, 0, NULL);
-- Constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6002, 102, 6002, 102, '2020-10-20', '2020-10-20', '2020-10-20', '2020-10-20', 1, 180, 180, '2020-10-20');
-- Constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6003, 103, 6003, 103, '2020-10-20', '2020-10-20', '2020-10-20', '2020-10-20', 1, 140, 140, '2020-10-20');
-- Constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6004, 104, 6004, 104, '2020-10-20', '2020-10-20', '2020-10-20', '2020-10-20', 1, 240, 240, '2020-10-20');
-- Constructed
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6005, 105, 6005, 105, '2020-10-20', '2020-10-20', '2020-10-20', NULL, 1, 160, 160, '2020-10-20');
-- Constructed historical debt and overdue return
INSERT INTO Hire (HireID, CustomerID, ReservationID, BoatID, CreatedDate, RentStart, DueBack, ActualBack, HirePeriod, AgreedPrice, AmountPaid, PaymentDate) VALUES (6100, 101, NULL, 5, '2019-01-01', '2019-01-01', '2019-01-01', NULL, 1, 140, 0, NULL);
-- Constructed
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (101, 101, 'Repair', 'Test pump leak', '2019-07-08', '2019-07-08', 'Replace pump', '2019-07-08', 2);
-- Constructed
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (102, 102, 'Service', NULL, NULL, '2020-01-05', 'Normal Service', '2020-01-06', 2);
-- Constructed
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (103, 103, 'Repair', 'Test pump leak', NULL, '2020-01-05', 'Replace pump', '2020-01-06', 2);
-- Constructed
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (104, 104, 'Service', NULL, NULL, '2020-01-05', 'Normal Service', '2020-01-06', 2);
-- Constructed
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (105, 105, 'Repair', 'Test pump leak', NULL, '2020-01-05', 'Replace pump', '2020-01-06', 2);
-- Constructed active service on query date
INSERT INTO Maintenance (MaintenanceID, BoatID, JobType, FaultDetails, FaultDate, StartDate, ActionTaken, ActionDate, Priority) VALUES (110, 101, 'Service', NULL, NULL, '2020-10-19', NULL, '2020-10-21', 1);
-- Constructed
INSERT INTO Part (PartID, SupplierID, PartName, OpeningQuantity) VALUES (101, 1, 'Oil filter', 10);
-- Constructed
INSERT INTO Part (PartID, SupplierID, PartName, OpeningQuantity) VALUES (102, 2, 'Bilge pump', 10);
-- Constructed
INSERT INTO Part (PartID, SupplierID, PartName, OpeningQuantity) VALUES (103, 3, 'Propeller', 10);
-- Constructed
INSERT INTO Part (PartID, SupplierID, PartName, OpeningQuantity) VALUES (104, 4, 'Bearing', 10);
-- Constructed
INSERT INTO Part (PartID, SupplierID, PartName, OpeningQuantity) VALUES (105, 5, 'Fuel filter', 10);
-- Constructed
INSERT INTO PartAlternateSupplier (PartID, SupplierID) VALUES (101, 101);
-- Constructed
INSERT INTO PartAlternateSupplier (PartID, SupplierID) VALUES (102, 102);
-- Constructed
INSERT INTO PartAlternateSupplier (PartID, SupplierID) VALUES (103, 103);
-- Constructed
INSERT INTO PartAlternateSupplier (PartID, SupplierID) VALUES (104, 104);
-- Constructed
INSERT INTO PartAlternateSupplier (PartID, SupplierID) VALUES (105, 105);
-- Constructed
INSERT INTO PurchaseOrder (OrderNumber, SupplierID, OrderDate) VALUES (7001, 101, '2020-01-01');
-- Constructed
INSERT INTO PurchaseOrder (OrderNumber, SupplierID, OrderDate) VALUES (7002, 102, '2020-01-01');
-- Constructed
INSERT INTO PurchaseOrder (OrderNumber, SupplierID, OrderDate) VALUES (7003, 103, '2020-01-01');
-- Constructed
INSERT INTO PurchaseOrder (OrderNumber, SupplierID, OrderDate) VALUES (7004, 104, '2020-01-01');
-- Constructed
INSERT INTO PurchaseOrder (OrderNumber, SupplierID, OrderDate) VALUES (7005, 105, '2020-01-01');
-- Constructed
INSERT INTO PurchaseOrderLine (OrderNumber, LineNumber, PartID, QuantityOrdered, UnitPrice) VALUES (7001, 1, 101, 10, 10);
-- Constructed
INSERT INTO PurchaseOrderLine (OrderNumber, LineNumber, PartID, QuantityOrdered, UnitPrice) VALUES (7002, 1, 102, 10, 20);
-- Constructed
INSERT INTO PurchaseOrderLine (OrderNumber, LineNumber, PartID, QuantityOrdered, UnitPrice) VALUES (7003, 1, 103, 10, 30);
-- Constructed
INSERT INTO PurchaseOrderLine (OrderNumber, LineNumber, PartID, QuantityOrdered, UnitPrice) VALUES (7004, 1, 104, 10, 40);
-- Constructed
INSERT INTO PurchaseOrderLine (OrderNumber, LineNumber, PartID, QuantityOrdered, UnitPrice) VALUES (7005, 1, 105, 10, 50);
-- Constructed
INSERT INTO Delivery (DeliveryID, SupplierID, SupplierDeliveryNoteNo) VALUES (8001, 101, 'TEST-DN-1');
-- Constructed
INSERT INTO Delivery (DeliveryID, SupplierID, SupplierDeliveryNoteNo) VALUES (8002, 102, 'TEST-DN-2');
-- Constructed
INSERT INTO Delivery (DeliveryID, SupplierID, SupplierDeliveryNoteNo) VALUES (8003, 103, 'TEST-DN-3');
-- Constructed
INSERT INTO Delivery (DeliveryID, SupplierID, SupplierDeliveryNoteNo) VALUES (8004, 104, 'TEST-DN-4');
-- Constructed
INSERT INTO Delivery (DeliveryID, SupplierID, SupplierDeliveryNoteNo) VALUES (8005, 105, 'TEST-DN-5');
-- Constructed
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9001, 7001, 1, '2020-01-04', 4, 8001);
-- Constructed
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9002, 7002, 1, '2020-01-04', 10, 8002);
-- Constructed
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9003, 7003, 1, '2020-01-04', 10, 8003);
-- Constructed
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9004, 7004, 1, '2020-01-04', 10, 8004);
-- Constructed
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9005, 7005, 1, '2020-01-04', 10, 8005);
-- Constructed partial receipt 2/2
INSERT INTO PartReceipt (ReceiptID, OrderNumber, LineNumber, ReceivedDate, QuantityReceived, DeliveryID) VALUES (9010, 7001, 1, '2020-01-05', 3, 8001);
-- Constructed
INSERT INTO MaintenancePart (MaintenanceID, PartID, QuantityUsed) VALUES (101, 101, 1);
-- Constructed
INSERT INTO MaintenancePart (MaintenanceID, PartID, QuantityUsed) VALUES (102, 102, 1);
-- Constructed
INSERT INTO MaintenancePart (MaintenanceID, PartID, QuantityUsed) VALUES (103, 103, 1);
-- Constructed
INSERT INTO MaintenancePart (MaintenanceID, PartID, QuantityUsed) VALUES (104, 104, 1);
-- Constructed
INSERT INTO MaintenancePart (MaintenanceID, PartID, QuantityUsed) VALUES (105, 105, 1);

SELECT * FROM Dealer ORDER BY DealerID;

SELECT * FROM Supplier ORDER BY SupplierID;

SELECT * FROM BoatType ORDER BY TypeID;

SELECT * FROM Customer ORDER BY CustomerID;

SELECT * FROM Boat ORDER BY BoatID;

SELECT * FROM Enquiry ORDER BY EnquiryID;

SELECT * FROM Reservation ORDER BY ReservationID;

SELECT * FROM Hire ORDER BY HireID;

SELECT * FROM Maintenance ORDER BY MaintenanceID;

SELECT * FROM Part ORDER BY PartID;

SELECT * FROM PartAlternateSupplier ORDER BY PartID;

SELECT * FROM PurchaseOrder ORDER BY OrderNumber;

SELECT * FROM PurchaseOrderLine ORDER BY OrderNumber,LineNumber;

SELECT * FROM Delivery ORDER BY DeliveryID;

SELECT * FROM PartReceipt ORDER BY ReceiptID;

SELECT * FROM MaintenancePart ORDER BY MaintenanceID,PartID;

-- Q1a
-- name: Tao Haocong
-- studentID: 21909438
SELECT r.ReservationID, r.CustomerID, r.RentStart AS "Rental Date", t.Classification, t.Size
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE r.RentStart BETWEEN '2020-10-20' AND '2020-10-21'
ORDER BY r.CustomerID, r.ReservationID;

-- Q1b
-- name: Ding Yanwen
-- studentID: 21909424
SELECT BoatID, FaultDate, ActionDate, FaultDetails AS "Fault Description", ActionTaken
FROM Maintenance WHERE ActionDate BETWEEN '2016-04-28' AND '2020-10-20'
ORDER BY ActionDate DESC, MaintenanceID;

-- Q1c
-- name: Du Yifan
-- studentID: 21909467
SELECT r.ReservationID, r.CustomerID, r.RentStart AS "Rental Date", t.Classification, t.Size
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE r.RentStart BETWEEN '2020-10-19' AND '2020-10-25' AND r.PaidAmount=0
ORDER BY r.CustomerID, r.RentStart, r.ReservationID;

-- Q1d
-- name: Du Yifan
-- studentID: 21909467
SELECT r.ReservationID,r.CustomerID,r.RentStart AS "Rental Date",t.Classification,t.Size
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE r.RentStart BETWEEN '2020-10-19' AND '2020-10-25'
AND NOT EXISTS(SELECT 1 FROM Hire h WHERE h.ReservationID=r.ReservationID)
ORDER BY r.CustomerID,r.ReservationID;

-- Q1e
-- name: Du Yifan
-- studentID: 21909467
SELECT r.ReservationID,r.CustomerID,h.RentStart AS "Rental Date",t.Classification,t.Size
FROM Hire h JOIN Reservation r ON r.ReservationID=h.ReservationID JOIN BoatType t ON t.TypeID=r.TypeID
WHERE h.RentStart<'2020-01-01' AND h.AmountPaid=0 ORDER BY r.ReservationID;

-- Q1f
-- name: Gong Han
-- studentID: 21909478
SELECT MaintenanceID,JobType,FaultDetails,FaultDate AS "Fault Date",StartDate,ActionTaken,ActionDate,Priority
FROM Maintenance WHERE BoatID=1 ORDER BY ActionDate DESC,MaintenanceID DESC;

-- Q1g
-- name: Chang Boyuan
-- studentID: 21909456
SELECT b.BoatID,b.LastServiceDate AS "Last Service Date",t.Classification,t.Size,b.SupplierID
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE b.SaleDate IS NULL AND (b.LastServiceDate<'2020-10-01' OR b.LastServiceDate IS NULL)
ORDER BY b.LastServiceDate,b.BoatID;

-- Q1h
-- name: Ma Zilin
-- studentID: 21909473
SELECT b.BoatID,t.Classification,t.Size,b.SupplierID,b.PurchasePrice,b.PurchaseDate AS "Boat Purchase Date"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE b.SaleDate IS NULL AND b.PurchaseDate<'2015-11-12' ORDER BY b.PurchaseDate,b.BoatID;

-- Q2a
-- name: Ma Zilin
-- studentID: 21909473
SELECT CAST(MaintenanceID AS TEXT)||' '||ActionTaken AS "Maintenance action",ActionDate
FROM Maintenance WHERE JobType='Service' AND lower(ActionTaken) LIKE '%service%'
AND ActionDate>='2020-01-01' AND ActionDate<'2021-01-01' ORDER BY MaintenanceID;

-- Q2b
-- name: Tao Haocong
-- studentID: 21909438
SELECT CAST(BoatID AS TEXT)||' '||ModelName AS "Boat and model",PurchasePrice
FROM Boat WHERE lower(ModelName) LIKE '%blaster%' OR lower(ModelName) LIKE '%turbo%' ORDER BY BoatID;

-- Q2c
-- name: Ding Yanwen
-- studentID: 21909424
SELECT CAST(r.ReservationID AS TEXT)||' '||t.Classification||' '||t.Size AS "Reservation class size",r.RentStart
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE t.Classification='Sailboat' AND r.RentStart>='2020-10-01' AND r.RentStart<'2020-11-01'
ORDER BY r.ReservationID;

-- Q2d
-- name: Gong Han
-- studentID: 21909478
SELECT BoatID,CAST(MaintenanceID AS TEXT)||' '||ActionTaken AS "Maintenance action",ActionDate
FROM Maintenance WHERE lower(ActionTaken) LIKE '%propeller%'
AND ActionDate>='2015-01-01' AND ActionDate<'2015-03-01' ORDER BY ActionDate;

-- Q2e
-- name: Chang Boyuan
-- studentID: 21909456
SELECT CustomerID,FirstName||' '||LastName AS "Customer name"
FROM Customer WHERE upper(LastName) LIKE 'T%' OR upper(LastName) LIKE 'A%' ORDER BY CustomerID;

-- Q2f
-- name: Du Yifan
-- studentID: 21909467
SELECT COUNT(DISTINCT BoatID) AS "Boats being repaired"
FROM Maintenance WHERE JobType='Repair' AND StartDate<='2019-07-08'
AND (ActionDate IS NULL OR ActionDate>='2019-07-08');

-- Q3a
-- name: Tao Haocong
-- studentID: 21909438
SELECT COUNT(*) AS "Unpaid rentals before 22 October 2020"
FROM Hire WHERE RentStart<'2020-10-22' AND AmountPaid=0;

-- Q3a
-- name: Gong Han
-- studentID: 21909478
SELECT COUNT(CASE WHEN AmountPaid = 0 THEN 1 END) AS "Unpaid rentals before 22 October 2020"
FROM Hire
WHERE RentStart < '2020-10-22';

-- Q3b
-- name: Ding Yanwen
-- studentID: 21909424
SELECT ROUND(AVG(AmountPaid),2) AS "Average rental amount paid"
FROM Hire WHERE RentStart>='2020-01-01' AND RentStart<'2021-01-01';

-- Q3c
-- name: Du Yifan
-- studentID: 21909467
SELECT ROUND(COUNT(*)*7.0/31,2) AS "Reservations per week in October"
FROM Reservation WHERE RentStart>='2020-10-01' AND RentStart<'2020-11-01';

-- Q3d
-- name: Chang Boyuan
-- studentID: 21909456
SELECT COUNT(*) AS "Motorboat reservations in 2019"
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE t.Classification='Motorboat' AND r.RentStart>='2019-01-01' AND r.RentStart<'2020-01-01';

-- Q3e
-- name: Ma Zilin
-- studentID: 21909473
SELECT COUNT(*) AS "Pump jobs January to October 2015"
FROM Maintenance WHERE lower(ActionTaken) LIKE '%pump%'
AND ActionDate>='2015-01-01' AND ActionDate<'2015-11-01';

-- Q4a
-- name: Du Yifan
-- studentID: 21909467
SELECT t.Classification,t.Size,COUNT(*) AS "Number of completed Boat Hires"
FROM Hire h JOIN Boat b ON b.BoatID=h.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE h.RentStart>='2020-10-01' AND h.RentStart<'2020-11-01' AND h.ActualBack IS NOT NULL
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;

-- Q4b
-- name: Tao Haocong
-- studentID: 21909438
SELECT t.Classification,t.Size,COUNT(r.ReservationID) AS "Reservations in 2020"
FROM BoatType t LEFT JOIN Reservation r ON r.TypeID=t.TypeID AND r.RentStart>='2020-01-01' AND r.RentStart<'2021-01-01'
GROUP BY t.TypeID,t.Classification,t.Size ORDER BY COUNT(r.ReservationID) DESC,t.Classification,t.Size;

-- Q4c
-- name: Gong Han
-- studentID: 21909478
SELECT HirePeriod AS "Hire Period Length",COUNT(*) AS "Reservations"
FROM Reservation WHERE RentStart>='2018-01-01'
GROUP BY HirePeriod ORDER BY COUNT(*) DESC,HirePeriod;

-- Q4d
-- name: Chang Boyuan
-- studentID: 21909456
SELECT AgreedPrice,COUNT(*) AS "Completed rentals"
FROM Hire WHERE ActualBack IS NOT NULL GROUP BY AgreedPrice ORDER BY COUNT(*) DESC,AgreedPrice;

-- Q4d
-- name: Ma Zilin
-- studentID: 21909473
WITH Completed AS (
    SELECT AgreedPrice FROM Hire WHERE ActualBack IS NOT NULL
)
SELECT AgreedPrice, COUNT(*) AS "Completed rentals"
FROM Completed
GROUP BY AgreedPrice
ORDER BY "Completed rentals" DESC, AgreedPrice;

-- Q4e
-- name: Ding Yanwen
-- studentID: 21909424
SELECT t.Classification,t.Size,COUNT(*) AS "Stock"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID WHERE b.SaleDate IS NULL
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;

-- Q5a
-- name: Du Yifan
-- studentID: 21909467
SELECT h.ReservationID,h.RentStart AS "Rental Date",t.Classification,t.Size,h.AgreedPrice,
c.CustomerID,c.FirstName,c.LastName FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID
JOIN Boat b ON b.BoatID=h.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE h.AmountPaid=0 AND h.ReservationID IS NOT NULL ORDER BY h.HireID;

-- Q5b
-- name: Chang Boyuan
-- studentID: 21909456
SELECT b.BoatID,t.Classification,t.Size,b.ModelName FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Hire h WHERE h.BoatID=b.BoatID) ORDER BY b.BoatID;

-- Q5c
-- name: Ma Zilin
-- studentID: 21909473
SELECT b.BoatID,t.Classification,t.Size,b.ModelName,s.Name AS "Manufacturer"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID JOIN Supplier s ON s.SupplierID=b.SupplierID ORDER BY b.BoatID;

-- Q5d
-- name: Tao Haocong
-- studentID: 21909438
SELECT b.BoatID,t.Classification,t.Size,b.ModelName FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID) ORDER BY b.BoatID;

-- Q5e
-- name: Gong Han
-- studentID: 21909478
SELECT t.Classification,t.Size,r.HirePeriod,r.CustomerID,c.FirstName||' '||c.LastName AS "Customer name"
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID JOIN Customer c ON c.CustomerID=r.CustomerID
WHERE r.RentStart='2020-10-20' ORDER BY t.Classification,t.Size,r.ReservationID;

-- Q5f
-- name: Ding Yanwen
-- studentID: 21909424
SELECT h.BoatID,c.CustomerID,c.FirstName||' '||c.LastName AS "Customer name",c.Email,
h.RentStart AS "Rental Date",t.Classification,t.Size
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID JOIN Boat b ON b.BoatID=h.BoatID
JOIN BoatType t ON t.TypeID=b.TypeID WHERE h.ActualBack IS NULL ORDER BY h.HireID;

-- Q6a
-- name: Ma Zilin
-- studentID: 21909473
SELECT h.BoatID,c.CustomerID,c.FirstName||' '||c.LastName AS "Customer name",c.Email,
h.RentStart AS "Rental Date",t.Classification,t.Size,b.ModelName
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID JOIN Boat b ON b.BoatID=h.BoatID
JOIN BoatType t ON t.TypeID=b.TypeID WHERE h.ActualBack IS NULL ORDER BY h.HireID;

-- Q6b
-- name: Chang Boyuan
-- studentID: 21909456
SELECT h.ReservationID,c.FirstName,c.LastName,c.Email,h.RentStart AS "Rental Date",
b.ModelName,t.Classification,t.Size,h.HirePeriod
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID JOIN Boat b ON b.BoatID=h.BoatID
JOIN BoatType t ON t.TypeID=b.TypeID WHERE h.HirePeriod>1 ORDER BY h.HireID;

-- Q6b
-- name: Gong Han
-- studentID: 21909478
WITH LongHires AS (
    SELECT HireID, ReservationID, CustomerID, BoatID, RentStart, HirePeriod
    FROM Hire WHERE HirePeriod > 1
)
SELECT h.ReservationID, c.FirstName, c.LastName, c.Email,
       h.RentStart AS "Rental Date", b.ModelName, t.Classification, t.Size, h.HirePeriod
FROM LongHires AS h
JOIN Boat AS b ON b.BoatID = h.BoatID
JOIN BoatType AS t ON t.TypeID = b.TypeID
JOIN Customer AS c ON c.CustomerID = h.CustomerID
ORDER BY h.HireID;

-- Q6c
-- name: Du Yifan
-- studentID: 21909467
SELECT t.Classification,t.Size,COUNT(*) AS "Repair jobs"
FROM Maintenance m JOIN Boat b ON b.BoatID=m.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE m.JobType='Repair' AND m.ActionDate>='2015-01-01' AND m.ActionDate<'2021-01-01'
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;

-- Q6d
-- name: Ding Yanwen
-- studentID: 21909424
SELECT t.Size,COUNT(*) AS "Maintenance jobs"
FROM Maintenance m JOIN Boat b ON b.BoatID=m.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE t.Classification='Sailboat' AND COALESCE(m.StartDate,m.FaultDate,m.ActionDate)>='2015-01-01'
GROUP BY t.Size ORDER BY COUNT(*) DESC,t.Size;

-- Q6e
-- name: Tao Haocong
-- studentID: 21909438
SELECT r.ReservationID,c.FirstName,c.LastName,c.Telephone,b.ModelName
FROM Reservation r JOIN Customer c ON c.CustomerID=r.CustomerID JOIN Hire h ON h.ReservationID=r.ReservationID
JOIN Boat b ON b.BoatID=h.BoatID
WHERE upper(c.FirstName) LIKE 'T%' AND lower(b.ModelName) LIKE '%blaster%' ORDER BY r.ReservationID;

-- Q7a
-- name: Chang Boyuan
-- studentID: 21909456
SELECT ROUND(100.0*SUM(CASE WHEN h.AmountPaid=0 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS "Unpaid reservation percentage"
FROM Reservation r JOIN Hire h ON h.ReservationID=r.ReservationID;

-- Q7b
-- name: Gong Han
-- studentID: 21909478
SELECT ROUND(100.0*SUM(CASE WHEN NOT EXISTS(SELECT 1 FROM Hire h WHERE h.ReservationID=r.ReservationID)
THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS "Uncollected reservation percentage" FROM Reservation r;

-- Q7c
-- name: Tao Haocong
-- studentID: 21909438
SELECT h.ReservationID,h.CustomerID,h.RentStart AS "Rental Date",h.DueBack
FROM Hire h WHERE h.RentStart BETWEEN '2020-10-20' AND '2020-10-25'
AND EXISTS(SELECT 1 FROM Hire old WHERE old.CustomerID=h.CustomerID AND old.RentStart<'2020-01-01' AND old.AmountPaid=0)
ORDER BY h.CustomerID,h.RentStart,h.HireID;

-- Q7d
-- name: Ding Yanwen
-- studentID: 21909424
SELECT b.BoatID,t.Classification,t.Size,b.ModelName
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.JobType='Service'AND lower(m.ActionTaken) LIKE '%service%'
AND lower(m.ActionTaken) LIKE '%service%' AND m.ActionDate>='2018-01-01') ORDER BY b.BoatID;

-- Q7e
-- name: Ma Zilin
-- studentID: 21909473
SELECT h.ReservationID,c.CustomerID,c.FirstName,c.LastName,c.Telephone,h.RentStart AS "Rental Date",h.DueBack
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID
WHERE h.RentStart BETWEEN '2020-10-20' AND '2020-10-25'
AND EXISTS(SELECT 1 FROM Hire old WHERE old.CustomerID=h.CustomerID AND old.DueBack<'2020-10-20'
AND (old.ActualBack IS NULL OR old.ActualBack>'2020-10-20')) ORDER BY h.CustomerID,h.HireID;

-- Q7f
-- name: Du Yifan
-- studentID: 21909467
WITH target AS (SELECT TypeID FROM BoatType WHERE Classification='Motorboat' AND Size='Standard'),
stock AS (SELECT COUNT(*) n FROM Boat b JOIN target t ON t.TypeID=b.TypeID
 WHERE b.PurchaseDate<='2020-10-20' AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')),
booked AS (SELECT COUNT(*) n FROM Reservation r JOIN target t ON t.TypeID=r.TypeID
 WHERE r.RentStart<='2020-10-20' AND r.DueBack>='2020-10-20'),
maint_count AS (SELECT COUNT(DISTINCT b.BoatID) n FROM Boat b JOIN target t ON t.TypeID=b.TypeID
 WHERE b.PurchaseDate<='2020-10-20' AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')
 AND EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.StartDate<='2020-10-20'
 AND (m.ActionDate IS NULL OR m.ActionDate>='2020-10-20')))
SELECT stock.n AS "Stock",booked.n AS "Booked",maint_count.n AS "Under Maintenance" FROM stock,booked,maint_count;

-- Q7g
-- name: Du Yifan
-- studentID: 21909467
WITH eligible AS (
 SELECT b.BoatID FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
 WHERE t.Classification='Sailboat' AND t.Size='Large' AND b.PurchaseDate<='2020-10-20'
 AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')
 AND NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.StartDate<='2020-10-20'
 AND (m.ActionDate IS NULL OR m.ActionDate>='2020-10-20'))),
demand AS (SELECT COUNT(*) n FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
 WHERE t.Classification='Sailboat' AND t.Size='Large' AND r.RentStart<='2020-10-20' AND r.DueBack>='2020-10-20'),
walkins AS (SELECT COUNT(DISTINCT h.BoatID) n FROM Hire h JOIN eligible e ON e.BoatID=h.BoatID
 WHERE h.ReservationID IS NULL AND h.RentStart<='2020-10-20'
 AND (h.ActualBack IS NULL OR h.ActualBack>='2020-10-20'))
SELECT MAX(0,(SELECT COUNT(*) FROM eligible)-demand.n-walkins.n) AS "Available large sailboats" FROM demand,walkins;
