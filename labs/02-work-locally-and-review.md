# Lab 2 - Work locally, push, and review (60 minutes)

**Goal:** the daily loop on your own machine - branch, edit, stage, commit, push - then a review with a **suggested change**.

**Terminal folder:** `ccc-workshop/ccc-data-team-lab`. Keep `ccc-workshop` open in VS Code. In your existing Git Bash terminal, run `pwd`; if already in this repository, stay there. If in the parent, run `cd ccc-data-team-lab`. If elsewhere, right-click `ccc-data-team-lab` in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop/ccc-data-team-lab`. Edit files under **ccc-data-team-lab** in Explorer, not another copy.

## 1. Get the latest `main`

Run `git status` first. Continue only with a clean working tree; ask the instructor about unexpected changes.

```bash
git status
git switch main
git pull
git log --oneline -5
```

You should see your team page commit from Lab 1.

## 2. Create a branch

```bash
git switch -c <your-handle>/by-type-and-county
git branch
```

## 3. Add a report query

Create `sql/reports/<your-handle>_by_type_and_county.sql` in VS Code:

```sql
-- Purpose: Active licenses by type and county.
SELECT
    license_type,
    county,
    COUNT(*) AS active_count
FROM rpt.active_licenses
GROUP BY license_type, county
ORDER BY license_type, county;
```

## 4. Stage and commit (the two-stage commit)

Save the new file with `Ctrl+S`. `git add` stages the saved file; `git diff --staged` shows what the commit will contain. Press `q` if the diff opens in a scrolling viewer.

```bash
git status                      # the file is untracked
git add sql/reports/<your-handle>_by_type_and_county.sql
git status                      # staged, ready to commit
git diff --staged               # exactly what will be committed
git commit -m "Add active licenses by type and county report"
```

Optional, if you have Python: `python scripts/check_sql.py`

## 5. Make a second small commit

Open your team page `docs/team/<your-handle>.md` and add a line:

```markdown
- My first local commit: Add active licenses by type and county report
```

```bash
git add docs/team/<your-handle>.md
git commit -m "Note my first local commit on my team page"
git log --oneline -3
```

## 6. Push and open a pull request

```bash
git push -u origin <your-handle>/by-type-and-county
```

Git prints a link - open it (or use **Compare & pull request** on GitHub). Request your neighbor as reviewer and create the PR.

## 7. Review with a suggested change

As the **reviewer** on your neighbor's PR:

1. **Files changed** > hover the `ORDER BY` line > blue **+**.
2. Click the **Add a suggestion** icon (the +/- document icon) and change the line to:
   `ORDER BY active_count DESC, license_type, county;`
3. **Start a review** > **Finish your review** > **Comment**.

As the **author**:

1. On your PR, find the suggestion > **Commit suggestion** > **Commit changes**.
2. Pull that commit down to your machine:

   ```bash
   git pull
   git log --oneline -3
   ```

3. Ask your reviewer to **Approve**, then **Merge pull request** and **Delete branch**.

## 8. Clean up locally

```bash
git switch main
git pull
git branch -d <your-handle>/by-type-and-county
git fetch --prune
```

## 9. Make history easy to read (aliases)

Aliases are optional shortcuts, not built-in Git commands. These `--global` aliases apply to all your repositories. `lg` is a shortcut for the graph-style log; `st` is a short status display. Skip the setup if you do not want them; every lab shows the full command too.

```bash
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.st "status -sb"
```

Use the full command **or** its shortcut, not both. The commented shortcut lines below require the aliases above; a line starting with `#` does not execute.

```bash
git log --oneline --graph --decorate --all -15
# Or, with the Lab 2 alias: git lg -15
git status -sb
# Or, with the Lab 2 alias: git st
```

## Done when

- [ ] Your report query is on `main` through a reviewed PR
- [ ] You committed a reviewer's suggestion and pulled it locally
- [ ] Your local branch is deleted and the graph-style log shows the merge
