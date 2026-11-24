# Lab 0 - Setup check (15 minutes)

**Goal:** everyone can sign in to GitHub, run Git, and use VS Code before we start.

> Work in **Git Bash** for every lab. In VS Code: `Terminal > New Terminal`, then pick **Git Bash** from the drop-down next to the `+`.
> To make it the default: `Ctrl+Shift+P` > *Terminal: Select Default Profile* > **Git Bash**.

## 1. Check the tools

```bash
git --version
code --version
```

Both should print a version number. If `code` is not found, open VS Code and run *Shell Command: Install 'code' command in PATH* (`Ctrl+Shift+P`).

Optional (used in some checks): `python --version`. You can do every lab without Python.

## 2. Tell Git who you are

Use the **same email** that is on your GitHub account (or your GitHub no-reply address).

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor "code --wait"
git config --global pull.rebase false
git config --global --list
```

## 3. Sign in to GitHub

1. In the browser, sign in at <https://github.com> with the account you will use today.
2. Open the shared workshop repository: <https://github.com/ccc-workshop/ccc-data-team-lab>.
   If you get a 404, you have not accepted the invitation yet - check your email or <https://github.com/notifications>.

## 4. Clone the workshop repository

1. In Windows File Explorer, choose where to keep your class work and create a folder named `ccc-workshop`. If you already have that folder, use it.
2. In VS Code, choose **File > Open Folder** and open that `ccc-workshop` folder.
3. Open a **new Git Bash terminal**. Run `pwd` and confirm the location ends in `/ccc-workshop`. Its earlier path can be different for every learner; spaces in the path are fine.
4. If `ccc-data-team-lab` was already cloned here, do not clone it again; open that repository folder and run `git status` instead. Otherwise, run:

```bash
git clone https://github.com/ccc-workshop/ccc-data-team-lab.git
cd ccc-data-team-lab
git status
```

The outer `ccc-workshop` folder is just a container, **not a Git repository**. Do not run `git init` there. Your shared clone is now in `ccc-workshop/ccc-data-team-lab`. Lab 4 will add `my-lab` beside it, and Lab 7 will add `mistakes-lab`. No instructor rehearsal folders are needed.

The first time you push or clone a private repo, **Git Credential Manager** opens a browser window. Choose *Sign in with your browser* and approve.

If your network uses a proxy, your instructor will give you the value for:

```bash
git config --global http.proxy http://PROXY_SERVER:PORT
```

## 5. Open the repo in VS Code

```bash
code -r .
```

This reopens the current repository in the VS Code window. If the command is unavailable, choose **File > Open Folder** and select `ccc-data-team-lab` inside your `ccc-workshop` folder.

Open a **new Git Bash terminal** in that window. Run `pwd` and `git status`; the location should end in `/ccc-workshop/ccc-data-team-lab`. For Labs 0-3, open this repository folder, not the parent `ccc-workshop` folder.

## Done when

- [ ] `git config --global --list` shows your name and email
- [ ] `git clone` worked and `git status` says *On branch main*
- [ ] The repo is open in VS Code with a Git Bash terminal
- [ ] `pwd` ends in `/ccc-workshop/ccc-data-team-lab`, wherever you chose to put the parent folder
