show databases;
create database hello;
use hello;
create table product_sales(
productid int(10),
productname varchar(100),
saledate date,
quantitysold int(10));
select * from product_sales;
desc product_sales; 
insert into product_sales values(1234,"laptop","23-03-24",10);
insert into product_sales values(1235,"PC","23-06-24",100);
insert into product_sales values(1236,"AC","25-03-24",103);
insert into product_sales values(1237,"TV","27-03-24",130);
insert into product_sales values(1238,"Phone","23-04-24",10000);
select * from product_sales;
delete from product_sales where productid=1234;
insert into product_sales values(1234,"laptop","23-03-24",10);
select * from product_sales;
alter table product_sales add revenue int(100); 
desc product_sales;
update product_sales set revenue=2000000 where productid=1234;
update product_sales set revenue=70000 where productid=1235;
update product_sales set revenue=20004540 where productid=1236;
update product_sales set revenue=2100001 where productid=1237;
update product_sales set revenue=22291100 where productid=1238;
select * from product_sales;
select sum(revenue) from product_sales;
select sum(revenue) ,productname from product_sales group by productname;
select max(revenue) from product_sales ;
select revenue,productname from product_sales  where revenue=(select max(revenue) from product_sales);
select revenue,productname from product_sales  where revenue=(select min(revenue) from product_sales);



