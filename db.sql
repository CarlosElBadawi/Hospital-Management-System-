CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

-- Drop tables in dependency order so the schema can be re-run while testing.
DROP TABLE IF EXISTS user_articles;
DROP TABLE IF EXISTS user_community;
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS community;
DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS archive;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS doctors;

-- Doctors are created first because doctor users link to this table.
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    specialty VARCHAR(255),
    availability_start TIME,
    availability_end TIME,
    PRIMARY KEY (doctor_id)
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT,
    username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,

    -- Must match your Node.js checks: "user", "admin", "doctor"
    role ENUM('user', 'admin', 'doctor') NOT NULL DEFAULT 'user',

    -- NULL for normal users/admins. Filled only when this account belongs to a doctor.
    doctor_id INT NULL UNIQUE,

    PRIMARY KEY (user_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE SET NULL
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT,
    room_name VARCHAR(255) NOT NULL,
    room_capacity INT NOT NULL,
    availability_start TIME,
    availability_end TIME,
    PRIMARY KEY (room_id)
);

CREATE TABLE archive (
    archive_id INT AUTO_INCREMENT,
    type ENUM('appointment', 'reservation') NOT NULL,
    original_id INT NOT NULL,
    user_name VARCHAR(60),
    doctor_name VARCHAR(255),
    room_name VARCHAR(255),
    date_time DATETIME,
    status VARCHAR(50),
    PRIMARY KEY (archive_id)
);

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT,
    user_id INT NOT NULL,
    doctor_id INT NOT NULL,
    archive_id INT NULL,
    appointment_date DATETIME NOT NULL,
    description TEXT,

    -- booked = waiting, accepted/rejected = doctor/admin decision, cancelled = archived/cancelled by user/admin
    status ENUM('booked', 'accepted', 'rejected', 'cancelled') NOT NULL DEFAULT 'booked',

    PRIMARY KEY (appointment_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (archive_id) REFERENCES archive(archive_id) ON DELETE SET NULL
);

CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT,
    user_id INT NOT NULL,
    archive_id INT NULL,
    reservation_date DATETIME NOT NULL,
    description TEXT,
    status ENUM('booked', 'accepted', 'rejected', 'cancelled') NOT NULL DEFAULT 'booked',
    room_id INT NOT NULL,
    PRIMARY KEY (reservation_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE CASCADE,
    FOREIGN KEY (archive_id) REFERENCES archive(archive_id) ON DELETE SET NULL
);

CREATE TABLE community (
    community_id INT AUTO_INCREMENT,
    images LONGBLOB NULL,
    community_name VARCHAR(100) UNIQUE NOT NULL,
    description MEDIUMTEXT,
    link VARCHAR(255),

    -- Used when an admin or doctor creates the community.
    created_by_user_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (community_id),
    FOREIGN KEY (created_by_user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE TABLE user_community (
    community_name VARCHAR(100),
    user_id INT NOT NULL,
    date_joined TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (community_name, user_id),
    FOREIGN KEY (community_name) REFERENCES community(community_name) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE articles (
    article_id INT AUTO_INCREMENT,
    images LONGBLOB NULL,
    title VARCHAR(120) UNIQUE NOT NULL,
    description MEDIUMTEXT,
    link VARCHAR(255),

    -- Used when an admin or doctor creates the blog/article.
    created_by_user_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (article_id),
    FOREIGN KEY (created_by_user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE TABLE user_articles (
    title VARCHAR(120),
    user_id INT,
    PRIMARY KEY (title, user_id),
    FOREIGN KEY (title) REFERENCES articles(title) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
 ALTER TABLE articles
ADD COLUMN approval_status ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'approved';

ALTER TABLE articles
ADD COLUMN created_by_user_id INT NULL;

ALTER TABLE community
ADD COLUMN approval_status ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'approved';

ALTER TABLE community
ADD COLUMN created_by_user_id INT NULL;