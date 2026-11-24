# Lab 7 - Fix everyday mistakes: amend, reset, reflog, cherry-pick, stash (60 minutes)

**Goal:** fix common local mistakes and park unfinished work in a scratch repository, without changing anything on GitHub.

> Rule of thumb: use **amend** and commit-moving **reset** only on commits you have **not pushed**. For pushed commits, use **revert** (Lab 6).
>
> This lab stays in `mistakes-lab` and never pushes to GitHub. Some commands intentionally discard scratch work. Do not run them in your real project.

## 0. Make a scratch repo

**Starting terminal folder:** the parent `ccc-workshop`. Keep that folder open in VS Code. Run `pwd` in your existing Git Bash terminal. If at the root of `my-lab`, run `cd ..` once to move to the parent. If elsewhere, right-click the parent `ccc-workshop` folder in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop` before continuing.

Create `mistakes-lab` **beside** `my-lab`, not inside it. If `mistakes-lab` already exists, stop and ask the instructor before reusing it; do not delete it or continue the setup in an old repository.

```bash
mkdir mistakes-lab && cd mistakes-lab   # create the folder; && enters it only if creation succeeded
pwd                                    # print the location; confirm /ccc-workshop/mistakes-lab before git init
```

`mkdir` creates the directory; `&&` runs `cd` only if creation succeeded. If creation fails, **stop here**. Before running `git init`, confirm `pwd` ends in `/ccc-workshop/mistakes-lab`, not just `/ccc-workshop`. `git init` creates a repository in the terminal's current folder.

```bash
git init                                             # create a .git history folder in this scratch directory; nothing goes to GitHub
echo "-- Purpose: Licenses by status." > by_status.sql # > creates or OVERWRITES this scratch SQL file
git add by_status.sql                                # stage the file's saved contents
git commit -m "Add by status qeury"                    # save the first commit; -m supplies the deliberately misspelled message
```

Keep using this terminal; **do not reopen VS Code or change the window's folder**. Expand **mistakes-lab** in Explorer to inspect its files. All remaining commands in this lab run in `ccc-workshop/mistakes-lab`. This local-only repository needs no GitHub remote.

## 1. Typo in the last commit message - amend

The setup commit deliberately says `qeury`. Fix that message without adding another commit:

```bash
git commit --amend -m "Add by status query"   # replace the latest commit; -m supplies its corrected message
git log --oneline                            # show commit IDs and messages, one compact line per commit
```

You still have one commit, but its message and commit ID have changed. Only amend a commit you have not pushed.

## 2. Forgot a file in the last commit - amend again

Create and stage a notes file, then include it in that same commit:

```bash
echo "# Notes" > notes.md       # create or OVERWRITE the scratch notes file with a Markdown heading
git add notes.md               # stage the new file so amend can include it
git commit --amend --no-edit    # replace the latest commit with staged content added; keep its message
git show --stat HEAD           # HEAD is the current commit; --stat shows its file/line-count summary, not the full patch
```

`--no-edit` keeps the commit message. `HEAD` means the commit you currently have checked out, normally the latest commit on your branch.

## 3. Forgot to create a branch

Imagine you made two commits on `main` that should have been on a feature branch. Create those two commits now:

```bash
printf 'SELECT status, COUNT(*) AS n\n' >> by_status.sql   # append the SELECT line; \n writes a newline
git commit -am "Start status query"                      # -a stages tracked-file edits; -m supplies the message
printf 'FROM stg.licenses\nGROUP BY status;\n' >> by_status.sql   # append two lines; each \n starts a new line
git commit -am "Finish status query"                     # commit the new tracked-file edits
git log --oneline --graph --decorate --all                # compact rows, branch graph and labels, across all refs; no numeric limit
# Or, with the Lab 2 alias: git lg
```

Keep those commits on a new branch, then move `main` back to where you started. Run `git status` first; it should say the working tree is clean. `HEAD~2` means two commits before your current commit.

```bash
git status                        # confirm no uncommitted changes would be discarded
git branch feature/status-report  # create a branch at the current commit WITHOUT switching to it
git reset --hard HEAD~2            # HEAD~2 is two first-parent steps back; move main there and overwrite tracked files to match
git log --oneline --graph --decorate --all   # compact graph and labels across all refs; main moved back, feature branch kept the work
# Or, with the Lab 2 alias: git lg
git switch feature/status-report  # check out the preserved report branch and restore its version of the files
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
git reset --soft HEAD~1    # HEAD~1 is the current commit's first parent; move back one commit but keep staging and files
git status                # the undone commit's changes should still be STAGED
git commit -m "Finish status query"   # create a commit again from those staged changes
```

Next, undo the commit and keep the work unstaged, then stage and commit it again:

```bash
git reset HEAD~1           # move back one first-parent step; default --mixed resets staging but keeps file edits UNSTAGED
git status                 # the undone commit's changes should be modified, not staged
git add -A                 # stage ALL additions, edits and deletions in this scratch repository
git commit -m "Finish status query"   # commit those staged changes again
```

Finally, deliberately discard the last commit's file changes in this scratch repository:

> **Warning:** `--hard` also discards uncommitted changes to tracked files. Reflog can help recover commits, but it is not a backup for unsaved or uncommitted edits. Confirm you are in `mistakes-lab` and have a clean working tree before continuing.

```bash
pwd                       # confirm this terminal is in mistakes-lab, not your working repository
git status                # confirm a clean working tree before the destructive reset
git reset --hard HEAD~1    # move back one first-parent step AND overwrite tracked files; uncommitted tracked edits would be lost
git log --oneline          # show the remaining commits on this branch, one line per commit
cat by_status.sql          # print the file; the FROM / GROUP BY lines should now be gone
```

## 5. Rescue it with the reflog

The reflog records where `HEAD` has been in this local repository. Find the entry with the commit message **Finish status query**, just before the hard reset:

```bash
git reflog -6   # display the 6 most recent local HEAD movements, not 6 commits of branch history; does not change anything
```

Copy the commit ID at the start of that row. Replace `<saved-commit-id>` below with that actual ID, without the angle brackets:

```bash
git reset --hard <saved-commit-id>   # move this branch to the recovered commit ID and overwrite tracked files to match it
cat by_status.sql                   # print the file to confirm the missing lines are back
git log --oneline                   # show the restored branch history, one line per commit
```

The `FROM` and `GROUP BY` lines are back. You recovered committed work, not an uncommitted edit. Reflog is local and temporary; it is not a replacement for pushing work you want to share or back up.

## 6. Copy one commit to another branch - cherry-pick

Copy only the **Start status query** commit to `main`, without bringing across the later **Finish status query** commit.

```bash
git log --oneline feature/status-report   # list commits reachable from that branch without switching to it; copy the ID for "Start status query"
```

Replace `<sha-of-start-status-query>` below with that commit ID, without angle brackets:

```bash
git switch main                         # return to main, where the report commits were removed in step 3
echo "Owner: data team" >> notes.md      # append an unrelated notes edit on main
git commit -am "Add owner to notes"      # commit tracked-file edits with this message; main now has its own new commit
git cherry-pick <sha-of-start-status-query>   # apply that ONE commit's change here and create a new commit on main
git log --oneline --graph --decorate --all   # compact graph and labels across all refs; the copied change has a new commit ID
# Or, with the Lab 2 alias: git lg
```

`main` now has the `SELECT` line but not the `FROM` and `GROUP BY` lines. Cherry-pick copied one commit's change; it did not merge the whole feature branch.

## 7. Park unfinished work - stash

Stay on `main`. Imagine you need to switch branches, but your notes are not ready to commit. Stash puts those edits aside so you can switch with a clean working tree.

```bash
echo "-- work in progress" >> notes.md   # append an unfinished edit without committing it
git status                              # see notes.md listed as modified
git stash push -m "Unfinished notes"     # save tracked-file edits in a local stash; -m labels it; clean those edits from files
git status                              # confirm the working tree is clean after stashing
git stash list                          # list saved stashes; stash@{0} is the most recently created entry
git switch feature/status-report        # switch branches while the unfinished edit is parked
git status                              # confirm the parked edit did not follow you to this branch
git switch main                         # return to the branch where you started the unfinished notes
git stash pop                           # apply the most recent stash; remove its entry only if application succeeds
git status                              # the unfinished edit should be back as an uncommitted change
```

Your unfinished line is back in `notes.md`. After a successful `pop`, the stash entry is removed. If applying a stash causes a conflict, stop and resolve it; Git keeps the stash entry when `pop` fails.

By default, stash includes edits to tracked files, not new untracked files. Use `git stash push -u -m "Unfinished work"` when you also need to include new, untracked files. Ignored files are not included by `-u`. Stashes stay on your machine; pushing a branch does not upload them.

To finish this exercise, deliberately discard the returned scratch edit:

```bash
git restore notes.md   # discard UNSTAGED edits in this tracked file, restoring it from the staging area; no new commit
git status             # confirm the scratch working tree is clean again
```

## Done when

- [ ] You amended a message and a forgotten file
- [ ] You moved commits from `main` to a branch
- [ ] You lost a commit with `reset --hard` and got it back with the reflog
- [ ] You copied one commit with cherry-pick without merging the whole branch
- [ ] You stashed unfinished edits, switched branches, and brought the edits back
