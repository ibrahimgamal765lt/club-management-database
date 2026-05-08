CREATE DATABASE IF NOT EXISTS ClubSystem;
USE ClubSystem;

CREATE TABLE member (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL
);



CREATE TABLE club (
    club_id INT PRIMARY KEY,
    club_name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL
);


CREATE TABLE event (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    club_id INT NOT NULL,
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);


CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    event_id INT NOT NULL,
    comments TEXT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (event_id) REFERENCES event(event_id)
);


CREATE TABLE facility (
    facility_id INT PRIMARY KEY,
    facility_name VARCHAR(100) NOT NULL,
    availability_status BOOLEAN NOT NULL,
    club_id INT NOT NULL,
    member_id INT,
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);


CREATE TABLE committee (
    committee_id INT PRIMARY KEY,
    committee_name VARCHAR(100) NOT NULL,
    club_id INT NOT NULL,
    member_id INT NOT NULL,
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);


CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    amount INT NOT NULL,
    payment_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES member(member_id)
);


CREATE TABLE sponsor (
    sponsor_id INT PRIMARY KEY,
    sponsor_name VARCHAR(100) NOT NULL,
    event_id INT NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id)
);


CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    staff_position VARCHAR(100) NOT NULL,
    club_id INT NOT NULL,
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);


CREATE TABLE role (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    member_id INT NOT NULL,
    committee_id INT NOT NULL,
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (committee_id) REFERENCES committee(committee_id)
);


CREATE TABLE booking (
    booking_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    facility_id INT NOT NULL,
    booking_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
);


CREATE TABLE participation (
    participation_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    event_id INT NOT NULL,
    event_name VARCHAR(50),
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (event_id) REFERENCES event(event_id)
);


CREATE TABLE member_committee (
	member_id INT,
    committee_id INT,
	FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (committee_id) REFERENCES committee(committee_id)
);

CREATE TABLE member_event (
	member_id INT,
    event_id INT,
	FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (event_id) REFERENCES event(event_id)
);

CREATE TABLE member_facility (
	member_id INT,
    facility_id INT,
	FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
)




