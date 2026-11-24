# Lab 6 - Find and fix a bad change: diff, bisect, blame, revert (45 minutes)

**Scenario:** the dashboard team says the *active licenses* view started including **pending** licenses some time in the last two weeks. Twelve commits landed on the `bisect-practice` branch in that time. Which one broke it, who made it, and how do we undo it safely?

**Terminal folder:** `ccc-workshop/my-lab`. Keep `ccc-workshop` open in VS Code. Check `pwd` in your existing Git Bash terminal. If in the parent, run `cd my-lab`; if elsewhere, right-click `my-lab` in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop/my-lab` and `git status` is clean. Inspect files under **my-lab** in Explorer.

## 1. Confirm the problem

`sh` runs the provided check script in a shell. `BAD` and its nonzero exit status are expected here; they indicate the deliberate practice bug, not a setup failure.

```bash
git status                            # confirm the working tree is clean
git switch bisect-practice             # check out the branch containing the deliberate bug
sh scripts/check_active_view.sh        # run the checker in a shell; BAD is expected on this branch
git log --oneline main..bisect-practice # compact commit list; two dots means commits on bisect-practice that are not on main
```

The check prints `BAD`. On `main` it is fine:

```bash
git switch main                       # check out the known-good branch
sh scripts/check_active_view.sh        # run the same checker; expect GOOD
git switch bisect-practice             # return to the buggy branch before investigating
```

## 2. Look at what changed (diff)

```bash
git diff main...bisect-practice --stat   # three dots: compare the common ancestor to bisect-practice; --stat summarizes files/line counts
git diff main...bisect-practice -- sql/views/active_licenses.sql   # show that comparison's actual edits for one file; -- separates revisions from the path
```

(Three dots = only what changed on `bisect-practice` since it branched off `main`.)

You can see the bad line - but not *which* commit added it or *why*. With hundreds of commits, reading diffs does not scale. Enter `git bisect`.

## 3. Bisect by hand

```bash
git bisect start               # begin a search for the first commit that introduced a problem
git bisect bad                 # label the currently checked-out commit as failing
git bisect good main           # label main as passing; Git selects a commit between good and bad to test
```

Git temporarily checks out older commits, so files in **my-lab** may change and the terminal may show a detached HEAD. That is expected; do not edit files or switch branches during the search.

Test the selected commit:

```bash
sh scripts/check_active_view.sh   # test the commit Git selected; use its GOOD/BAD result for your next bisect answer
```

Then run **exactly one** command: `git bisect good` if it printed `GOOD`, or `git bisect bad` if it printed `BAD`. Do not run both.

Repeat until Git prints **`<sha> is the first bad commit`** (about 4 rounds for 12 commits). Note the sha, author and message.

```bash
git bisect reset               # end the search and restore the branch/commit checked out before bisect; not a git reset --hard command
```

## 4. Bisect automatically

Let Git run the check for you:

```bash
git bisect start bisect-practice main         # start with bisect-practice as BAD and main as GOOD, in that order
git bisect run sh scripts/check_active_view.sh # run the checker at each selected commit; exit 0 means good, exit 1 means bad here
git bisect reset                             # finish bisect and return to the branch/commit where you started
```

Same answer, no typing. Any script that exits `0` for good and `1` for bad works - a unit test, a SQL check, a row count.

## 5. Who changed that line, and why (blame)

```bash
git blame sql/views/active_licenses.sql   # annotate each line with the commit ID, author and date that last changed it
```

Find the line containing `PENDING`. The first value on that row is the commit ID (SHA) that last changed it; the author and date follow. It should match the first bad commit found by bisect.

Copy that commit ID and use it to inspect the commit:

```bash
git show <sha>   # inspect the chosen commit's message and patch; replace <sha> with its actual commit ID
```

Replace `<sha>` with your actual commit ID, without angle brackets. This shows the commit message and the changes made in that commit. Keep the ID for the revert in the next step.

The commit message says *Tidy active licenses view formatting* - but it changed behavior. That is why small, honest commits and reviews matter.

In VS Code you can also see blame inline: open the file and hover the line, or use the **Timeline** view in the Explorer.

## 6. Undo it safely (revert)

`git revert` adds a **new** commit that undoes the bad one. History is not rewritten, so it is safe on shared branches.

```bash
git revert <sha> --no-edit        # create a NEW commit undoing <sha>; --no-edit accepts the prepared message
sh scripts/check_active_view.sh   # test the current files; expect GOOD after the revert
git log --oneline --graph --decorate --all -5   # compact graph and branch labels across all refs; at most 5 commits
# Or, with the Lab 2 alias: git lg -5
```

## 7. Ship the fix through a pull request

```bash
git push -u origin bisect-practice   # upload the practice branch including the revert; -u remembers its upstream
```

Open a pull request from `bisect-practice` into `main`. The checks run, and when they are green, **Merge pull request**.

## Done when

- [ ] You found the first bad commit by hand and with `git bisect run`
- [ ] You used `git blame` to find who changed the line
- [ ] You reverted the commit and merged the fix through a PR
