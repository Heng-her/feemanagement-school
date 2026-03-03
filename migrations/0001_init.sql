-- ADMINS
CREATE TABLE admins (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name TEXT,
    role TEXT DEFAULT 'staff',
    phone TEXT,
    email TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- GUARDIANS
CREATE TABLE guardians (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    father_name TEXT,
    mother_name TEXT,
    guardian_phone TEXT,
    address TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- GRADES
CREATE TABLE grades (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    description TEXT
);

-- CLASSES
CREATE TABLE classes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    grade_id INTEGER,
    name TEXT,
    room_number TEXT,
    FOREIGN KEY (grade_id) REFERENCES grades(id)
);

-- ACADEMIC YEARS
CREATE TABLE academic_years (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    year_name TEXT,
    start_date TEXT,
    end_date TEXT,
    is_active INTEGER DEFAULT 1
);

-- STUDENTS
CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_code TEXT UNIQUE NOT NULL,
    username TEXT UNIQUE,
    password_hash TEXT,

    telegram_id TEXT UNIQUE,
    telegram_username TEXT,

    first_name TEXT,
    last_name TEXT,
    gender TEXT,
    dob TEXT,
    phone TEXT,
    address TEXT,

    guardian_id INTEGER,
    grade_id INTEGER,
    class_id INTEGER,

    enrollment_date TEXT,
    status TEXT DEFAULT 'active',

    FOREIGN KEY (guardian_id) REFERENCES guardians(id),
    FOREIGN KEY (grade_id) REFERENCES grades(id),
    FOREIGN KEY (class_id) REFERENCES classes(id)
);

-- FEE STRUCTURE
CREATE TABLE fee_structures (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    grade_id INTEGER,
    academic_year_id INTEGER,
    tuition_fee REAL,
    registration_fee REAL DEFAULT 0,
    other_fee REAL DEFAULT 0,
    FOREIGN KEY (grade_id) REFERENCES grades(id),
    FOREIGN KEY (academic_year_id) REFERENCES academic_years(id)
);

-- PAYMENTS
CREATE TABLE payments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    academic_year_id INTEGER,
    month TEXT,
    amount_due REAL,
    amount_paid REAL DEFAULT 0,
    payment_date TEXT,
    status TEXT DEFAULT 'unpaid',
    receipt_number TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (academic_year_id) REFERENCES academic_years(id)
);