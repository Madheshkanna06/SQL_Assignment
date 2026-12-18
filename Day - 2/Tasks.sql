
CREATE DATABASE DEMO
USE DEMO;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    monthly_price DECIMAL(10,2),
    data_limit_gb DECIMAL(10,2),
    call_limit_minutes INT
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(50),
    phone_number VARCHAR(15),
    circle VARCHAR(50),
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    record_id INT PRIMARY KEY,
    subscriber_id INT,
    call_date DATE,
    call_minutes INT,
    data_used_gb DECIMAL(10,2),
    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id)
);

-- INSERT VALUES

INSERT INTO plans
(plan_id, plan_name, monthly_price, data_limit_gb, call_limit_minutes)
VALUES
(1, 'Basic', 199, 2, 500),
(2, 'Standard', 399, 10, 1000),
(3, 'Premium', 599, 20, 2000),
(4, 'Unlimited', 799, 50, 5000);



INSERT INTO subscribers
(subscriber_id, subscriber_name, phone_number, circle, plan_id)
VALUES
(101, 'Arun',          '9876543210', 'Chennai',    1),
(102, 'Aruun',         '9876543211', 'Coimbatore', 2),
(103, 'Aran',          '9876543212', 'Chennai',    1),
(104, 'Bala',          '9876543213', 'Madurai',    3),
(105, 'Balaa',         '9876543214', 'Salem',      2),
(106, 'Bala Kumar',    '9876543215', 'Coimbatore', 3),
(107, 'Charan',        '9876543216', 'Chennai',    1),
(108, 'Charan',        '9876543217', 'Trichy',     2),
(109, 'Divya',         '9876543218', 'Madurai',    3),
(110, 'Diviya',        '9876543219', 'Salem',      4),
(111, 'Karthik',       '9876543220', 'Chennai',    1),
(112, 'Kartik',        '9876543221', 'Coimbatore', 2),
(113, 'Farhan',        '9876543222', 'Madurai',    3),
(114, 'Farrhan',       '9876543223', 'Salem',      4),
(115, 'Gokul',         '9876543224', 'Trichy',     1),
(116, 'Gokul Kumar',   '9876543225', 'Chennai',    2),
(117, 'Hari',          '9876543226', 'Coimbatore', 3),
(118, 'Harish',        '9876543227', 'Madurai',    4),
(119, 'Praveen',       '9876543228', 'Salem',      1),
(120, 'Pravin',        '9876543229', 'Trichy',     2);


INSERT INTO call_records
(record_id, subscriber_id, call_date, call_minutes, data_used_gb)
VALUES
-- January
(1,  101, '2026-01-05', 120, 1.5),
(2,  101, '2026-01-15', 200, 1.0),
(3,  102, '2026-01-08', 600, 12.0),
(4,  103, '2026-01-10', 300, 1.2),
(5,  104, '2026-01-12', 1800, 22.0),
(6,  105, '2026-01-18', 800, 8.0),
(7,  106, '2026-01-20', 1500, 18.0),
(8,  107, '2026-01-22', 250, 1.8),
(9,  108, '2026-01-25', 400, 9.0),

-- February
(10, 101, '2026-02-05', 100, 1.0),
(11, 102, '2026-02-08', 500, 11.0),
(12, 103, '2026-02-10', 250, 0.8),
(13, 104, '2026-02-12', 1900, 25.0),
(14, 105, '2026-02-15', 700, 7.0),
(15, 106, '2026-02-18', 1600, 19.0),
(16, 107, '2026-02-20', 300, 2.5),
(17, 108, '2026-02-22', 450, 8.0),

-- March
(18, 101, '2026-03-05', 150, 1.2),
(19, 102, '2026-03-08', 650, 13.0),
(20, 104, '2026-03-10', 1800, 21.0),
(21, 106, '2026-03-12', NULL,  NULL),
(22, 107, '2026-03-15', NULL,  1.5),
(23, 108, '2026-03-18', 300,  NULL);


INSERT INTO invoices
(invoice_id, subscriber_id, invoice_date, due_date, amount, payment_status)
VALUES
-- January invoices
(1001, 101, '2026-01-01', '2026-01-15', 199, 'Paid'),
(1002, 102, '2026-01-01', '2026-01-15', 399, 'Unpaid'),
(1003, 103, '2026-01-01', '2026-01-15', 199, 'Paid'),
(1004, 104, '2026-01-01', '2026-01-15', 599, 'Unpaid'),
(1005, 105, '2026-01-01', '2026-01-15', 399, 'Paid'),

-- February invoices
(1006, 101, '2026-02-01', '2026-02-15', 199, 'Paid'),
(1007, 102, '2026-02-01', '2026-02-15', 399, 'Paid'),
(1008, 104, '2026-02-01', '2026-02-15', 599, 'Unpaid'),
(1009, 106, '2026-02-01', '2026-02-15', 599, 'Paid'),
(1010, 107, '2026-02-01', '2026-02-15', 199, 'Paid'),

-- March invoices
(1011, 101, '2026-03-01', '2026-03-15', 199, 'Paid'),
(1012, 102, '2026-03-01', '2026-03-15', 399, 'Unpaid'),
(1013, 104, '2026-03-01', '2026-03-15', 599, 'Paid'),
(1014, 106, '2026-03-01', '2026-03-15', 599, 'Unpaid'),
(1015, 108, '2026-03-01', '2026-03-15', 399, 'Paid'),

-- November invoices for recent overdue testing
(1016, 103, '2026-11-01', '2026-11-01', 199, 'Unpaid'),
(1017, 105, '2026-11-01', '2026-11-10', 399, 'Unpaid'),
(1018, 108, '2026-11-01', '2026-11-15', 399, 'Paid');


SELECT * FROM plans;

SELECT * FROM subscribers;

SELECT * FROM call_records;

SELECT * FROM invoices;


-- TASK 1
-- 1.total call minutes per plan
SELECT p.plan_name,sum(cr.call_minutes) from plans p
join subscribers s on p.plan_id= s.plan_id
join call_records cr on s.subscriber_id=cr.subscriber_id
group by p.plan_name;

--2.  subscribers exceeding their data limit
SELECT s.subscriber_id from plans p
join subscribers s on p.plan_id= s.plan_id
join call_records cr on s.subscriber_id=cr.subscriber_id
group by s.subscriber_id,p.data_limit_gb
having sum(cr.data_used_gb) > p.data_limit_gb;

--3. month-wise revenue
SELECT
    MONTH(invoice_date) AS revenue_month,
    SUM(amount) AS total_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY MONTH(invoice_date)
HAVING SUM(amount) > 0
ORDER BY revenue_month;

-- 4. invoices overdue by more than 15 days
SELECT *
FROM invoices
WHERE payment_status != 'Paid'
AND DATEDIFF(DAY, due_date, GETDATE()) > 15;

--5. subscribers with no usage, ARPU by circle
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.subscriber_id IS NULL;

select s.circle,CAST(SUM(i.amount)  / COUNT(DISTINCT s.subscriber_id) AS DECIMAL(10,2)) as ARPU
from subscribers s
join invoices i on s.subscriber_id=i.subscriber_id
where i.payment_status='Paid'
group by s.circle
having sum(i.amount)>0 ;

--7. plan popularity 
select p.plan_id,p.plan_name,count(s.subscriber_id) as Sub_Count 
from plans p
inner join subscribers s on p.plan_id = s.plan_id
group by p.plan_id,p.plan_name
order by Sub_Count desc;

--8. top-10 data consumers
select top 10 s.subscriber_id,s.subscriber_name,sum(cr.data_used_gb)
from subscribers s
inner join call_records cr on s.subscriber_id=cr.subscriber_id
group by s.subscriber_id,s.subscriber_name
order by sum(cr.data_used_gb) desc;

-- TASK 2. Use REGEXP_SUBSTR and REGEXP_COUNT to extract and count area codes from raw call-detail text.

SELECT
    record_id,
    REGEXP_SUBSTR(
        raw_call_text,
        '\+91-(\d{2,4})-',
        1, 1, 'c', 1
    ) AS area_code
FROM call_records
WHERE raw_call_text IS NOT NULL;

SELECT
    record_id,
    REGEXP_COUNT(
        raw_call_text,
        '\+91-\d{2,4}-'
    ) AS area_code_count
FROM call_records
WHERE raw_call_text IS NOT NULL;

--Task 3. Use fuzzy string matching to find likely duplicate subscriber names and explain the threshold chosen.

SELECT
    s1.subscriber_id AS ID1,
    s1.subscriber_name AS Name1,

    s2.subscriber_id AS ID2,
    s2.subscriber_name AS Name2,

    EDIT_DISTANCE(
        s1.subscriber_name,
        s2.subscriber_name
    ) AS EditDistance,

    EDIT_DISTANCE_SIMILARITY(
        s1.subscriber_name,
        s2.subscriber_name
    ) AS Similarity

FROM subscribers s1

JOIN subscribers s2
    ON s1.subscriber_id < s2.subscriber_id

WHERE EDIT_DISTANCE_SIMILARITY(
    s1.subscriber_name,
    s2.subscriber_name
) >= 70

ORDER BY Similarity DESC;

-- Task 4. Demonstrate the effect of NULL on SUM and AVG and correct with ISNULL / COALESCE
SELECT
    SUM(call_minutes) AS Normal_Sum,
    AVG(call_minutes) AS Normal_Avg,

    SUM(ISNULL(call_minutes, 0)) AS ISNULL_Sum,
    AVG(ISNULL(call_minutes, 0)) AS ISNULL_Avg,

    SUM(COALESCE(call_minutes, 0)) AS Coalesce_Sum,
    AVG(COALESCE(call_minutes, 0)) AS Coalesce_Avg

FROM call_records;

-- Task 5. Create a query combining a join with GROUP BY and an aggregate to show revenue per plan and circle.
SELECT
    p.plan_name,
    s.circle,
    SUM(i.amount) AS total_revenue
FROM plans p
INNER JOIN subscribers s
    ON p.plan_id = s.plan_id
INNER JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
GROUP BY
    p.plan_name,
    s.circle
ORDER BY total_revenue DESC;

