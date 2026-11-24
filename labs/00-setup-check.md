# Lab 0 - Setup check (15 minutes)

**Goal:** everyone can sign in to GitHub, run Git, and use VS Code before we start.

> Work in **Git Bash** for every lab. In VS Code: `Terminal > New Terminal`, then pick **Git Bash** from the drop-down next to the `+`.
> To make it the default: `Ctrl+Shift+P` > *Terminal: Select Default Profile* > **Git Bash**.

## 1. Check the tools

```bash
git --version    # print the installed Git version; does not change anything
code --version   # print the installed VS Code version; does not reopen the window
```

Both should print a version number. `code --version` only reports the version; it does not change the open folder. If `code` is not found on Windows, ask the instructor to help add VS Code to PATH (the Windows installer has an **Add to PATH** option), then open a new terminal.

Optional (used in some checks): `python --version`. You can do every lab without Python.

## 2. Tell Git who you are

Use the **same email** that is on your GitHub account (or your GitHub no-reply address).

These `--global` settings apply to all repositories for your Windows user, not just this workshop. If this is an existing development machine, review your settings first with `git config --global --list` and ask before replacing settings you need for other work. `core.editor` tells Git to open VS Code for commit messages and wait until you close the message's editor tab; it does not change your workspace folder.

```bash
git config --global user.name "Your Name"              # author name recorded in future commits
git config --global user.email "you@example.com"       # author email recorded in future commits
git config --global init.defaultBranch main           # name the first branch main in newly initialized repos
git config --global core.editor "code --wait"          # Git waits for you to close the message's editor tab
git config --global pull.rebase false                 # git pull integrates with merge, not rebase
git config --global --list                            # display this user's global Git settings
```

## 3. Sign in to GitHub

1. In the browser, sign in at <https://github.com> with the account you will use today.
2. Open the shared workshop repository: <https://github.com/ccc-workshop/ccc-data-team-lab>.
   If you get a 404, you have not accepted the invitation yet - check your email or <https://github.com/notifications>.

## 4. Clone the workshop repository

1. In Windows File Explorer, choose where to keep your class work and create a folder named `ccc-workshop`. If you already have that folder, use it.
2. In VS Code, choose **File > Open Folder** and open that `ccc-workshop` folder **only if it is not already open**. Save any work first; opening a different folder replaces the current window's workspace. Keep `ccc-workshop` open for the rest of the class.
3. Use your existing **Git Bash terminal**, or open one if needed. Run `pwd` and confirm the location ends in `/ccc-workshop`. If it does not, right-click the `ccc-workshop` folder in Explorer and choose **Open in Integrated Terminal**. Do not run the clone command until the terminal is in that parent folder.
4. If `ccc-data-team-lab` already exists, skip the clone command. Otherwise, run this command **once** and wait for it to finish successfully:

```bash
git clone https://github.com/ccc-workshop/ccc-data-team-lab.git   # download the repo and its history into ccc-data-team-lab
```

Then enter the repository in the **same terminal**:

```bash
cd ccc-data-team-lab   # move this terminal into the cloned repository
pwd                   # print the terminal's current directory
git status            # show the current branch and staged, unstaged, or untracked files
```

The outer `ccc-workshop` folder is just a container, **not a Git repository**. Do not run `git init` there. Your shared clone is now in `ccc-workshop/ccc-data-team-lab`. Lab 4 will add `my-lab` beside it, and Lab 7 will add `mistakes-lab`. No instructor rehearsal folders are needed.

The first time you push or clone a private repo, **Git Credential Manager** opens a browser window. Choose *Sign in with your browser* and approve.

If your network uses a proxy, your instructor will give you the value for:

```bash
git config --global http.proxy http://PROXY_SERVER:PORT   # only if instructed: route Git HTTP traffic through this proxy
```

## 5. Keep the workspace open and find your files

In VS Code Explorer, expand `ccc-data-team-lab` to see the repository files. **Do not reopen VS Code or change its open folder.** Your window stays on `ccc-workshop`, while your terminal is inside `ccc-data-team-lab`.

`pwd` should end in `/ccc-workshop/ccc-data-team-lab`, and `git status` should identify the branch. A message saying "not a git repository" usually means the terminal is still in the parent folder; check `pwd` rather than running `git init`.

See the [workspace and command guide](../README.md#your-workshop-folders) for navigation, placeholders, and exiting Git's scrolling viewer with `q`.

## Done when

- [ ] `git config --global --list` shows your name and email
- [ ] `git clone` worked and `git status` says *On branch main*
- [ ] VS Code stays open to `ccc-workshop`, with `ccc-data-team-lab` expanded in Explorer
- [ ] `pwd` ends in `/ccc-workshop/ccc-data-team-lab`, wherever you chose to put the parent folder
