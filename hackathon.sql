-- khoi tao
create database film_system;
use film_system;

-- tao bang
create table movies (
movie_id varchar(5) primary key,
title varchar(100) not null unique,
duration int not null,
category varchar(50)
);

create table showtimes (
show_id varchar(5) primary key,
movie_id varchar(5) not null,
room_name varchar(50) not null,
start_time datetime not null,
ticket_price decimal(10,2) not null,
foreign key (movie_id) references movies(movie_id)
);

create table customers(
customer_id varchar(5) primary key,
full_name varchar(100) not null,
email varchar(100) not null unique,
phone varchar(15) not null unique
);

create table tickets(
ticket_id int auto_increment primary key,
show_id varchar(5) not null,
customer_id varchar(5) not null,
seat_number varchar(10) not null,
unique(show_id, seat_number),
status varchar(20) not null,
foreign key (show_id) references showtimes(show_id),
foreign key (customer_id) references customers(customer_id)
);

-- insert
insert into movies
values 
('M01', 'Avatar 2', '190', 'Hành động'),
('M02', 'Joker', '120', 'Tâm lý '),
('M03', 'Toy Story 4', '100', 'Hoạt hình'),
('M04', 'Interstellar', '169', 'Khoa học');

insert into showtimes
values
('S01', 'M01', 'Cinema 01', '2025-10-01 19:00:00', 120000.00),
('S02', 'M02', 'Cinema 02', '2025-10-01 20:00:00', 90000.00),
('S03', 'M03', 'Cinema 01', '2025-10-02 09:00:00', 800000.00),
('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', 150000.00);

insert into customers
values
('C01', 'Nguyễn Văn An', 'an.nv@gamil,com', '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gamil,com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gamil,com', '09333333333');

insert into tickets
values
(1, 'S01', 'C01', 'A01', 'Booked'),
(2, 'S02', 'C02', 'B05', 'Booked'),
(3, 'S01', 'C03', 'A02', 'Cancelled'),
(4, 'S04', 'C01', 'C10', 'Booked'),
(5, 'S03', 'C02', 'D01', 'Booked');

-- update
-- suat chieu S01 tang ticket_price len 10%
update showtimes
set ticket_price = ticket_price * 0.1
where show_id = 'S01';

-- sdt cua nguyen van an thanh 0988888888
update customers
set phone = '0988888888'
where full_name = 'Nguyễn Văn An';

-- xoa ve co status = cancelled
delete from tickets
where status = 'Cancelled';

-- truy van co ban
-- 6. danh sach phim co tgian > 120p
select * from movies
where duration > 120;

-- 7. lay fullname, email nhung khach co chua Mai trong ten
select full_name, email 
from customers
where full_name like '%Mai%';

-- 8. hthi xuat chieu gom show_id, room_name, start_time theo start_time giam dan
select show_id, room_name, start_time
from showtimes
order by start_time desc;

-- 9. lay ra 3 xuat chieu co gia ve cao nhat
select * from showtimes
order by ticket_price desc
limit 3;

-- 10. hthi title, duration tu movies, bo qua 1 phim dau va lay 2 phim tiep theo
select title, duration
from movies
limit 2 offset 1;


-- truy van nang cao
-- 11. hthi dsach gom ticket_id, full_name khach hang, title phim va seat_number, chi lay tt booked
select t.ticket_id, c.full_name, m.title, t.seat_number
from customers c 
join tickets t on t.customer_id = c.customer_id
join showtimes s on s.show_id = t.show_id
join movies m on m.movie_id = s.movie_id
where t.status = 'Booked';

-- 12. liet ke all phim va start_time tuong ung cua no, hthi ca suat phim chx co xuat chieu
select m.*, s.start_time
from movies m
left join showtimes s on m.movie_id = s.movie_id;

-- 13. tinh tong ve da ban theo tung status, kq gom status va total_ticket
select status, count(status) total_tickets
from tickets
group by status;

-- 14. thong ke sluong ve moi khach hang da dat, chi hthi full_name nhung ng dat >= 2 ve
select c.full_name, count(t.customer_id)
from customers c
join tickets t on c.customer_id = t.customer_id
group by t.customer_id
having count(t.customer_id) >= 2;

-- 15. lay ttin show_id, room_name, ticket_price co gia ve thap hon gia tb cua all xuat chieu
select show_id, room_name, ticket_price 
from showtimes
where ticket_price < (select avg(ticket_price) avg_price
from showtimes);

-- 16. hthi full_name va phone cua nhung khach hang tung mua ve phim avatar 2
select full_name, phone
from customers
where customer_id in (select customer_id
from tickets
where ticket_id in (select ticket_id
from tickets
where show_id in (select show_id
from showtimes
where movie_id in (select movie_id 
from movies
where title = 'Avatar 2'))));










