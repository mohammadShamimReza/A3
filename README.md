# EventHive — Database Design & SQL Queries


## Overview

EventHive is an event management and ticket booking database designed using PostgreSQL. It manages users, events, and bookings.


## ERD Diagram

**ERD Link:** [View EventHive ERD](https://drive.google.com/file/d/1gblhwjZpU3kq6TyoJC44kQXlotcoBU8u/view?usp=sharing)


## SQL Queries

The [`queries.sql`](./queries.sql) file in the repository root contains four PostgreSQL queries:
| Query | Description |
|---|---|
| Query 1 | Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest. |
| Query 2 | Find events that have never received a booking. An event with only cancelled bookings still has booking history. Return the event ID, title, and category in ascending event ID order. |
| Query 3 | Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06). Use this fixed cutoff even if you run the query on another day. Return the event ID, title, available seats, and price. Sort by start time, then event ID, both ascending. |
| Query 4 | Report only events with more than two confirmed bookings. For each qualifying event, show its ID, title, number of confirmed bookings, total tickets sold, and revenue from confirmed bookings. Keep events with the same title separate. Show the highest revenue first. If two events have the same revenue, show the smaller event ID first. |


## Database Tables

### 1. Users


| Field | Description |
|---|---|
| id | Primary key |
| name | User's full name |
| email | Unique email address |
| password | Hashed password |
| role | attendee or organizer |
| created_at | row creation timestamp |
| updated_at | Last update timestamp |

### 2. Events


| Field | Description |
|---|---|
| id | Primary key |
| title | title of event |
| description | description of event |
| category | category of event |
| date | date and time to start event |
| location | location of event |
| total_seats |  event capacity |
| available_seats | available seats |
| price | Price per ticket |
| organizer_id | Foreign key referencing users(id) |
| created_at | row creation timestamp |
| updated_at | Last update timestamp |

### 3. Bookings

| Field | Description |
|---|---|
| id | Primary key |
| event_id | Foreign key referencing events(id) |
| attendee_id | Foreign key referencing users(id) |
| tickets_booked | tickets booked event |
| total_price | Total booking price at booking time |
| status | confirmed or cancelled |
| created_at | row creation timestamp |
| updated_at | Last update timestamp |

## Entity Relationships

1. **Users → Events (ONE TO MANY):** An organizer can run zero or more events. Each event has one organizer.
2. **Users → Bookings (ONE TO MANY):** A user can make zero or more bookings. Each booking belongs to one user.
3. **Events → Bookings (ONE TO MANY):** An event can have zero or more bookings. Each booking is for one event.

3. **Attendance is M:N. (MANY TO MANY):** A user can attend many events, and an event can have many attendees. Show this through bookings using the last two relationships above. The organizer relationship is separate.






