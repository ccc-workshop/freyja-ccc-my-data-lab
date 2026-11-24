# Lab 2 - Work locally, push, and review (60 minutes)

**Goal:** the daily loop on your own machine - branch, edit, stage, commit, push - then a review with a **suggested change**.

**Terminal folder:** `ccc-workshop/ccc-data-team-lab`. Keep `ccc-workshop` open in VS Code. In your existing Git Bash terminal, run `pwd`; if already in this repository, stay there. If in the parent, run `cd ccc-data-team-lab`. If elsewhere, right-click `ccc-data-team-lab` in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop/ccc-data-team-lab`. Edit files under **ccc-data-team-lab** in Explorer, not another copy.

## 1. Get the latest `main`

Run `git status` first. Continue only with a clean working tree; ask the instructor about unexpected changes.

```bash
git status              # inspect the current branch and uncommitted changes
git switch main         # check out main and update files to that branch
git pull                # fetch and integrate updates from main's configured upstream
git log --oneline -5     # one summary line per commit; -5 limits the display to 5 commits
```

You should see your team page commit from Lab 1.

## 2. Create a branch

```bash
git switch -c <your-handle>/by-type-and-county   # -c creates this branch at the current commit and switches to it
git branch                                    # list local branches; * marks the current branch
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
git status                      # the new file should be listed as untracked
git add sql/reports/<your-handle>_by_type_and_county.sql   # stage this saved file for the next commit
git status                      # confirm the file is staged, ready to commit
git diff --staged                # compare staged changes with the current commit; does not edit files
git commit -m "Add active licenses by type and county report"   # commit staged changes; -m supplies the message
```

Optional, if you have Python: `python scripts/check_sql.py`

## 5. Make a second small commit

Open your team page `docs/team/<your-handle>.md` and add a line:

```markdown
- My first local commit: Add active licenses by type and county report
```

```bash
git add docs/team/<your-handle>.md   # stage the saved edit to your team page
git commit -m "Note my first local commit on my team page"   # save staged changes in a new local commit
git log --oneline -3                # show at most 3 commits, one summary line per commit
```

## 6. Push and open a pull request

```bash
git push -u origin <your-handle>/by-type-and-county   # upload this branch to origin; -u remembers its upstream for later push/pull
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
   git pull              # bring the browser-created suggestion commit into this local branch
   git log --oneline -3   # show at most 3 commits so you can find that new commit
   ```

3. Ask your reviewer to **Approve**, then **Merge pull request** and **Delete branch**.

## 8. Clean up locally

```bash
git switch main                              # return to the local main branch
git pull                                     # update local main with the merged PR
git branch -d <your-handle>/by-type-and-county # delete the local branch; -d refuses if Git considers it unmerged
git fetch --prune                            # fetch updates and remove stale remote-tracking refs, not local branches
```

## 9. Make history easy to read (aliases)

Aliases are optional shortcuts, not built-in Git commands. These `--global` aliases apply to all your repositories. `lg` is a shortcut for the graph-style log; `st` is a short status display. Skip the setup if you do not want them; every lab shows the full command too.

```bash
git config --global alias.lg "log --oneline --graph --decorate --all"   # optional: define the lg shortcut for this user
git config --global alias.st "status -sb"                              # optional: define the st shortcut for this user
```

Use the full command **or** its shortcut, not both. The commented shortcut lines below require the aliases above; a line starting with `#` does not execute.

```bash
git log --oneline --graph --decorate --all -15   # compact rows, branch graph and labels, from all refs; at most 15 commits
# Or, with the Lab 2 alias: git lg -15
git status -sb   # -s gives short file status; -b includes branch/upstream information
# Or, with the Lab 2 alias: git st
```

## Done when

- [ ] Your report query is on `main` through a reviewed PR
- [ ] You committed a reviewer's suggestion and pulled it locally
- [ ] Your local branch is deleted and the graph-style log shows the merge
