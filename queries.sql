SELECT f.facility_name, f.member_id, m.member_name
FROM facility f
INNER JOIN member m ON f.member_id = m.member_id
WHERE f.member_id IS NOT NULL;


SELECT f.facility_name
FROM facility f
INNER JOIN staff s ON f.club_id = s.club_id
WHERE s.staff_name = 'Alice';

SELECT c.committee_name, cl.club_name, m.member_name
FROM committee c
JOIN club cl ON c.club_id = cl.club_id
JOIN member_committee mc ON c.committee_id = mc.committee_id
JOIN member m ON mc.member_id = m.member_id;

SELECT e.event_name, e.event_date, cl.club_name, sp.sponsor_name
FROM event e
JOIN club cl ON e.club_id = cl.club_id
JOIN sponsor sp ON e.event_id = sp.event_id;

SELECT b.booking_id, f.facility_name, b.booking_date
FROM booking b
INNER JOIN facility f ON b.facility_id = f.facility_id;

SELECT c.committee_name, cl.club_name
FROM committee c
LEFT JOIN club cl ON c.club_id = cl.club_id
ORDER BY c.committee_name;

SELECT m.member_name AS Name, m.member_id AS ID, p.amount AS Payment, p.payment_date AS Payment_Date
FROM member m
JOIN payment p ON m.member_id = p.member_id
ORDER BY p.amount DESC
LIMIT 1;

SELECT m.member_name AS Name, co.committee_name AS Committee, r.role_name AS Role
FROM member m
JOIN role r ON m.member_id = r.member_id
JOIN committee co ON r.committee_id = co.committee_id;

SELECT cl.club_name, s.staff_name, s.staff_position
FROM club cl
JOIN staff s ON cl.club_id = s.club_id;

SELECT m.member_name, e.event_name, fb.rating, fb.comments
FROM feedback fb
JOIN member m ON fb.member_id = m.member_id
JOIN event e ON fb.event_id = e.event_id;

SELECT cl.club_name, s.staff_id
FROM club cl
LEFT JOIN staff s ON cl.club_id = s.club_id
ORDER BY cl.club_name;

SELECT p.participation_id, e.event_id
FROM participation p
LEFT JOIN event e ON p.event_id = e.event_id;
