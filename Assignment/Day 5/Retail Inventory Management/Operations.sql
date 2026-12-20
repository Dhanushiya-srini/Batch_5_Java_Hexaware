use retail_inventory_management;

select * from inventory;
delete from inventory where sku = 'SKU107';
select * from inventory;

select * from products;
update products set product_name = 'Moblie' where sku = 'SKU101';
select * from products;

select * from supplier;
update supplier set supplier_phone = '9876510234' where supplier_id = 'S01';
select * from supplier;