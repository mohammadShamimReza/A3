# A3

-- CREATE TYPE user_roless_type1 as ENUM('organizer','attendee');
-- CREATE TABLE Users (
--   id serial PRIMARY KEY,
--   name varchar(100) NOT NULL,
--   email varchar(100) NOT NULL,
--   password varchar(100) NOT NULL,
--   role user_roless_type1 NOT NULL DEFAULT 'attendee',
--   created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--   updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
-- );
-- CREATE TABLE Events(
--   id serial PRIMARY KEY,
--   title varchar(100) NOT NULL,
--   description text NOT NULL,
--   category varchar(100) NOT NULL,
--   date TIMESTAMP NOT NULL,
--   location varchar(100) NOT NULL,
--   total_seats int NOT NULL,
--   available_seats int NOT NULL,
--   price decimal(10, 2) check (price >= 0) NOT NULL,
--   organizer_id int NOT NULL references users(id),
--   created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--   updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
-- );
-- CREATE TYPE  bookings_status_type1 as ENUM('confirmed', 'cancelled');
-- CREATE TABLE Bookings(
--   id serial PRIMARY KEY,
--   event_id int NOT NULL references events(id),
--   attendee_id int NOT NULL references users(id),
--   tickets_booked int NOT NULL check(tickets_booked > 0),
--   status bookings_status_type1 NOT NULL DEFAULT 'confirmed',
--   total_price int NOT NULL check(total_price > 0),
--   created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--   updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
-- );
-- BEGIN;
-- SET LOCAL TIME ZONE 'Asia/Dhaka';
-- INSERT INTO users (id, name, email, password, role)
-- OVERRIDING SYSTEM VALUE
-- VALUES
--   (1, 'Farah Ahmed', 'farah@example.com', '$2y$10$r.R4w8cxfN2s6DvMXL/Kke7.iLPmUeHWwspXppxKuOI/X97vLWkNq', 'organizer'),
--   (2, 'Sami Khan', 'sami@example.com', '$2y$10$llOw4OXGa8o8SyjsPUumwOs5qm1TXhevkuKA5D7v3rxasLuZBF0FG', 'organizer'),
--   (3, 'Nadia Islam', 'nadia@example.com', '$2y$10$jwSUz3GemSwvq0VPFLR5O.DdJiA0UXBh5Lq0py/OXz8jVgjm89J42', 'attendee'),
--   (4, 'Arif Rahman', 'arif@example.com', '$2y$10$ZsYsdQOoi26dCOge9JzlAOUCD9mt7BKJG45rKSAikeDRw1iJJdO7m', 'attendee'),
--   (5, 'Jui Roy', 'jui@example.com', '$2y$10$/0Tos9aGhI5DiD6dbmLFT.9zSxEjQc1LVOSf36gKd19eUXODC7GnS', 'attendee');
-- INSERT INTO events (id, title, description, category, date, location,
--                     total_seats, available_seats, price, organizer_id)
-- OVERRIDING SYSTEM VALUE
-- VALUES
--   (101, 'SQL Bootcamp', 'Practice joins and grouping.', 'tech', '2027-02-12 10:00:00+06', 'Dhaka', 12, 6, 500.00, 1),
--   (102, 'Acoustic Night', 'Live acoustic music.', 'music', '2027-02-08 18:00:00+06', 'Dhaka', 10, 5, 800.00, 2),
--   (103, 'Git Workshop', 'Learn Git with a team.', 'tech', '2027-02-01 09:00:00+06', 'Online', 20, 20, 0.00, 1),
--   (104, 'SQL Bootcamp', 'Explore relational databases.', 'tech', '2027-02-20 10:00:00+06', 'Chattogram', 6, 0, 350.00, 2),
--   (105, 'Design Lab', 'Build a design system.', 'workshop', '2027-02-18 15:00:00+06', 'Khulna', 25, 25, 350.00, 1),
--   (106, 'Cloud Basics', 'Learn cloud fundamentals.', 'tech', '2027-01-31 14:00:00+06', 'Online', 15, 15, 250.00, 2),
--   (107, 'Photo Walk', 'Practice outdoor photography.', 'workshop', '2027-02-14 08:00:00+06', 'Sylhet', 10, 5, 600.00, 2);
-- INSERT INTO bookings (id, event_id, attendee_id, tickets_booked, total_price, status)
-- OVERRIDING SYSTEM VALUE
-- VALUES
--   (1, 101, 3, 2, 1000.00, 'confirmed'),
--   (2, 102, 4, 4, 3200.00, 'confirmed'),
--   (3, 101, 2, 1, 500.00, 'confirmed'),
--   (4, 104, 3, 1, 300.00, 'confirmed'),
--   (5, 102, 3, 1, 800.00, 'cancelled'),
--   (6, 101, 5, 3, 1500.00, 'confirmed'),
--   (7, 104, 4, 2, 600.00, 'confirmed'),
--   (8, 102, 1, 1, 800.00, 'confirmed'),
--   (9, 104, 5, 1, 350.00, 'confirmed'),
--   (10, 106, 4, 2, 500.00, 'cancelled'),
--   (11, 104, 3, 2, 700.00, 'confirmed'),
--   (12, 101, 4, 2, 1000.00, 'cancelled'),
--   (13, 107, 3, 2, 1200.00, 'confirmed'),
--   (14, 107, 5, 2, 1200.00, 'confirmed'),
--   (15, 107, 1, 1, 600.00, 'confirmed');
-- COMMIT;
-- Query 1
select
  b.id as booking_id,
  u.name as attendee_name,
  b.event_id as event_id,
  e.title as event_title,
  b.tickets_booked as tickets_booked,
  b.total_price as total_price,
  b.status as status
from
  bookings as b
  full join users as u on b.attendee_id = u.id
  left join events as e on b.event_id= e.id
  order by b.id
  ;

-- Query 2
select
  e.id as event_id,
  e.title as title,
  e.category as category
from
  bookings as b
  full join events as e on b.event_id = e.id
  where b.event_id IS NULL
  order by e.id 
  ;

-- Query 3
select
  e.id as event_id,
  e.title as title,
  e.available_seats as available_seats,
  e.price as price
from
  events as e
  where e.available_seats > 0 AND e.date >= '2027-02-01 09:00:00+06' and e.category = 'tech'
  order by e.date 
  ;


-- Query 4

select
  b.event_id,
(select title from events where events.id=event_id),
  count(b.event_id) as confirmed_booking ,
 sum(b.tickets_booked) as tickets_sold,
  (select price from events where events.id=event_id) * sum(b.tickets_booked) as revenue
from
  bookings as b
  WHERE b.status='confirmed'
  group by b.event_id
  having count(b.event_id) > 2
  order by revenue desc
  ;












