# Links with Nature — Starter Kit
## Drop this folder into your project. You're ready to build.

---

## What's In Here

| File/Folder | What It Is |
|-------------|-----------|
| `CLAUDE.md` | Master context — every agent reads this first |
| `.claude/agents/` | 6 agent definition files — one per specialist |
| `docs/species/herrington.json` | 12 species seed data for Herrington |
| `docs/parks/parks.json` | All 11 parks with coordinates and heritage notes |
| `docs/SPRINT1-DAY1-PROMPTS.md` | Exact prompts to paste into each terminal |

---

## Before You Start — Checklist

- [ ] Claude Code installed (`claude --version` returns a version number)
- [ ] GitHub repo created and connected to Vercel
- [ ] Supabase project created (West Europe region)
- [ ] Mapbox account created and `pk.` token saved
- [ ] All 4 environment variables added to Vercel dashboard
- [ ] VS Code open with this folder as the workspace

---

## Day 1 — How to Start

### Step 1: Open VS Code, open this folder
File → Open Folder → select this folder

### Step 2: Open 3 terminal panels inside VS Code
- Press Ctrl+` to open the first terminal
- Click the + button twice to get 3 terminals
- Or: Terminal menu → New Terminal (do this 3 times)

### Step 3: In all 3 terminals, navigate to this folder
```
cd path/to/links-with-nature
```

### Step 4: Start Claude Code in each terminal
```
claude
```

### Step 5: Paste the prompts
Open `docs/SPRINT1-DAY1-PROMPTS.md`.
Copy "TERMINAL 1" block into terminal 1, press Enter.
Copy "TERMINAL 2" block into terminal 2, press Enter.
Copy "TERMINAL 3" block into terminal 3, press Enter.

All 3 agents now running in parallel. Watch them build.

---

## Key Commands

| What you want | Command |
|---------------|---------|
| Start Claude Code | `claude` |
| Start with worktree (agent isolation) | `claude -w feature/branch-name` |
| Stop Claude Code | Press Escape |
| Exit Claude Code | `/exit` |
| See what files changed | `git status` |
| Push your changes | `git push` |

---

## The Worktree Pattern (for parallel agents)

Each agent works in an isolated copy of the project so they can't clash:

```
# Agent creates its own working copy:
git worktree add ../lwn-architect feature/sprint1-database

# Agent works in that isolated folder.
# When done and PR merged, clean up:
git worktree remove ../lwn-architect
```

You don't need to manage this yourself — the agents do it.
Just merge the PRs when they look good.

---

## When Something Goes Wrong

The agent has gone quiet → Press Escape, then type: `continue`
The agent seems stuck → Press Escape, then re-paste the task
Something looks wrong → Tell the agent: "That doesn't look right, [describe what you see]"
Start fresh → Press Escape, type `/exit`, then `claude` again

---

## Your Job (Not The Agents' Job)

✓ Review PRs on GitHub — open the Vercel preview URL on your phone
✓ Test on your actual phone (4G, not WiFi)
✓ Draw park boundary polygons in Mapbox Studio (Sprint 2)
✓ Approve species Field Guide copy before it goes live
✓ Show Rebecca Talbot the Phase 1 demo
✗ DO NOT write any code yourself
✗ DO NOT manually edit files — ask an agent to do it
