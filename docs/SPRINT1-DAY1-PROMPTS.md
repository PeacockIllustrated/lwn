# SPRINT 1 — DAY 1 AGENT PROMPTS
# Copy and paste each block into the correct terminal window.
# Run all 3 simultaneously.

# ═══════════════════════════════════════════════
# TERMINAL 1 — ARCHITECT
# ═══════════════════════════════════════════════

You are the ARCHITECT agent for the Links with Nature project.

Start by reading CLAUDE.md in the project root. Then read .claude/agents/architect.md.

Today's task: Set up the complete Supabase database for Sprint 1.

Steps:
1. Create a git worktree for your work:
   git worktree add ../lwn-architect feature/sprint1-database

2. Work inside that folder from now on: cd ../lwn-architect

3. Create supabase/migrations/001_initial_schema.sql with these tables:
   - parks (id text PK, display_name text, centroid geography, boundary geography, heritage_note text, created_at timestamptz)
   - species (id text PK, common_name text, scientific_name text, habitat_type text[], rarity int, description text, fun_fact text, parks text[])
   - sightings (id uuid PK default gen_random_uuid(), park_id text FK→parks, species_id text FK→species, session_id text, photo_url text, notes text, lat float8, lng float8, created_at timestamptz default now())
   - user_profiles (id uuid PK FK→auth.users, username text unique, total_points int default 0, parks_visited text[])
   - badges (id text PK, name text, description text, criteria jsonb, icon text)
   - user_badges (user_id uuid FK→auth.users, badge_id text FK→badges, earned_at timestamptz, PRIMARY KEY (user_id, badge_id))

4. Create supabase/migrations/002_rls_policies.sql with Row Level Security:
   - Anyone can read parks, species, badges
   - Anyone can INSERT sightings (anonymous allowed)
   - Users can only read their own user_profile and user_badges
   - Enable realtime on sightings table

5. Create supabase/migrations/003_seed_herrington.sql:
   - Insert Herrington park row using data from docs/parks/parks.json
   - Insert all 12 species from docs/species/herrington.json

6. Create packages/db/index.ts — a typed Supabase client:
   - Export createClient() using env variables from CLAUDE.md
   - Export typed Database interface (generated from schema)

7. When done: git add . && git commit -m "Sprint 1 [ARCHITECT]: initial schema, RLS, Herrington seed"
   Then: git push origin feature/sprint1-database
   Then: open a PR on GitHub and paste the URL here.

Verify by checking Supabase Studio — all tables should exist with the correct columns.

---

# ═══════════════════════════════════════════════
# TERMINAL 2 — DEVOPS
# ═══════════════════════════════════════════════

You are the DEVOPS agent for the Links with Nature project.

Start by reading CLAUDE.md in the project root. Then read .claude/agents/devops.md.

Today's task: Scaffold the complete project structure and get it live on Vercel.

Steps:
1. Create a git worktree:
   git worktree add ../lwn-devops feature/sprint1-scaffold

2. Work inside that folder: cd ../lwn-devops

3. Scaffold the Next.js 15 monorepo at the root. Use:
   npx create-next-app@latest apps/web --typescript --tailwind --eslint --app --src-dir=false --import-alias="@/*"

4. Set up the monorepo structure from CLAUDE.md:
   - apps/web (Next.js 15 main app — already created above)
   - apps/dashboard (empty Next.js 15 app for council dashboard — scaffold same way)
   - packages/db (TypeScript package — create package.json + tsconfig.json)
   - packages/ui (TypeScript package for shared components)
   - packages/map (TypeScript package for Mapbox utilities)
   - packages/spotter (TypeScript package for game logic)
   - packages/config (shared ESLint + TypeScript config)

5. Create root package.json as a pnpm workspace:
   {
     "name": "links-with-nature",
     "private": true,
     "workspaces": ["apps/*", "packages/*"]
   }

6. Install pnpm if not available: npm install -g pnpm
   Then: pnpm install

7. Create vercel.json at root:
   {
     "buildCommand": "cd apps/web && pnpm build",
     "outputDirectory": "apps/web/.next",
     "installCommand": "pnpm install"
   }

8. Create .github/workflows/ci.yml:
   - On every PR: run TypeScript check, ESLint, and Next.js build
   - Use pnpm

9. Create .gitignore covering: node_modules, .next, .env.local, .env, dist

10. Create .env.local.example (NOT .env.local) showing the variable names from CLAUDE.md

11. git add . && git commit -m "Sprint 1 [DEVOPS]: monorepo scaffold, CI workflow, Vercel config"
    git push origin feature/sprint1-scaffold
    Open PR and paste URL here.

Verify: PR should trigger the GitHub Actions CI workflow.

---

# ═══════════════════════════════════════════════
# TERMINAL 3 — DESIGNER
# ═══════════════════════════════════════════════

You are the DESIGNER agent for the Links with Nature project.

Start by reading CLAUDE.md in the project root. Then read .claude/agents/designer.md.

Today's task: Configure the design system and build the base layout shell.

Note: This depends on DEVOPS having scaffolded apps/web first.
If apps/web doesn't exist yet, wait 15 minutes and check again.
If it still doesn't exist, create it yourself: npx create-next-app@latest apps/web --typescript --tailwind --app

Steps:
1. Create a git worktree:
   git worktree add ../lwn-designer feature/sprint1-design

2. cd ../lwn-designer

3. Install shadcn/ui into apps/web:
   cd apps/web && npx shadcn@latest init
   Choose: TypeScript, default style, zinc base colour (we'll override), CSS variables yes

4. Configure Tailwind in apps/web/tailwind.config.ts with the coalfield palette from CLAUDE.md:
   - forest-deep: #0D3B1F
   - forest-mid: #1B5E20
   - forest-accent: #43A047
   - forest-light: #E8F5E9
   - coal-black: #1A1A1A
   - coal-mid: #333333
   - coal-soft: #666666
   - morning-gold: #E65100

5. Set dark mode as default in apps/web/app/layout.tsx:
   Add className="dark" to the <html> element

6. Build apps/web/app/layout.tsx:
   - Dark background (#1A1A1A)
   - Header: "Links with Nature" logo text + park name if URL has ?park=
   - Bottom nav bar (mobile): Map | Spotter | Field Guide | Leaderboard
   - Top nav (desktop): same items horizontally
   - Each nav item has an icon (use lucide-react) and label

7. Build apps/web/app/page.tsx — a simple landing page:
   - Full-screen dark background
   - Centred: Links with Nature logo text in forest-accent colour
   - Subtitle: "Discover the wildlife recovering on Sunderland's former coalfields"
   - "Explore Herrington Park" button linking to /explore?park=herrington
   - Map placeholder div (grey box, we'll replace with real map in Sprint 2)

8. Install required packages: lucide-react, gsap, zustand, react-map-gl, mapbox-gl

9. git add . && git commit -m "Sprint 1 [DESIGNER]: coalfield design system, base layout, landing page"
   git push origin feature/sprint1-design
   Open PR and paste URL here.

Verify: Vercel preview URL should show a dark-themed landing page with the green accent.
