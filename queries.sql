-- Write a SQL query to identify the physicians who are the department heads.
SELECT p.name, d.name AS department_name
FROM physician p
JOIN department d ON d.head = p.employeeid;

-- Write a SQL query to locate the floor and block where room number 212 is located.
SELECT blockfloor, blockcode
FROM room
WHERE roomnumber = 212;

-- Write a SQL query to count the number of unavailable rooms. Return count as 'Number of unavailable rooms'.
SELECT COUNT(unavailable)
FROM room
WHERE unavailable ='t';

-- Write a SQL query to identify the physician and the department with which he or she is affiliated
SELECT p.employeeid, p.name AS physician_name, d.name AS department_name, a.primaryaffiliation AS gender
FROM physician p
JOIN affiliated_with a ON p.employeeid = a.physician
JOIN department d ON a.department = d.departmentid;

-- Write a SQL query to find those physicians who have received special training.
SELECT p.name AS physician_name
FROM physician p
JOIN trained_in t ON t.physician = p.employeeid;

-- Write a SQL query to identify the patients and the number of physicians with whom they have scheduled appointments.
SELECT p.name AS patient_name, COUNT(a.physician) AS number_of_physician
FROM patient p
JOIN appointment a ON a.patient = p.ssn
GROUP BY p.name;

-- Write a SQL query to count the number of unique patients who have been scheduled for examination room'C'.
SELECT COUNT(DISTINCT patient) AS cout_unique_number
FROM appointment
WHERE examinationroom = 'C';

-- Write a SQL query to count the number of available rooms for each floor in each block. Sort the result-set on floor ID, ID of the block.
SELECT r.blockfloor, r.blockcode, COUNT(roomnumber) AS unavailable_rooms
FROM room r
where unavailable ='f'
group by
r.blockfloor,
r.blockcode
order by
r.blockfloor,
r.blockcode;

-- Create a view to display the name of the patients, their block, floor, and room number where they are admitted.

CREATE VIEW Patient_addmisiion AS
SELECT p.name AS patient_name,
       r.blockfloor AS floor,
       r.blockcode AS blockno,
       r.roomnumber AS roomno
FROM stay s
JOIN patient p ON p.ssn = s.patient
JOIN room r ON s.room = r.roomnumber;

-- Write a SQL query to find those patients who have undergone a procedure costing more than $5,000, as well as the name of the physician who has provided primary care, should be identified.
SELECT p.name AS patient_name,
pr.name AS procedure_name,
pr.cost AS procedure_cost,
py.name AS physian_primary_assist,
u.assistingnurse
FROM patient p
JOIN undergoes u ON p.ssn = u.patient
JOIN physician py ON py.employeeid = u.physician
JOIN procedure pr ON pr.code = u.procedure
WHERE pr.cost > 5000;

-- Write a SQL query to identify those patients whose primary care is provided by a physician who is not the head of any department.   
SELECT p.name AS patient_name
FROM patient p
JOIN physician py ON py.employeeid = p.pcp
WHERE py.employeeid NOT IN (SELECT head FROM department);

-- Retrieve the names of patients who have been prescribed at least one medication by a physician from the Psychiatry department using a subquery.
SELECT DISTINCT p.name
FROM patient p
WHERE p.ssn IN (
    SELECT pr.patient
    FROM prescribes pr
    JOIN physician py ON py.employeeid = pr.physician
    WHERE py.position = 'Attending Psychiatrist'
);

-- Update the insurance ID of patients whose primary care physician (PCP) is 'John Dorian' to a new value '99999999
SET SQL_SAFE_UPDATES = 0;
UPDATE patient  
SET insuranceid='99999999'
WHERE pcp IN (
    SELECT employeeid 
    FROM physician 
    WHERE name ='john dorian'
);
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM patient;


