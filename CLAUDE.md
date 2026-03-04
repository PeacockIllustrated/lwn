# CLAUDE.md — Links with Nature Digital Platform
# ════════════════════════════════════════════════════════════
# EVERY AGENT READS THIS BEFORE TOUCHING ANYTHING.
# This is the single source of truth for the entire project.
# ════════════════════════════════════════════════════════════

## WHAT THIS PROJECT IS
A Progressive Web App (PWA) for 11 greenspace parks across the former
Sunderland/Durham coalfield. QR codes on 316 physical signs link
visitors to a cinematic map, wildlife spotter game, and Field Guide.

Primary user:   Visitor scanning a QR code at a park entrance
Secondary user: Rebecca Talbot, Sunderland City Council (dashboard)
Client:         Michael's design agency — built for Sunderland City Council
Programme:      Links with Nature — 11 parks across former coalfield areas

## TECH STACK — DO NOT CHANGE THESE WITHOUT CREATING AN ADR IN docs/adr/
Framework:   Next.js 15 (App Router, TypeScript) — NO Pages Router
Map:         Mapbox GL JS via react-map-gl — NOT Leaflet, NOT Google Maps
Database:    Supabase (PostgreSQL) — all changes via SQL migrations only
UI:          Tailwind CSS + shadcn/ui — NO custom CSS files
State:       Zustand — NO Redux, NO React Context for app state
Hosting:     Vercel — every PR gets a preview URL automatically
PWA:         next-pwa / Workbox
Animations:  GSAP (map fly-in, badge unlocks)
Auth:        Supabase magic link (email only — no passwords)

## ENVIRONMENT VARIABLE NAMES
# Values live in Vercel dashboard — never hardcode them
NEXT_PUBLIC_MAPBOX_TOKEN          # Mapbox public token (starts with pk.)
NEXT_PUBLIC_SUPABASE_URL          # e.g. https://xxxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY     # Safe for browser
SUPABASE_SERVICE_ROLE_KEY         # SERVER SIDE ONLY — never in client code

## THE 11 PARKS — exact IDs, never misspell or change
herrington       # Herrington Country Park (Phase 1 prototype)
hetton-lyons     # Hetton Lyons Country Park
penshaw          # Penshaw Monument area
victoria-park    # Victoria Park
leazes-park      # Leazes Park
houghton-cut     # Houghton Cut
seaham-hall      # Seaham Hall Beach
rainton-meadows  # Rainton Meadows
moorsley         # Moorsley Banks
davison          # Davison Park
silksworth       # Silksworth Lake

## HERRINGTON PARK COORDINATES (Phase 1)
Centroid: 54.8690° N, 1.5068° W
Former use: Herrington Colliery

## CODING RULES — ALL AGENTS MUST FOLLOW
- TypeScript ONLY — no .js files, no 'any' types, no @ts-ignore
- All DB queries via the typed Supabase client in packages/db/
- Mobile-first: design for 375px width minimum
- Dark mode is the DEFAULT, not an option
- Every interactive element MUST have an aria-label (accessibility)
- All schema changes via SQL migrations in supabase/migrations/ only
- Error handling: every async function has try/catch
- No sensitive keys in client bundle (check with: grep -r SERVICE_ROLE apps/)
- Commit messages: "Sprint X: description of change"

## FILE OWNERSHIP — AGENTS STAY IN THEIR LANE
# Agent owns = only that agent writes to those paths
CARTOGRAPHER  → apps/web/components/map/**  packages/map/**
ARCHITECT     → supabase/**  packages/db/**
RANGER        → packages/spotter/**  apps/web/components/spotter/**  docs/species/**
DESIGNER      → packages/ui/**  apps/web/app/**  apps/web/components/ui/**
WARDEN        → apps/dashboard/**
DEVOPS        → .github/**  vercel.json  next.config.ts  public/manifest.json

# Any agent CAN READ any file — but only writes to their own area
# If you need something from another domain, write a comment and flag it

## CURRENT SPRINT
Sprint 1 — Foundation (Days 1–4)
Goal: repo scaffolded, database migrated, design system in place, Vercel live

## QR URL STRUCTURE
linkswithnature.co.uk/explore?park=herrington&sign=hw-042
# park = park ID from the list above
# sign = sign reference code from the signage schedule

## DONE CRITERIA FOR ANY TASK
A task is NOT done until:
1. Code is committed and pushed to the feature branch
2. PR is open and Vercel preview URL is working
3. The feature has been tested (describe how you tested it)
4. No TypeScript errors (run: npx tsc --noEmit)
