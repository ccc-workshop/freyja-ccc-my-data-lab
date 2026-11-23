# Data Team Lab Repository

A practice repository for the **GitHub for Developers** workshop.
Everything in here is fictional sample data. No real license, business or person data belongs in this repo.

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
