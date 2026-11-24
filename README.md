# Data Team Lab Repository

A practice repository for the **GitHub for Developers** workshop.
Everything in here is fictional sample data. No real license, business or person data belongs in this repo.

## Your workshop folders

Create a folder named `ccc-workshop` anywhere on your computer. It is just a
container, **not a Git repository**; do not run `git init` in it.

```text
ccc-workshop/
|-- ccc-data-team-lab/   Shared repository; cloned in Lab 0 for Labs 0-3
|-- my-lab/              Your own copy; created in Lab 4 for Labs 4-6 and 8
`-- mistakes-lab/        Local scratch repository; created in Lab 7
```

Only the first repository exists after Lab 0. Create the others when their labs
tell you to. No instructor rehearsal folders are needed.

Open the **specific repository folder** in VS Code, not the outer `ccc-workshop`
folder. Use **File > Open Folder**, then **Terminal > New Terminal** with the
**Git Bash** profile. Run `pwd` to check your location and `git status` to check
the repository before starting a lab. Commands assume you are at that
repository's root unless a step says otherwise.

The local folder `ccc-workshop` and the GitHub organization `ccc-workshop` share
a name but are different things. Your local `my-lab` folder connects to your
GitHub repository named `<your-handle>-my-data-lab`; the names do not need to match.

## What's in here

| Folder | What it holds |
| --- | --- |
| `sql/` | Table definitions, views and report queries |
| `python/` | A small Python helper that cleans the license extract, plus its tests |
| `data/sample/` | A tiny fictional CSV used by the tests |
| `docs/` | Data dictionary, refresh schedule and team pages |
| `scripts/` | Checks that run locally and in GitHub Actions |
| `labs/` | Step-by-step lab guides for the workshop |
| `.github/workflows/` | The automated checks that run on every pull request |

## How we work

1. Open or pick an **issue** for the change.
2. Create a **branch** from `main`.
3. Make small, focused **commits**.
4. Open a **pull request**, ask a teammate to review, and wait for the checks to pass.
5. **Merge**, then delete the branch.

## Lab branches and Day 2 copies

The prepared branches are `main`, `practice/merge-conflict` (Lab 3), and
`bisect-practice` (Lab 6, twelve commits with a deliberate bug in commit seven).
Keep the practice branches unchanged in the shared repository.

For Day 2, follow [Lab 4](labs/04-protect-main.md) to copy these branches into an
empty learner-specific repository in `ccc-workshop` with their history. Each
learner needs Admin access to their repository. Do not use **Use this template**:
it discards the history required by Lab 6.

## Run the checks yourself

```bash
python scripts/check_sql.py
python -m unittest discover -s python/tests -v
```

Both checks also run automatically in GitHub Actions on every pull request.
