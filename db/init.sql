CREATE TABLE IF NOT EXISTS employees (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  role VARCHAR(100) NOT NULL,
  department VARCHAR(100) NOT NULL,
  location VARCHAR(100) NOT NULL
);

INSERT INTO employees (name, role, department, location)
SELECT * FROM (
  VALUES
    ('Ava Patel', 'Lead Full Stack Engineer', 'Engineering', 'New York'),
    ('Marcus Chen', 'Product Designer', 'Design', 'Remote'),
    ('Elena Rodriguez', 'Engineering Manager', 'Engineering', 'Austin'),
    ('Noah Kim', 'QA Engineer', 'Quality', 'Seattle'),
    ('Priya Singh', 'Data Analyst', 'Analytics', 'Chicago'),
    ('Daniel Brooks', 'Frontend Engineer', 'Engineering', 'Remote'),
    ('Sophia Turner', 'Backend Engineer', 'Engineering', 'Boston')
) AS seed(name, role, department, location)
WHERE NOT EXISTS (SELECT 1 FROM employees);
