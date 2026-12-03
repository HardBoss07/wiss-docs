CREATE DATABASE if NOT EXISTS edu_games;

USE edu_games;

CREATE TABLE salary (
    salary_id INT NOT NULL auto_increment,
    amount VARCHAR(45) NOT NULL,
    PRIMARY KEY (salary_id)
);

CREATE TABLE customer_account (
    customer_account_id INT NOT NULL auto_increment,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    reg_date date NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    PRIMARY KEY (customer_account_id)
);

CREATE TABLE department (
    department_id INT NOT NULL auto_increment,
    name VARCHAR(45) NOT NULL,
    head INT NOT NULL,
    PRIMARY KEY (department_id)
);

CREATE TABLE employee (
    employee_id INT NOT NULL auto_increment,
    name VARCHAR(45) default NULL,
    firstname VARCHAR(45) default NULL,
    department INT NOT NULL,
    PRIMARY KEY (employee_id),
    FOREIGN KEY (department) REFERENCES department (department_id)
);

CREATE TABLE project (
    project_id INT NOT NULL auto_increment,
    name VARCHAR(45) default NULL,
    project_head INT NOT NULL,
    PRIMARY KEY (project_id),
    FOREIGN KEY (project_head) REFERENCES employee (employee_id)
);

CREATE TABLE assignment (
    assignment_id INT NOT NULL auto_increment,
    name VARCHAR(45) default NULL,
    project_id INT NOT NULL,
    priority INT default NULL,
    status INT default NULL,
    PRIMARY KEY (assignment_id),
    FOREIGN KEY (project_id) REFERENCES project (project_id)
);

CREATE TABLE game (
    game_id INT NOT NULL auto_increment,
    title VARCHAR(100) NOT NULL,
    release_date date default NULL,
    project_id INT NOT NULL,
    PRIMARY KEY (game_id),
    FOREIGN KEY (project_id) REFERENCES project (project_id)
);

CREATE TABLE review (
    review_id INT NOT NULL auto_increment,
    rating TINYINT NOT NULL,
    TEXT TEXT default NULL,
    date date NOT NULL,
    game_id INT NOT NULL,
    customer_account_id INT NOT NULL,
    PRIMARY KEY (review_id),
    UNIQUE KEY uk_customer_game_review (customer_account_id, game_id),
    FOREIGN KEY (game_id) REFERENCES game (game_id),
    FOREIGN KEY (customer_account_id) REFERENCES customer_account (customer_account_id)
);

CREATE TABLE employee_salary (
    employee_id INT NOT NULL,
    salary_id INT NOT NULL,
    percentage FLOAT default NULL,
    valid_date date default NULL,
    PRIMARY KEY (employee_id, salary_id),
    FOREIGN KEY (employee_id) REFERENCES employee (employee_id),
    FOREIGN KEY (salary_id) REFERENCES salary (salary_id)
);

CREATE TABLE employee_assignment (
    employee_id INT NOT NULL,
    assignment_id INT NOT NULL,
    date date default NULL,
    time FLOAT default NULL,
    PRIMARY KEY (employee_id, assignment_id),
    FOREIGN KEY (employee_id) REFERENCES employee (employee_id),
    FOREIGN KEY (assignment_id) REFERENCES assignment (assignment_id)
);

CREATE TABLE employee_game (
    employee_id INT NOT NULL,
    game_id INT NOT NULL,
    role VARCHAR(50) default NULL,
    start_date date NOT NULL,
    end_date date default NULL,
    PRIMARY KEY (employee_id, game_id),
    FOREIGN KEY (employee_id) REFERENCES employee (employee_id),
    FOREIGN KEY (game_id) REFERENCES game (game_id)
);

CREATE TABLE customer_game (
    customer_account_id INT NOT NULL,
    game_id INT NOT NULL,
    purchase_date date NOT NULL,
    price_paid DECIMAL(10, 2) default 0.00,
    PRIMARY KEY (customer_account_id, game_id),
    FOREIGN KEY (customer_account_id) REFERENCES customer_account (customer_account_id),
    FOREIGN KEY (game_id) REFERENCES game (game_id)
);

ALTER TABLE department
ADD CONSTRAINT fk_department_head FOREIGN KEY (head) REFERENCES employee (employee_id);
