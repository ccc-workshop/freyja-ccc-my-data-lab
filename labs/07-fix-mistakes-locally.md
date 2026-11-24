# Lab 7 - Fix everyday mistakes: amend, reset, reflog, cherry-pick, stash (60 minutes)

**Goal:** fix common local mistakes and park unfinished work in a scratch repository, without changing anything on GitHub.

> Rule of thumb: use **amend** and commit-moving **reset** only on commits you have **not pushed**. For pushed commits, use **revert** (Lab 6).
>
> This lab stays in `mistakes-lab` and never pushes to GitHub. Some commands intentionally discard scratch work. Do not run them in your real project.

## 0. Make a scratch repo

**Starting terminal folder:** the parent `ccc-workshop`. Keep that folder open in VS Code. Run `pwd` in your existing Git Bash terminal. If at the root of `my-lab`, run `cd ..` once to move to the parent. If elsewhere, right-click the parent `ccc-workshop` folder in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop` before continuing.

Create `mistakes-lab` **beside** `my-lab`, not inside it. If `mistakes-lab` already exists, stop and ask the instructor before reusing it; do not delete it or continue the setup in an old repository.

```bash
mkdir mistakes-lab && cd mistakes-lab
pwd
```

`mkdir` creates the directory; `&&` runs `cd` only if creation succeeded. If creation fails, **stop here**. Before running `git init`, confirm `pwd` ends in `/ccc-workshop/mistakes-lab`, not just `/ccc-workshop`. `git init` creates a repository in the terminal's current folder.

```bash
git init
echo "-- Purpose: Licenses by status." > by_status.sql
git add by_status.sql
git commit -m "Add by status qeury"
```

Keep using this terminal; **do not reopen VS Code or change the window's folder**. Expand **mistakes-lab** in Explorer to inspect its files. All remaining commands in this lab run in `ccc-workshop/mistakes-lab`. This local-only repository needs no GitHub remote.

## 1. Typo in the last commit message - amend

The setup commit deliberately says `qeury`. Fix that message without adding another commit:

```bash
git commit --amend -m "Add by status query"
git log --oneline
```

You still have one commit, but its message and commit ID have changed. Only amend a commit you have not pushed.

## 2. Forgot a file in the last commit - amend again

Create and stage a notes file, then include it in that same commit:

```bash
echo "# Notes" > notes.md
git add notes.md
git commit --amend --no-edit
git show --stat HEAD           # both files are in the one commit
```

`--no-edit` keeps the commit message. `HEAD` means the commit you currently have checked out, normally the latest commit on your branch.

## 3. Forgot to create a branch

Imagine you made two commits on `main` that should have been on a feature branch. Create those two commits now:

```bash
printf 'SELECT status, COUNT(*) AS n\n' >> by_status.sql
git commit -am "Start status query"
printf 'FROM stg.licenses\nGROUP BY status;\n' >> by_status.sql
git commit -am "Finish status query"
git log --oneline --graph --decorate --all
# Or, with the Lab 2 alias: git lg
```

Keep those commits on a new branch, then move `main` back to where you started. Run `git status` first; it should say the working tree is clean. `HEAD~2` means two commits before your current commit.

```bash
git status
git branch feature/status-report   # a branch label on your work
git reset --hard HEAD~2            # move main back two commits
git log --oneline --graph --decorate --all   # main is back; the feature branch has the work
# Or, with the Lab 2 alias: git lg
git switch feature/status-report
```

Your report work is now on `feature/status-report`; `main` no longer includes those two commits. Creating the branch **before** resetting kept the work reachable.

## 4. Reset: soft, mixed, hard

Stay on `feature/status-report`. Try each mode against the last report commit, which added the `FROM` and `GROUP BY` lines.

| Mode | Commit | Staging area | Files on disk |
| --- | --- | --- | --- |
| `--soft` | Undo the last commit | Keep its changes staged | Keep the edits |
| `--mixed` (default) | Undo the last commit | Leave its changes unstaged | Keep the edits |
| `--hard` | Undo the last commit | Match the earlier commit | Discard changes to tracked files since that commit |

First, undo the commit but keep the work staged, then commit it again:

```bash
git reset --soft HEAD~1    # undo the last commit, keep changes STAGED
git status
git commit -m "Finish status query"
```

Next, undo the commit and keep the work unstaged, then stage and commit it again:

```bash
git reset HEAD~1           # --mixed (default): undo, keep changes UNSTAGED
git status
git add -A
git commit -m "Finish status query"
```

Finally, deliberately discard the last commit's file changes in this scratch repository:

> **Warning:** `--hard` also discards uncommitted changes to tracked files. Reflog can help recover commits, but it is not a backup for unsaved or uncommitted edits. Confirm you are in `mistakes-lab` and have a clean working tree before continuing.

```bash
pwd
git status
git reset --hard HEAD~1    # undo AND throw the changes away - careful!
git log --oneline
cat by_status.sql          # the FROM / GROUP BY lines are gone
```

## 5. Rescue it with the reflog

The reflog records where `HEAD` has been in this local repository. Find the entry with the commit message **Finish status query**, just before the hard reset:

```bash
git reflog -6
```

Copy the commit ID at the start of that row. Replace `<saved-commit-id>` below with that actual ID, without the angle brackets:

```bash
git reset --hard <saved-commit-id>
cat by_status.sql          # the lines are back
git log --oneline
```

The `FROM` and `GROUP BY` lines are back. You recovered committed work, not an uncommitted edit. Reflog is local and temporary; it is not a replacement for pushing work you want to share or back up.

## 6. Copy one commit to another branch - cherry-pick

Copy only the **Start status query** commit to `main`, without bringing across the later **Finish status query** commit.

```bash
git log --oneline feature/status-report   # copy the sha of "Start status query"
```

Replace `<sha-of-start-status-query>` below with that commit ID, without angle brackets:

```bash
git switch main
echo "Owner: data team" >> notes.md
git commit -am "Add owner to notes"      # main has moved on since the branch was made
git cherry-pick <sha-of-start-status-query>
git log --oneline --graph --decorate --all   # same change, new commit (new sha) on main
# Or, with the Lab 2 alias: git lg
```

`main` now has the `SELECT` line but not the `FROM` and `GROUP BY` lines. Cherry-pick copied one commit's change; it did not merge the whole feature branch.

## 7. Park unfinished work - stash

Stay on `main`. Imagine you need to switch branches, but your notes are not ready to commit. Stash puts those edits aside so you can switch with a clean working tree.

```bash
echo "-- work in progress" >> notes.md
git status
git stash push -m "Unfinished notes"   # park the tracked-file edits
git status
git stash list
git switch feature/status-report
git status
git switch main
git stash pop              # bring the change back
git status
```

Your unfinished line is back in `notes.md`. After a successful `pop`, the stash entry is removed. If applying a stash causes a conflict, stop and resolve it; Git keeps the stash entry when `pop` fails.

By default, stash includes edits to tracked files, not new untracked files. Use `git stash push -u -m "Unfinished work"` when you also need to include new, untracked files. Ignored files are not included by `-u`. Stashes stay on your machine; pushing a branch does not upload them.

To finish this exercise, deliberately discard the returned scratch edit:

```bash
git restore notes.md
git status
```

## Done when

- [ ] You amended a message and a forgotten file
- [ ] You moved commits from `main` to a branch
- [ ] You lost a commit with `reset --hard` and got it back with the reflog
- [ ] You copied one commit with cherry-pick without merging the whole branch
- [ ] You stashed unfinished edits, switched branches, and brought the edits back
