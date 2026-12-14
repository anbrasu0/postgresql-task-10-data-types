CREATE TABLE data_types_demo (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    salary NUMERIC(10,2),
    joining_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN,
    profile JSONB,
    skills TEXT[]
);

INSERT INTO data_types_demo
(name, salary, joining_date, is_active, profile, skills)
VALUES
(
    'Arun',
    25000.50,
    '2025-01-15',
    TRUE,
    '{"department": "IT", "experience": 2}',
    ARRAY['Python', 'SQL', 'Java']
),
(
    'Kumar',
    32000.75,
    '2024-06-20',
    TRUE,
    '{"department": "HR", "experience": 3}',
    ARRAY['Communication', 'Management']
),
(
    'Priya',
    28000.00,
    '2025-03-10',
    FALSE,
    '{"department": "Developer", "experience": 1}',
    ARRAY['C', 'Python', 'PostgreSQL']
);

SELECT * FROM data_types_demo;

SELECT name, salary
FROM data_types_demo;

SELECT name, profile->>'department' AS department
FROM data_types_demo;

SELECT name, skills
FROM data_types_demo;

SELECT name, created_at
FROM data_types_demo;

SELECT *
FROM data_types_demo
WHERE is_active = TRUE;

UPDATE data_types_demo
SET salary = 30000.00
WHERE name = 'Arun';

SELECT * FROM data_types_demo;



