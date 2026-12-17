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
