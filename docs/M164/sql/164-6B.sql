USE edugames;

SELECT
    p.project_id,
    p.name AS project_name,
    e.firstname,
    e.name AS lastname
FROM
    project p
    INNER JOIN employee e ON p.project_head = e.employee_id;

SELECT
    e.employee_id,
    e.firstname,
    e.name AS lastname,
    d.name AS department
FROM
    employee e
    INNER JOIN department d ON e.department = d.department_id;

SELECT
    a.assignment_id,
    a.name AS assignment_name,
    p.name AS project_name,
    e.firstname,
    e.name AS lastname
FROM
    assignment a
    INNER JOIN project p ON a.project_id = p.project_id
    INNER JOIN employee e ON e.employee_id IN (
        SELECT
            employee_id
        FROM
            employee_assignment ea
        WHERE
            ea.assignment_id = a.assignment_id
    );

DELETE a
FROM
    assignment a
    INNER JOIN project p ON a.project_id = p.project_id
WHERE
    p.project_head = 1;

UPDATE employee e
INNER JOIN department d ON e.department = d.department_id
SET
    e.employment = 100
WHERE
    d.name = 'Development';

SELECT
    e.firstname,
    e.name AS lastname,
    s.amount AS salary_amount
FROM
    employee e
    INNER JOIN employee_salary es ON e.employee_id = es.employee_id
    INNER JOIN salary s ON es.salary_id = s.salary_id;

SELECT
    c.username,
    g.gameName,
    gc.salesprice
FROM
    customeraccount c
    INNER JOIN game_customeraccount gc ON c.customer_id = gc.customer_id
    INNER JOIN game g ON gc.game_id = g.game_id;
