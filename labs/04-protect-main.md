# Lab 4 - Your own copy, and protecting `main` (45 minutes)

**Goal:** make your own copy of the lab repo, then set rules so nobody (including you) can push straight to `main` or merge broken work.

From today you work in **your own copy in the `ccc-workshop` organization**. Each learner must have **Admin** access to their own repository so they can change settings.

**Starting terminal folder:** the parent `ccc-workshop`, **not** a repository inside it. Keep `ccc-workshop` open in VS Code. Run `pwd` in your existing Git Bash terminal. If at the root of `ccc-data-team-lab`, run `cd ..` once to move to the parent. If elsewhere, right-click the parent folder in Explorer > **Open in Integrated Terminal**. Confirm `pwd` ends in `/ccc-workshop` before step 2. This lab creates `my-lab` beside the shared repository.

## 1. Create an empty repository for your copy

> Do **not** use **Use this template** for these labs. GitHub templates copy files but not the original commit history, and their copied branches have unrelated histories. Lab 6 needs the twelve original practice commits.

1. On GitHub, click **+** > **New repository**.
2. Owner: **`ccc-workshop`**. Name: `<your-handle>-my-data-lab` (for example, `jpeterson0207-my-data-lab`). Visibility: **Public** (sample data only).
   > Rules on *private* repos need a paid GitHub plan. Public keeps the labs working on a free account.
3. Leave **Add a README file**, **Add .gitignore**, and **Choose a license** unset. The repository must be empty.
4. **Create repository**.
5. Ask the instructor to confirm you have **Admin** access to this repository. If you cannot create repositories in the organization, ask the instructor to create the empty repository and grant you Admin access.

## 2. Copy the three lab branches with their history

Clone the shared repo into a **new** folder, separate from your Day 1 clone. Replace `<your-handle>` in the destination repo URL with your actual handle; the owner stays `ccc-workshop`. The local folder stays `my-lab` so the remaining lab commands still work; it does not need to match the GitHub repo name.

Before running the commands, check your `ccc-workshop` folder in File Explorer. If `my-lab` already exists, stop and ask the instructor before reusing it; do not delete it or clone inside it.

```bash
git clone --branch main https://github.com/ccc-workshop/ccc-data-team-lab.git my-lab
```

Wait for the clone to succeed before continuing. Then run:

```bash
cd my-lab
pwd
git status
```

Confirm `pwd` ends in `/ccc-workshop/my-lab` and the working tree is clean. The following commands create local practice branches, replace the shared repository's remote with your own, and upload all three branches **to your learner repository**. Replace `<your-handle>` before running them:

```bash
git branch --no-track practice/merge-conflict origin/practice/merge-conflict
git branch --no-track bisect-practice origin/bisect-practice
git remote rename origin workshop
git remote add origin https://github.com/ccc-workshop/<your-handle>-my-data-lab.git
git remote -v
```

Check that **origin** points to `ccc-workshop/<your-handle>-my-data-lab`, not the shared repo. Only then push:

```bash
git push -u origin main practice/merge-conflict bisect-practice
```

If the push fails, stop and ask the instructor; do not remove `workshop` yet. After a successful push:

```bash
git remote remove workshop
git branch -a
git rev-list --count main..bisect-practice
```

You should see `remotes/origin/bisect-practice` and `remotes/origin/practice/merge-conflict`, and the commit count should be **12**. Your `origin` now points to your learner-specific repo in `ccc-workshop`; the shared repo is unchanged.

Stay in the same terminal, now at `ccc-workshop/my-lab`. **Do not reopen VS Code.** Expand **my-lab** in Explorer and edit files there for the rest of this lab, Labs 5-6, and Lab 8. The window stays on the parent `ccc-workshop`.

## 3. Run the checks once

1. In your copy on GitHub, open the **Actions** tab. If asked, click **I understand my workflows, go ahead and enable them**.
2. Select **Data checks** > **Run workflow** > branch `main` > **Run workflow**.
3. Wait for the green tick. (This registers the check name `sql-and-python-checks` so you can require it.)

## 4. Add a ruleset for `main`

1. Open your learner repository's **Settings** tab. In the left sidebar under **Code, planning, and automation**, click **Rulesets** (expand it if needed) and open the ruleset list. Choose **New ruleset** > **New branch ruleset**.
   > Some GitHub layouts show **Rules** > **Rulesets** instead. This is not a setting on the **General** page or in the organization's settings.
2. Name: `protect-main`. Enforcement status: **Active**.
3. **Target branches** > **Add target** > **Include default branch**.
4. Tick:
   - **Restrict deletions**
   - **Require a pull request before merging** - required approvals: `0` (use `1` if you have a review partner who is a collaborator)
   - **Require status checks to pass** > **Add checks** > type `sql-and-python-checks` and select it
   - **Block force pushes**
5. **Create**.

> Classic alternative: **Settings** > **Branches** > **Add classic branch protection rule** for `main` with the same options.

## 5. Prove it works - try to push to `main`

Check `pwd`, `git status`, and `git remote -v` first: you must be in **my-lab**, have a clean working tree, and have **origin** pointing to your learner repository. `>>` appends text to this repository's README. Replace `<Your Name>` with your name.

```bash
git switch main
echo "" >> README.md
echo "Maintained by <Your Name>." >> README.md
git commit -am "Add maintainer line"
git push
```

The push is **rejected** - the rules require a pull request. If it succeeds instead, stop and check the ruleset with the instructor. Otherwise, preserve the rejected commit on a branch:

```bash
git switch -c <your-handle>/maintainer-line   # the commit comes with you
git switch main
git status
```

Before the next commands, confirm the working tree is clean. The branch you just created preserves your commit. `reset --hard` moves local `main` back to `origin/main` and overwrites tracked files to match; do not run it if you have unsaved or uncommitted edits.

```bash
git reset --hard origin/main                   # put main back where GitHub has it
git switch <your-handle>/maintainer-line
git push -u origin <your-handle>/maintainer-line
```

Do not open the PR yet - we use this branch with CODEOWNERS next.

## 6. Add CODEOWNERS

```bash
mkdir -p .github
git mv CODEOWNERS.example .github/CODEOWNERS
```

`git mv` renames the tracked file and stages the rename. In Explorer, open **my-lab > .github > CODEOWNERS**, not the shared copy. Replace `@your-handle` with your GitHub handle (and `@teammate-handle` with a partner's, or delete it). Save with `Ctrl+S`, then:

```bash
git add .github/CODEOWNERS
git commit -m "Add CODEOWNERS"
git push
```

Open a pull request for `<your-handle>/maintainer-line`. On the PR you can see the code owners and the required check. When it is green, **Merge pull request** and **Delete branch**.

> With a partner you could also tick **Require review from Code Owners** in the ruleset. Leave it off when you work alone - you cannot approve your own PR.

## Done when

- [ ] Your own public copy exists with all branches
- [ ] A direct push to `main` is rejected
- [ ] `.github/CODEOWNERS` is on `main` through a PR with a green check
