-- ================================================
-- Project: Friends Table
-- Author: Smangele Analyst
-- Description: A simple database to store and manage
--              information about friends
-- ================================================

-- Create a new database to house all our tables
CREATE DATABASE Smangele_Analyst;

-- ------------------------------------------------
-- TABLE CREATION
-- ------------------------------------------------

-- Create the 'friends' table with three columns:
-- id: a unique number to identify each friend
-- name: the friend's full name (text)
-- birthday: the friend's date of birth
CREATE TABLE friends (
    id       INT,
    name     TEXT,
    birthday DATE
);

-- ------------------------------------------------
-- INSERT DATA (Adding friends to the table)
-- ------------------------------------------------

-- Add first friend record
INSERT INTO friends (id, name, birthday)
VALUES (1, 'Smangele Analyst', '2001-07-10');

-- Add second friend record
INSERT INTO friends (id, name, birthday)
VALUES (2, 'Thokozani K', '1991-05-29');

-- Add third friend record
INSERT INTO friends (id, name, birthday)
VALUES (3, 'Precious M', '1995-07-09');

-- ------------------------------------------------
-- UPDATE DATA (Modifying existing records)
-- ------------------------------------------------

-- Update the name of the friend with id = 1
-- Changes "Smangele Analyst" to "TK"
UPDATE friends
SET name = 'TK'
WHERE id = 1;

-- ------------------------------------------------
-- ALTER TABLE (Modifying the table structure)
-- ------------------------------------------------

-- Add a new 'email' column to the friends table
-- This changes the table structure (not just the data)
ALTER TABLE friends
ADD COLUMN email TEXT;

-- ------------------------------------------------
-- Populate the new email column
-- ------------------------------------------------

-- Assign an email address to the friend with id = 1
UPDATE friends
SET email = 'smangele@gmail.com'
WHERE id = 1;

UPDATE friends
SET email = 'TKZ@gmail.com'
WHERE id = 2;

UPDATE friends
SET email = 'preci@gmail.com'
WHERE id = 3;

-- ------------------------------------------------
-- DELETE DATA (Removing a record)
-- ------------------------------------------------

-- Remove the friend with id = 1 from the table entirely
-- WARNING: This action is permanent and cannot be undone
DELETE FROM friends
WHERE id = 1;




