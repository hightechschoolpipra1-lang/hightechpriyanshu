-- High Tech International School ERP - Database Schema Setup for Supabase
-- Copy and execute this complete script inside the SQL Editor of your Supabase Dashboard
-- Link: https://supabase.com/dashboard/project/gugridfeajekowemowvi/sql/new

-- Disable RLS or turn on select/insert/update definitions so public client anonymous access works out of the box.

-- 1. Students Table
CREATE TABLE IF NOT EXISTS students (
  id TEXT PRIMARY KEY,
  "fullName" TEXT NOT NULL,
  email TEXT NOT NULL,
  mobile TEXT NOT NULL,
  class TEXT NOT NULL,
  password TEXT,
  "createdAt" TEXT NOT NULL,
  "avatarUrl" TEXT
);

-- 2. Teachers Table
CREATE TABLE IF NOT EXISTS teachers (
  id TEXT PRIMARY KEY,
  "fullName" TEXT NOT NULL,
  email TEXT NOT NULL,
  mobile TEXT NOT NULL,
  qualification TEXT NOT NULL,
  "subjectSpecialization" TEXT NOT NULL,
  "experienceYears" INTEGER NOT NULL,
  "classTeacherOf" TEXT,
  "avatarUrl" TEXT
);

-- 3. Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
  id TEXT PRIMARY KEY,
  "studentId" TEXT NOT NULL,
  "studentName" TEXT NOT NULL,
  class TEXT NOT NULL,
  date TEXT NOT NULL,
  status TEXT NOT NULL
);

-- 4. Assignments Table
CREATE TABLE IF NOT EXISTS assignments (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  subject TEXT NOT NULL,
  class TEXT NOT NULL,
  description TEXT NOT NULL,
  "dueDate" TEXT NOT NULL,
  "createdAt" TEXT NOT NULL,
  "submittedByCount" INTEGER DEFAULT 0
);

-- 5. Exam Results Table
CREATE TABLE IF NOT EXISTS results (
  id TEXT PRIMARY KEY,
  "studentId" TEXT NOT NULL,
  "studentName" TEXT NOT NULL,
  class TEXT NOT NULL,
  "examName" TEXT NOT NULL,
  "subjectMarks" JSONB NOT NULL,
  "overallPercentage" NUMERIC NOT NULL,
  grade TEXT NOT NULL,
  remarks TEXT NOT NULL,
  term TEXT,
  "isPublished" BOOLEAN DEFAULT TRUE
);

-- 6. School Notices Table
CREATE TABLE IF NOT EXISTS notices (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  category TEXT NOT NULL,
  date TEXT NOT NULL,
  "postedBy" TEXT NOT NULL
);

-- 7. School Events Table
CREATE TABLE IF NOT EXISTS events (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  date TEXT NOT NULL,
  time TEXT NOT NULL,
  venue TEXT NOT NULL,
  category TEXT NOT NULL,
  "imgUrl" TEXT
);

-- 8. Fee Records Table
CREATE TABLE IF NOT EXISTS fees (
  id TEXT PRIMARY KEY,
  "studentId" TEXT NOT NULL,
  "studentName" TEXT NOT NULL,
  class TEXT NOT NULL,
  term TEXT NOT NULL,
  "totalAmount" NUMERIC NOT NULL,
  "dueDate" TEXT NOT NULL,
  status TEXT NOT NULL,
  "paymentDate" TEXT,
  "paymentMethod" TEXT
);

-- 9. Timetable Table
CREATE TABLE IF NOT EXISTS timetables (
  id TEXT PRIMARY KEY,
  class TEXT NOT NULL,
  day TEXT NOT NULL,
  period1 TEXT,
  period2 TEXT,
  period3 TEXT,
  period4 TEXT,
  period5 TEXT,
  period6 TEXT,
  period7 TEXT
);

-- 10. Admission Applications Table
CREATE TABLE IF NOT EXISTS admissions (
  id TEXT PRIMARY KEY,
  "studentName" TEXT NOT NULL,
  "parentName" TEXT NOT NULL,
  email TEXT NOT NULL,
  mobile TEXT NOT NULL,
  "classApplied" TEXT NOT NULL,
  dob TEXT NOT NULL,
  address TEXT NOT NULL,
  status TEXT NOT NULL,
  "appliedAt" TEXT NOT NULL
);

-- Enable public access on all 10 tables for easier demonstration
ALTER TABLE students DISABLE ROW LEVEL SECURITY;
ALTER TABLE teachers DISABLE ROW LEVEL SECURITY;
ALTER TABLE attendance DISABLE ROW LEVEL SECURITY;
ALTER TABLE assignments DISABLE ROW LEVEL SECURITY;
ALTER TABLE results DISABLE ROW LEVEL SECURITY;
ALTER TABLE notices DISABLE ROW LEVEL SECURITY;
ALTER TABLE events DISABLE ROW LEVEL SECURITY;
ALTER TABLE fees DISABLE ROW LEVEL SECURITY;
ALTER TABLE timetables DISABLE ROW LEVEL SECURITY;
ALTER TABLE admissions DISABLE ROW LEVEL SECURITY;
