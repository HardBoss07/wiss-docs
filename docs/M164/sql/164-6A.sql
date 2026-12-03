USE edugames;

START TRANSACTION;

INSERT INTO
    employee (
        firstname,
        last_name,
        address,
        address2,
        city,
        zip,
        phone,
        dob,
        salary,
        employment,
        civilstatus,
        childallowance,
        numberchildren
    )
VALUES
    (
        'Anna',
        'Muster',
        'Beispielstrasse 1',
        '',
        'Zürich',
        '8000',
        '+41790001111',
        '1995-01-01',
        5000,
        100,
        'single',
        0,
        0
    ),
    (
        'Markus',
        'Meier',
        'Musterweg 5',
        '',
        'Bern',
        '3000',
        '+41790002222',
        '1988-03-12',
        6000,
        80,
        'married',
        1,
        2
    ),
    (
        'Stefan',
        'Huber',
        'Hauptstrasse 9',
        '',
        'Luzern',
        '6000',
        '+41790003333',
        '1990-07-21',
        5500,
        90,
        'single',
        0,
        0
    ),
    (
        'Franziska',
        'Keller',
        'Seestrasse 12',
        '',
        'Genf',
        '1200',
        '+41790004444',
        '1992-11-11',
        5200,
        100,
        'single',
        0,
        0
    ),
    (
        'Max',
        'Müller',
        'Bachweg 3',
        '',
        'Basel',
        '4000',
        '+41790005555',
        '1985-05-05',
        5800,
        100,
        'married',
        2,
        3
    );

SELECT
    *
FROM
    employee
WHERE
    department is null;

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'Accounting'
    )
WHERE
    department is null
    AND firstname like 'A%';

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'System Administration'
    )
WHERE
    department is null
    AND last_name like 'M%'
    AND firstname NOT like 'M%';

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'System Security'
    )
WHERE
    department is null
    AND firstname like 'S%';

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'Marketing'
    )
WHERE
    department is null
    AND firstname like 'M%'
    AND last_name like 'M%';

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'Research'
    )
WHERE
    department is null
    AND firstname like 'F%';

UPDATE employee
SET
    department = (
        SELECT
            department_id
        FROM
            department
        WHERE
            name = 'Development'
    )
WHERE
    department is null;

SELECT
    employee_id,
    firstname,
    last_name,
    department
FROM
    employee;

COMMIT;
