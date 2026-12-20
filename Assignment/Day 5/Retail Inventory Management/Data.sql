INSERT INTO Products VALUES
('SKU101', 'Laptop', 'Electronics'),
('SKU102', 'Mouse', 'Electronics'),
('SKU103', 'Keyboard', 'Electronics'),
('SKU104', 'Office Chair', 'Furniture'),
('SKU105', 'Office Table', 'Furniture'),
('SKU106', 'Notebook', 'Stationery'),
('SKU107', 'Pen', 'Stationery'),
('SKU108', 'Printer', 'Electronics'),
('SKU109', 'Monitor', 'Electronics'),
('SKU110', 'Water Bottle', 'Accessories');

INSERT INTO Supplier VALUES
('S01', 'TechWorld', '9876543210'),
('S02', 'DigitalHub', '9876500001'),
('S03', 'ComfortZone', '9876501234'),
('S04', 'WoodCraft', '9876501111'),
('S05', 'PaperPlus', '9876512340'),
('S06', 'PrintTech', '9876523450'),
('S07', 'DailyNeeds', '9876534560'),
('S08', 'SmartSupply', '9876543211'),
('S09', 'GlobalTraders', '9876543212'),
('S10', 'PrimeProducts', '9876543213');

INSERT INTO Warehouse VALUES
('W01', 'Chennai'),
('W02', 'Bangalore'),
('W03', 'Hyderabad'),
('W04', 'Salem'),
('W05', 'Coimbatore'),
('W06', 'Madurai'),
('W07', 'Trichy'),
('W08', 'Erode'),
('W09', 'Vellore'),
('W10', 'Tiruppur');

INSERT INTO Inventory
(SKU, Supplier_ID, Warehouse_ID, Quantity, Reorder_Level)
VALUES
('SKU101', 'S01', 'W01', 50, 10),
('SKU101', 'S02', 'W02', 30, 10),
('SKU102', 'S01', 'W01', 120, 20),
('SKU103', 'S01', 'W02', 80, 15),
('SKU103', 'S02', 'W03', 40, 15),
('SKU104', 'S03', 'W01', 30, 5),
('SKU105', 'S03', 'W02', 25, 5),
('SKU105', 'S04', 'W01', 15, 5),
('SKU106', 'S05', 'W04', 200, 50),
('SKU107', 'S05', 'W05', 500, 100),
('SKU108', 'S06', 'W01', 15, 5),
('SKU109', 'S01', 'W03', 40, 10),
('SKU110', 'S07', 'W02', 100, 20);