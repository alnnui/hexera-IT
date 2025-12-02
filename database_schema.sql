/*
  ============================================
  UMAI NURY - DATABASE SCHEMA
  ============================================

  This file contains the complete SQL schema for the Umai Nury application.
  The schema has been successfully applied to the Supabase database.

  TABLES CREATED:
  1. volunteer_applications - Stores volunteer application submissions
  2. psychologist_applications - Stores psychologist registration applications
  3. chapter_applications - Stores chapter/branch proposals
  4. partner_inquiries - Stores partnership inquiries from businesses

  SECURITY:
  - Row Level Security (RLS) enabled on all tables
  - Anyone (authenticated or anonymous) can submit applications
  - Users can view their own submissions if authenticated
  - Restrictive by default for data protection
*/

-- ============================================
-- VOLUNTEER APPLICATIONS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS volunteer_applications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES profiles(id) ON DELETE SET NULL,
  full_name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  city text NOT NULL,
  motivation text NOT NULL,
  availability text NOT NULL,
  skills text,
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at timestamptz DEFAULT now()
);

-- ============================================
-- PSYCHOLOGIST APPLICATIONS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS psychologist_applications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES profiles(id) ON DELETE SET NULL,
  full_name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  city text NOT NULL,
  specialization text NOT NULL,
  experience_years integer NOT NULL CHECK (experience_years >= 0),
  license_number text NOT NULL,
  about text NOT NULL,
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at timestamptz DEFAULT now()
);

-- ============================================
-- CHAPTER APPLICATIONS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS chapter_applications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES profiles(id) ON DELETE SET NULL,
  full_name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  city text NOT NULL,
  institution text NOT NULL,
  proposal text NOT NULL,
  team_size integer CHECK (team_size > 0),
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at timestamptz DEFAULT now()
);

-- ============================================
-- PARTNER INQUIRIES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS partner_inquiries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES profiles(id) ON DELETE SET NULL,
  company_name text NOT NULL,
  contact_name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  company_type text NOT NULL,
  message text NOT NULL,
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'contacted', 'completed')),
  created_at timestamptz DEFAULT now()
);

-- ============================================
-- INDEXES FOR PERFORMANCE
-- ============================================
CREATE INDEX IF NOT EXISTS idx_volunteer_applications_user_id ON volunteer_applications(user_id);
CREATE INDEX IF NOT EXISTS idx_volunteer_applications_email ON volunteer_applications(email);
CREATE INDEX IF NOT EXISTS idx_volunteer_applications_status ON volunteer_applications(status);
CREATE INDEX IF NOT EXISTS idx_volunteer_applications_created_at ON volunteer_applications(created_at DESC);

CREATE INDEX IF NOT EXISTS idx_psychologist_applications_user_id ON psychologist_applications(user_id);
CREATE INDEX IF NOT EXISTS idx_psychologist_applications_email ON psychologist_applications(email);
CREATE INDEX IF NOT EXISTS idx_psychologist_applications_status ON psychologist_applications(status);

CREATE INDEX IF NOT EXISTS idx_chapter_applications_user_id ON chapter_applications(user_id);
CREATE INDEX IF NOT EXISTS idx_chapter_applications_email ON chapter_applications(email);
CREATE INDEX IF NOT EXISTS idx_chapter_applications_status ON chapter_applications(status);

CREATE INDEX IF NOT EXISTS idx_partner_inquiries_user_id ON partner_inquiries(user_id);
CREATE INDEX IF NOT EXISTS idx_partner_inquiries_email ON partner_inquiries(email);
CREATE INDEX IF NOT EXISTS idx_partner_inquiries_status ON partner_inquiries(status);

-- ============================================
-- ROW LEVEL SECURITY POLICIES
-- ============================================

-- Enable RLS on all tables
ALTER TABLE volunteer_applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE psychologist_applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE chapter_applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE partner_inquiries ENABLE ROW LEVEL SECURITY;

-- Volunteer applications policies
CREATE POLICY "Anyone can submit volunteer application"
  ON volunteer_applications FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Users can view own volunteer applications"
  ON volunteer_applications FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

-- Psychologist applications policies
CREATE POLICY "Anyone can submit psychologist application"
  ON psychologist_applications FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Users can view own psychologist applications"
  ON psychologist_applications FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

-- Chapter applications policies
CREATE POLICY "Anyone can submit chapter application"
  ON chapter_applications FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Users can view own chapter applications"
  ON chapter_applications FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

-- Partner inquiries policies
CREATE POLICY "Anyone can submit partner inquiry"
  ON partner_inquiries FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Users can view own partner inquiries"
  ON partner_inquiries FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

-- ============================================
-- USAGE EXAMPLES
-- ============================================

/*
-- Query all pending volunteer applications
SELECT * FROM volunteer_applications WHERE status = 'pending' ORDER BY created_at DESC;

-- Query applications from a specific city
SELECT * FROM volunteer_applications WHERE city = 'Almaty';

-- Update application status
UPDATE volunteer_applications SET status = 'approved' WHERE id = 'uuid-here';

-- Count applications by status
SELECT status, COUNT(*) FROM volunteer_applications GROUP BY status;

-- Get recent psychologist applications
SELECT * FROM psychologist_applications ORDER BY created_at DESC LIMIT 10;

-- Find partner inquiries by company type
SELECT * FROM partner_inquiries WHERE company_type = 'corporate';
*/
