-- Query 1 
select b.id as booking_id, u.name as attendee_name, b.event_id as event_id, e.title as event_title, b.tickets_booked as tickets_booked, b.total_price as total_price, b.status as status from bookings as b full join users as u on b.attendee_id = u.id left join events as e on b.event_id= e.id order by b.id ;

-- Query 2 
select e.id as event_id, e.title as title, e.category as category from bookings as b full join events as e on b.event_id = e.id where b.event_id IS NULL order by e.id ;

-- Query 3 
select e.id as event_id, e.title as title, e.available_seats as available_seats, e.price as price from events as e where e.available_seats > 0 AND e.date >= '2027-02-01 09:00:00+06' and e.category = 'tech' order by e.date ;

-- Query 4
select b.event_id, (select title from events where events.id=event_id), count(b.event_id) as confirmed_booking , sum(b.tickets_booked) as tickets_sold, (select price from events where events.id=event_id) * sum(b.tickets_booked) as revenue from bookings as b WHERE b.status='confirmed' group by b.event_id having count(b.event_id) > 2 order by revenue desc ;
