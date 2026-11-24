# Lab 5 - Automatic checks with GitHub Actions (45 minutes)

**Goal:** see a workflow stop a bad change before it reaches `main`, then fix it.

**Terminal folder:** `ccc-workshop/my-lab`. Keep `ccc-workshop` open in VS Code. Check `pwd` in your existing Git Bash terminal. If in the parent, run `cd my-lab`; if elsewhere, right-click `my-lab` in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop/my-lab`. Edit files under **my-lab** in Explorer, and use your learner repository in the browser.

## 1. Read the workflow

Open `.github/workflows/checks.yml` in VS Code and find:

- **on:** - when it runs (every pull request, pushes to `main`, and manually)
- **jobs > checks > runs-on:** - a fresh Ubuntu machine from GitHub
- **steps:** - check out the code, set up Python, run the SQL house rules, run the Python tests

Open `scripts/check_sql.py` and read the three house rules at the top.

## 2. Break a rule on purpose

Check that `git status` is clean before switching branches. Save the new SQL file with `Ctrl+S` before `git add`.

```bash
git status                            # confirm a clean working tree before changing branches
git switch main                       # check out local main
git pull                              # fetch and integrate the latest main from its upstream
git switch -c <your-handle>/top-counties   # -c creates a branch at this commit and switches to it
```

Create `sql/reports/top_counties.sql`:

```sql
SELECT *
FROM rpt.active_licenses
```

```bash
git add sql/reports/top_counties.sql       # stage this new saved file; commit -a would not include an untracked file
git commit -m "Add top counties report"    # save staged changes locally; -m supplies the message
git push -u origin <your-handle>/top-counties   # upload the branch; -u remembers its upstream for later push/pull
```

Open a pull request into `main`.

## 3. Watch it fail

1. On the PR, the check **Data checks / sql-and-python-checks** turns **red**.
2. **Details** > open the step **SQL house rules**. The log lists three problems: no `-- Purpose:` line, `SELECT *`, and no semicolon.
3. The **Merge** button is blocked because your ruleset requires the check.

## 4. Fix it

Replace the file contents with the following and **save**. `git commit -am` includes changes to already tracked files; it does not include new untracked files.

```sql
-- Purpose: Counties with the most active licenses.
SELECT
    county,
    COUNT(*) AS active_count
FROM rpt.active_licenses
GROUP BY county
ORDER BY active_count DESC;
```

```bash
git commit -am "Follow SQL house rules in top counties report"   # -a stages tracked-file edits; -m supplies the message
git push   # upload the fix to this branch's configured upstream; the PR updates automatically
```

The check runs again and turns **green**. **Merge pull request** > **Delete branch**.

## 5. Optional - run the same checks locally (needs Python)

```bash
python scripts/check_sql.py                      # run the SQL house-rule checker without executing SQL against a database
python -m unittest discover -s python/tests -v    # -m runs unittest as a module; discover finds tests; -s selects the folder; -v lists each test
```

## 6. Optional - add a status badge

Add this line near the top of `README.md` on a new branch and open a PR:

```markdown
![Data checks](https://github.com/ccc-workshop/<your-handle>-my-data-lab/actions/workflows/checks.yml/badge.svg)
```

## Done when

- [ ] You saw a red check block a merge
- [ ] You fixed it and merged with a green check
