INSERT INTO grades (name, description)
VALUES 
('Grade 1', 'Primary Level'),
('Grade 2', 'Primary Level');

INSERT INTO academic_years (year_name, start_date, end_date, is_active)
VALUES 
('2025-2026', '2025-01-01', '2026-01-01', 1);

INSERT INTO admins (username, password_hash, full_name, role)
VALUES 
('admin', 'hashed123', 'Main Admin', 'admin');