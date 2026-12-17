-- Case-study values and explicitly documented required mappings.
-- write by DuYifan 21909467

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
