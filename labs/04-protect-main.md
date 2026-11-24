# Lab 4 - Your own copy, and protecting `main` (45 minutes)

**Goal:** make your own copy of the lab repo, then set rules so nobody (including you) can push straight to `main` or merge broken work.

From today you work in **your own copy in the `ccc-workshop` organization**. Each learner must have **Admin** access to their own repository so they can change settings.

**Starting folder:** open `ccc-data-team-lab` inside your local `ccc-workshop` folder in VS Code, then open a **new Git Bash terminal**. Run `pwd` and `git status` to confirm you are at the shared repository's root. This lab creates `my-lab` beside it, not inside it.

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
cd ..
git clone --branch main https://github.com/ccc-workshop/ccc-data-team-lab.git my-lab
cd my-lab
git branch --no-track practice/merge-conflict origin/practice/merge-conflict
git branch --no-track bisect-practice origin/bisect-practice
git remote rename origin workshop
git remote add origin https://github.com/ccc-workshop/<your-handle>-my-data-lab.git
git push -u origin main practice/merge-conflict bisect-practice
git remote remove workshop
git branch -a
git rev-list --count main..bisect-practice
```

You should see `remotes/origin/bisect-practice` and `remotes/origin/practice/merge-conflict`, and the commit count should be **12**. Your `origin` now points to your learner-specific repo in `ccc-workshop`; the shared repo is unchanged.

The first `cd ..` moved from `ccc-data-team-lab` up to its parent, `ccc-workshop`. You are now in `ccc-workshop/my-lab`.

Switch VS Code to your new repository:

```bash
code -r .
```

Alternatively, use **File > Open Folder** and select `my-lab` inside `ccc-workshop`. Open a **new Git Bash terminal** and run `pwd` and `git status`; the location should end in `/ccc-workshop/my-lab`. Use this repository for the rest of this lab, Labs 5-6, and Lab 8.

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

```bash
git switch main
echo "" >> README.md
echo "Maintained by <Your Name>." >> README.md
git commit -am "Add maintainer line"
git push
```

The push is **rejected** - the rules require a pull request. Move the commit to a branch instead:

```bash
git switch -c <your-handle>/maintainer-line   # the commit comes with you
git switch main
git reset --hard origin/main                   # put main back where GitHub has it
git switch <your-handle>/maintainer-line
git push -u origin <your-handle>/maintainer-line
```

Do not open the PR yet - we use this branch with CODEOWNERS next.

## 6. Add CODEOWNERS

```bash
mkdir -p .github
git mv CODEOWNERS.example .github/CODEOWNERS
code .github/CODEOWNERS
```

Replace `@your-handle` with your GitHub handle (and `@teammate-handle` with a partner's, or delete it). Save, then:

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
