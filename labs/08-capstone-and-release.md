# Lab 8 - Capstone: issue to release (40 minutes)

**Goal:** put the whole flow together in your own copy - issue, branch, commit, pull request, checks, merge - then tag and publish a release.

**Terminal folder:** back in `ccc-workshop/my-lab`, **not** Lab 7's `mistakes-lab`. Keep `ccc-workshop` open in VS Code. Check `pwd`: from `mistakes-lab`, run `cd ../my-lab`; from the parent, run `cd my-lab`; if already in `my-lab`, stay there. If elsewhere, right-click `my-lab` in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop/my-lab`. Edit files under **my-lab** and use your learner repository in the browser.

## 1. Tag the starting point

Check that `git status` is clean before switching branches. The tag commands publish a milestone to your learner repository; run them once. If `v1.0` already exists from a rehearsal, ask the instructor rather than deleting or moving it.

```bash
git status                              # confirm a clean working tree before switching branches
git switch main                         # check out local main, not the scratch repo's main
git pull                                # fetch and integrate the learner repo's latest main before tagging
git tag -a v1.0 -m "Workshop baseline"    # -a creates an annotated local tag at this commit; -m supplies its message
git push origin v1.0                     # publish this named tag to origin; creating a local tag alone does not upload it
git tag                                 # list local tags; does not create a tag without a name argument
```

## 2. Plan the work

1. **Issues** > **New issue**: `Add expiring soon by license type report`, label **enhancement**, assign yourself.
2. Optional: **Projects** tab > **New project** > **Board**, then add the issue and move it to **In Progress**.

## 3. Branch, build, commit

```bash
git switch -c <issue-number>-expiring-by-type   # -c creates and switches to a branch here; replace the placeholder with your issue number
```

Create `sql/reports/expiring_soon_by_type.sql`:

```sql
-- Purpose: Active licenses expiring in the next 60 days, by license type.
SELECT
    license_type,
    COUNT(*) AS expiring_count
FROM rpt.active_licenses
WHERE expires_date < DATEADD(day, 60, CAST(GETDATE() AS DATE))
GROUP BY license_type
ORDER BY expiring_count DESC;
```

```bash
git add sql/reports/expiring_soon_by_type.sql   # stage this new file's saved contents; save with Ctrl+S first
git commit -m "Add expiring soon by type report"   # create a local commit of staged changes; -m supplies the message
git push -u origin <issue-number>-expiring-by-type # upload the branch; -u remembers its upstream for later push/pull
```

## 4. Pull request, checks, merge

1. Open a pull request. Description: `Closes #<issue-number>`.
2. Wait for the green check. If you have a partner, ask for a review.
3. Use the merge drop-down and choose **Squash and merge** > **Confirm**. Delete the branch.
4. The issue closes automatically (and moves to **Done** on your board).

## 5. Publish a release

1. **Code** tab > **Releases** > **Draft a new release**.
2. **Choose a tag** > type `v1.1` > **Create new tag: v1.1 on publish**. Target: `main`.
3. **Generate release notes** - GitHub lists the PRs merged since `v1.0`.
4. **Publish release**.

```bash
git switch main          # leave the local feature branch; main is where the squash-merged work belongs
git pull --tags          # fetch all remote tags as well as branch updates, then integrate main's upstream
git tag                  # list local tags; confirm v1.0 and v1.1 are present
git log --oneline --graph --decorate --all -10   # compact graph with branch/tag labels across all refs; at most 10 commits
# Or, with the Lab 2 alias: git lg -10
```

## Done when

- [ ] `v1.0` and `v1.1` tags exist
- [ ] The v1.1 release lists your merged PRs
- [ ] Your issue is closed by the squash-merged PR
