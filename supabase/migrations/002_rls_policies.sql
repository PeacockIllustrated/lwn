-- 002_rls_policies.sql
-- Sprint 1 [ARCHITECT]: Row Level Security policies
-- Rollback: DROP POLICY ... on each table, then ALTER TABLE ... DISABLE ROW LEVEL SECURITY;

-- ============================================================
-- parks — public read
-- ============================================================
ALTER TABLE parks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read parks"
  ON parks FOR SELECT
  USING (true);

-- ============================================================
-- species — public read
-- ============================================================
ALTER TABLE species ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read species"
  ON species FOR SELECT
  USING (true);

-- ============================================================
-- badges — public read
-- ============================================================
ALTER TABLE badges ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read badges"
  ON badges FOR SELECT
  USING (true);

-- ============================================================
-- sightings — anyone can insert, anyone can read
-- ============================================================
ALTER TABLE sightings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read sightings"
  ON sightings FOR SELECT
  USING (true);

CREATE POLICY "Anyone can insert sightings"
  ON sightings FOR INSERT
  WITH CHECK (true);

-- ============================================================
-- user_profiles — users read/update only their own row
-- ============================================================
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own profile"
  ON user_profiles FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON user_profiles FOR UPDATE
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can insert own profile"
  ON user_profiles FOR INSERT
  WITH CHECK (auth.uid() = id);

-- ============================================================
-- user_badges — users read only their own badges
-- ============================================================
ALTER TABLE user_badges ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own badges"
  ON user_badges FOR SELECT
  USING (auth.uid() = user_id);

-- ============================================================
-- Enable Supabase Realtime on sightings
-- ============================================================
ALTER PUBLICATION supabase_realtime ADD TABLE sightings;
