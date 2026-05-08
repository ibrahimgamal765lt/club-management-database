INSERT INTO member (member_id, member_name, email, join_date) VALUES
(1, 'John Doe', 'john.doe@example.com', '2023-01-15'),
(2, 'Jane Smith', 'jane.smith@example.com', '2023-02-20'),
(3, 'Michael Brown', 'michael.brown@example.com', '2023-03-10'),
(4, 'Emily Davis', 'emily.davis@example.com', '2023-04-05'),
(5, 'Daniel Wilson', 'daniel.wilson@example.com', '2023-05-12'),
(6, 'Sophia Johnson', 'sophia.johnson@example.com', '2023-06-18'),
(7, 'Chris White', 'chris.white@example.com', '2023-07-09'),
(8, 'Olivia Martinez', 'olivia.martinez@example.com', '2023-08-21'),
(9, 'Liam Harris', 'liam.harris@example.com', '2023-09-14'),
(10, 'Ava Clark', 'ava.clark@example.com', '2023-10-25');

INSERT INTO club (club_id, club_name, description) VALUES
(1, 'Photography Club', 'Focus on capturing moments.'),
(2, 'Sports Club', 'Promote sports and fitness activities.'),
(3, 'Music Club', 'A place for music enthusiasts.'),
(4, 'Drama Club', 'Encourage theatrical talents.'),
(5, 'Coding Club', 'Fostering programming skills.'),
(6, 'Literature Club', 'Explore and share literary works.'),
(7, 'Chess Club', 'Strategic gameplay and tournaments.'),
(8, 'Robotics Club', 'Building and programming robots.'),
(9, 'Art Club', 'Explore creative artistic expressions.'),
(10, 'Cooking Club', 'Experiment with culinary skills.');

INSERT INTO event (event_id, event_name, event_date, club_id) VALUES
(1, 'Photo Walk', '2024-01-10', 1),
(2, 'Annual Sports Meet', '2024-02-15', 2),
(3, 'Jazz Night', '2024-03-05', 3),
(4, 'Theater Workshop', '2024-04-22', 4),
(5, 'Hackathon', '2024-05-13', 5),
(6, 'Poetry Slam', '2024-06-25', 6),
(7, 'Chess Tournament', '2024-07-18', 7),
(8, 'Robotics Expo', '2024-08-30', 8),
(9, 'Art Exhibition', '2024-09-12', 9),
(10, 'Cooking Contest', '2024-10-07', 10);

INSERT INTO feedback (feedback_id, member_id, event_id, comments, rating) VALUES
(1, 1, 1, 'Great event, loved the experience!', 5),
(2, 2, 2, 'Well-organized and fun!', 4),
(3, 3, 3, 'Amazing music performances!', 5),
(4, 4, 4, 'Learned a lot from the workshop.', 4),
(5, 5, 5, 'Very challenging and engaging!', 5),
(6, 6, 6, 'The poetry was inspiring.', 5),
(7, 7, 7, 'Good competition and environment.', 4),
(8, 8, 8, 'Innovative and exciting expo.', 5),
(9, 9, 9, 'Beautiful artworks on display.', 4),
(10, 10, 10, 'Delicious and creative dishes!', 5);

INSERT INTO facility (facility_id, facility_name, availability_status, club_id, member_id) VALUES
(1, 'Photography Studio', TRUE, 1, NULL),
(2, 'Gym', TRUE, 2, NULL),
(3, 'Music Hall', FALSE, 3, 3),
(4, 'Theater Room', TRUE, 4, NULL),
(5, 'Coding Lab', TRUE, 5, 2),
(6, 'Library', TRUE, 6, NULL),
(7, 'Chess Room', FALSE, 7, 5),
(8, 'Robotics Lab', TRUE, 8, 6),
(9, 'Art Workshop', TRUE, 9, NULL),
(10, 'Kitchen', FALSE, 10, 8);

INSERT INTO committee (committee_id, committee_name, club_id, member_id) VALUES
(1, 'Photo Committee', 1, 1),
(2, 'Sports Committee', 2, 2),
(3, 'Music Committee', 3, 3),
(4, 'Drama Committee', 4, 4),
(5, 'Coding Committee', 5, 5),
(6, 'Literature Committee', 6, 6),
(7, 'Chess Committee', 7, 7),
(8, 'Robotics Committee', 8, 8),
(9, 'Art Committee', 9, 9),
(10, 'Cooking Committee', 10, 10);

INSERT INTO payment (payment_id, member_id, amount, payment_date) VALUES
(1, 1, 100, '2024-01-01'),
(2, 2, 150, '2024-01-15'),
(3, 3, 200, '2024-02-10'),
(4, 4, 250, '2024-02-20'),
(5, 5, 300, '2024-03-05'),
(6, 6, 350, '2024-03-25'),
(7, 7, 400, '2024-04-10'),
(8, 8, 450, '2024-04-25'),
(9, 9, 500, '2024-05-15'),
(10, 10, 550, '2024-05-30');

INSERT INTO sponsor (sponsor_id, sponsor_name, event_id) VALUES
(1, 'Canon', 1),
(2, 'Nike', 2),
(3, 'Yamaha', 3),
(4, 'Broadway', 4),
(5, 'Microsoft', 5),
(6, 'Penguin Books', 6),
(7, 'Chess.com', 7),
(8, 'Boston Dynamics', 8),
(9, 'Adobe', 9),
(10, 'MasterChef', 10);

INSERT INTO staff (staff_id, staff_name, staff_position, club_id) VALUES
(1, 'Alice', 'Manager', 1),
(2, 'Bob', 'Trainer', 2),
(3, 'Charlie', 'Coordinator', 3),
(4, 'Diana', 'Director', 4),
(5, 'Eve', 'Instructor', 5),
(6, 'Frank', 'Editor', 6),
(7, 'Grace', 'Coach', 7),
(8, 'Hank', 'Engineer', 8),
(9, 'Ivy', 'Designer', 9),
(10, 'Jack', 'Chef', 10);

INSERT INTO role (role_id, role_name, member_id, committee_id) VALUES
(1, 'President', 1, 1),
(2, 'Vice President', 2, 2),
(3, 'Secretary', 3, 3),
(4, 'Treasurer', 4, 4),
(5, 'Lead Programmer', 5, 5),
(6, 'Editor', 6, 6),
(7, 'Chess Master', 7, 7),
(8, 'Robot Engineer', 8, 8),
(9, 'Artist', 9, 9),
(10, 'Chef', 10, 10);

INSERT INTO booking (booking_id, member_id, facility_id, booking_date) VALUES
(1, 1, 1, '2024-01-05'),
(2, 2, 2, '2024-01-20'),
(3, 3, 3, '2024-02-15'),
(4, 4, 4, '2024-02-28'),
(5, 5, 5, '2024-03-10'),
(6, 6, 6, '2024-03-25'),
(7, 7, 7, '2024-04-12'),
(8, 8, 8, '2024-04-30'),
(9, 9, 9, '2024-05-05'),
(10, 10, 10, '2024-05-20');

INSERT INTO participation (participation_id, member_id, event_id, event_name) VALUES
(1, 1, 1, 'Photo Walk'),
(2, 2, 2, 'Annual Sports Meet'),
(3, 3, 3, 'Jazz Night'),
(4, 4, 4, 'Theater Workshop'),
(5, 5, 5, 'Hackathon'),
(6, 6, 6, 'Poetry Slam'),
(7, 7, 7, 'Chess Tournament'),
(8, 8, 8, 'Robotics Expo'),
(9, 9, 9, 'Art Exhibition'),
(10, 10, 10, 'Cooking Contest');

