# stride-workflow

Portable Stride workflow template for Claude Code projects. Drop into any project to get task orchestration with subagents.

## What's Included

- `stride/` — Skills and agent prompts for the full Stride lifecycle (create, enrich, claim, implement, review, complete)
- `.stride.md.template` — Project hooks template (build, test, lint commands)
- `.stride_auth.md.template` — API credentials template
- `CLAUDE.md.snippet` — Stride instructions to add to your project's CLAUDE.md
- `setup.sh` — One-command installer

## Quick Setup

```bash
# Clone this repo
git clone git@github.com:ocullis40/stride-workflow.git

# Run setup in your project
./stride-workflow/setup.sh /path/to/your-project
```

Or manually:

```bash
# Copy stride skills into your project
cp -r stride-workflow/stride /path/to/your-project/stride

# Copy and customize config files
cp stride-workflow/.stride.md.template /path/to/your-project/.stride.md
cp stride-workflow/.stride_auth.md.template /path/to/your-project/.stride_auth.md

# Add credentials to .gitignore
echo ".stride_auth.md" >> /path/to/your-project/.gitignore

# Add Stride section to your CLAUDE.md (see CLAUDE.md.snippet)
```

## After Setup

1. **Edit `.stride.md`** — replace the placeholder commands with your project's actual build, test, and lint commands
2. **Edit `.stride_auth.md`** — add your Stride API token (get it from stridelikeaboss.com)
3. **Add to CLAUDE.md** — copy the contents of `CLAUDE.md.snippet` into your project's CLAUDE.md
4. **Commit** — `git add stride/ .stride.md` (never commit `.stride_auth.md`)

## Workflow

Once set up, the Stride workflow is:

1. Create tasks on Stride (or via Claude with `/stride-creating-tasks`)
2. Move tasks to "Ready" on the Stride website
3. Claude claims a task → runs `before_doing` hooks → implements
4. Claude runs `after_doing` hooks (tests/lint) → `before_review` hooks (create PR)
5. Developer reviews the work
6. Repeat

## Updating

To update the skills/agents in an existing project, just re-copy the `stride/` directory:

```bash
cp -r stride-workflow/stride /path/to/your-project/stride
```
