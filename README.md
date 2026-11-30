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

Today is Nov 30th
Only the first repository exists after Lab 0. Create the others when their labs
tell you to. No instructor rehearsal folders are needed.

Keep the outer **`ccc-workshop` folder open in VS Code** for the whole class.
Expand the appropriate child folder in Explorer to edit its files. The folder
open in VS Code and the terminal's current directory are separate: `cd` changes
only the terminal location, not the VS Code window.

Each lab identifies its **terminal folder**. To start a terminal there, right-click
that folder in VS Code Explorer and choose **Open in Integrated Terminal**.
Use **Git Bash**, not PowerShell; Lab 0 explains how to set the default profile.
You can also keep using an existing Git Bash terminal:

| Current terminal location | Desired location | Command |
| --- | --- | --- |
| `ccc-workshop` | Shared repo | `cd ccc-data-team-lab` |
| `ccc-workshop` | Your copy | `cd my-lab` |
| Any of the three repo roots | Parent `ccc-workshop` | `cd ..` |
| `my-lab` | Scratch repo | `cd ../mistakes-lab` |
| `mistakes-lab` | Your copy | `cd ../my-lab` |

Run `pwd` first; do not assume a reused or new terminal starts in the right place.
`pwd` prints the current directory; `cd ..` moves up exactly one level. If you
are elsewhere or unsure, use Explorer's **Open in Integrated Terminal** rather
than guessing how many levels to move. Paths containing spaces must be quoted
when typed after `cd`.

Once inside the intended repository, run `git status`. Before switching branches
or starting another exercise, save your files and check for a clean working tree.
If there are unexpected changes, stop and ask the instructor; do not discard them
just to continue. When multiple repositories appear in VS Code Source Control,
select the intended repository; terminal Git commands use the terminal directory.

File paths in the guides are relative to the lab's repository. For example,
Lab 5's `README.md` means `my-lab/README.md` in Explorer, not the shared copy.
Save edits with `Ctrl+S` before staging or running checks.

### Reading the commands

- Replace placeholders such as `<your-handle>` and `<sha>` with actual values,
  without angle brackets. They are not literal command text.
- Run commands in order and read the output. Stop on an unexpected error.
  Some labs deliberately produce an error; those steps say what to expect.
- A `#` in a Bash command starts an explanatory comment. `>` overwrites a file;
  `>>` appends to it. Only use the provided file-writing commands in the stated lab.
- Full commands work without shortcuts. Where a Lab 2 alias is available, a
  second, commented line shows the equivalent shortcut. Use either form, not both.
  If Git says `lg` or `st` is not a command, use the full command shown above it.
- `git log`, `git diff`, or `git show` may open a scrolling viewer. Press `q`
  to return to the prompt.
- A number after a display command limits its output: `git log -5` shows at most
  five commits; `git reflog -6` shows at most six recorded local HEAD movements.
  Neither command moves a branch or undoes work.
- `HEAD` names your currently checked-out commit. `HEAD~1` means its first parent;
  `HEAD~2` follows that first-parent link twice. These are commit locations, not
  display limits. `git reset --hard HEAD~1` changes history and files; it is not
  a request to show one entry.
- `origin` is a remote's local nickname. `origin/main` is your last fetched
  remote-tracking snapshot of its main branch, not a live view of GitHub.
- Do not run `code -r .` during these labs: `.` means the terminal's current
  folder, and `-r` reuses the current VS Code window, replacing its open folder
  and potentially interrupting terminals. No lab needs you to reopen VS Code.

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

Run these from a repository root, not from the outer `ccc-workshop` folder:

```bash
python scripts/check_sql.py                      # run the SQL house-rule checker without connecting to a database
python -m unittest discover -s python/tests -v    # run unittest as a module; find tests in python/tests and list each test verbosely
```

Both checks also run automatically in GitHub Actions on every pull request.
