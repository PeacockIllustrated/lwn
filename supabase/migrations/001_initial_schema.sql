-- 001_initial_schema.sql
-- Sprint 1 [ARCHITECT]: Core tables for Links with Nature
-- Rollback: DROP TABLE user_badges, badges, user_profiles, sightings, species, parks;

-- Enable PostGIS for geography columns
CREATE EXTENSION IF NOT EXISTS postgis;

-- ============================================================
-- parks
-- ============================================================
CREATE TABLE parks (
  id            TEXT        PRIMARY KEY,
  display_name  TEXT        NOT NULL,
  centroid      GEOGRAPHY(Point, 4326),
  boundary      GEOGRAPHY(Polygon, 4326),
  heritage_note TEXT,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMENT ON TABLE parks IS 'The 11 greenspace parks across the former coalfield';

-- ============================================================
-- species
-- ============================================================
CREATE TABLE species (
  id              TEXT    PRIMARY KEY,
  common_name     TEXT    NOT NULL,
  scientific_name TEXT    NOT NULL,
  habitat_type    TEXT[]  NOT NULL DEFAULT '{}',
  rarity          INT     NOT NULL CHECK (rarity BETWEEN 1 AND 5),
  description     TEXT,
  fun_fact        TEXT,
  parks           TEXT[]  NOT NULL DEFAULT '{}'
);

COMMENT ON TABLE species IS 'Wildlife species that visitors can spot';

-- ============================================================
-- sightings
-- ============================================================
CREATE TABLE sightings (
  id          UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  park_id     TEXT        NOT NULL REFERENCES parks(id),
  species_id  TEXT        NOT NULL REFERENCES species(id),
  session_id  TEXT,
  photo_url   TEXT,
  notes       TEXT,
  lat         FLOAT8,
  lng         FLOAT8,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_sightings_park    ON sightings(park_id);
CREATE INDEX idx_sightings_species ON sightings(species_id);
CREATE INDEX idx_sightings_session ON sightings(session_id);

COMMENT ON TABLE sightings IS 'Wildlife sightings submitted by visitors';

-- ============================================================
-- user_profiles
-- ============================================================
CREATE TABLE user_profiles (
  id             UUID    PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  username       TEXT    UNIQUE,
  total_points   INT     NOT NULL DEFAULT 0,
  parks_visited  TEXT[]  NOT NULL DEFAULT '{}'
);

COMMENT ON TABLE user_profiles IS 'Extended profile for authenticated visitors';

-- ============================================================
-- badges
-- ============================================================
CREATE TABLE badges (
  id          TEXT  PRIMARY KEY,
  name        TEXT  NOT NULL,
  description TEXT,
  criteria    JSONB NOT NULL DEFAULT '{}',
  icon        TEXT
);

COMMENT ON TABLE badges IS 'Achievement badges visitors can unlock';

-- ============================================================
-- user_badges
-- ============================================================
CREATE TABLE user_badges (
  user_id   UUID        NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  badge_id  TEXT        NOT NULL REFERENCES badges(id),
  earned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, badge_id)
);

COMMENT ON TABLE user_badges IS 'Junction table linking users to earned badges';
