-- Bank Marketing Campaign Analysis
-- Step 1: create the database and table, load the CSV.
-- Dataset: UCI Bank Marketing, bank-additional-full.csv (41,188 rows)
-- Note: the CSV uses semicolons (;) as separators, not commas.

CREATE DATABASE IF NOT EXISTS bank_marketing;
USE bank_marketing;

DROP TABLE IF EXISTS campaigns;
CREATE TABLE campaigns (
    age            INT,
    job            VARCHAR(20),
    marital        VARCHAR(20),
    education      VARCHAR(30),
    `default`      VARCHAR(10),
    housing        VARCHAR(10),
    loan           VARCHAR(10),
    contact        VARCHAR(20),
    month          VARCHAR(5),
    day_of_week    VARCHAR(5),
    duration       INT,
    campaign       INT,
    pdays          INT,
    previous       INT,
    poutcome       VARCHAR(20),
    emp_var_rate   DECIMAL(6,3),
    cons_price_idx DECIMAL(8,3),
    cons_conf_idx  DECIMAL(6,2),
    euribor3m      DECIMAL(6,3),
    nr_employed    DECIMAL(8,1),
    y              VARCHAR(3)
);

-- Change the path to where you saved bank-additional-full.csv.
-- Windows example: 'C:/Users/YourName/Downloads/bank-additional-full.csv'
-- (forward slashes, and local_infile must be enabled:
--  SET GLOBAL local_infile = 1;  and start the client with --local-infile=1)
-- IMPORTANT: the original UCI file has Windows line endings (CRLF),
-- so LINES TERMINATED BY must be '\r\n'. If you re-saved the CSV in a
-- program that made Unix line endings, use '\n' instead.
LOAD DATA LOCAL INFILE 'C:/path/to/bank-additional-full.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Expected result: Query OK, 41188 rows affected
SELECT COUNT(*) FROM campaigns;
-- Expected: 41188

-- Quick check that line endings loaded cleanly (the y column must be
-- exactly 'yes' or 'no', with no hidden characters):
SELECT DISTINCT y, LENGTH(y) FROM campaigns;
-- Expected: yes 3 | no 2
-- If LENGTH shows 4 and 3, the file has Unix line endings: change
-- LINES TERMINATED BY '\r\n' to '\n' above, empty the table
-- (TRUNCATE campaigns;) and load again.
