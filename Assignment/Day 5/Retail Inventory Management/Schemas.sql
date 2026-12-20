create database Retail_Inventory_Management;
use  Retail_Inventory_Management;

create table Products(
sku varchar(50) primary key ,
product_name varchar(100) not null unique,
category varchar(100) not null);

create table Supplier(
supplier_id varchar(50) primary key,
supplier_name varchar(100) not null unique,
supplier_phone varchar(15) not null unique);

create table Warehouse (
    Warehouse_ID varchar(50) primary key,
    Warehouse_Name  varchar(100) not null unique);
    
create table Inventory(
sku varchar(50),
supplier_id varchar(50),
Warehouse_ID varchar(50),
Quantity int not null default 0,
Reorder_level int not null default 10,

primary key(sku,supplier_id,Warehouse_ID),

constraint chk_quantity check (Quantity >= 0),

    constraint fk_inventory_product
    foreign key (sku)
    references Products(sku)
    on delete restrict
    on update cascade,

    constraint fk_inventory_supplier
    foreign key (Supplier_ID)
	references Supplier(Supplier_ID)
    on delete restrict
    on update cascade,

    constraint fk_inventory_warehouse
	foreign key (Warehouse_ID)
	references Warehouse(Warehouse_ID)
	on delete restrict
    on update cascade);
