# Contributing to CablePeek

## Welcome

Thank you for your interest in contributing to CablePeek! Bug fixes, documentation improvements, and feature contributions are welcome. If you have a larger change in mind, please open an issue to discuss it with the maintainer before you start implementing it.

## Prerequisites

To build and test CablePeek, you will need:

- Git and a GitHub account.
- An Apple Silicon Mac capable of building and running the application.
- Xcode Command Line Tools with the macOS 26 SDK available. The project build uses this SDK.

The app's minimum supported runtime is macOS 14. This is separate from the macOS 26 SDK required to build it: the SDK version does not mean that the finished app requires macOS 26 to run. The build targets Apple Silicon (`arm64`). The current project does not require third-party packages.

## Fork the repository

Open the [CablePeek repository](https://github.com/diegobruegger-prog/cablepeek) and select **Fork** near the top of the page. Create a fork under your GitHub account. You will make and push your changes to your fork, rather than trying to write directly to the original repository.

## Clone your fork

Replace `YOUR-USERNAME` with your GitHub username, then run:

```sh
git clone https://github.com/YOUR-USERNAME/cablepeek.git
cd cablepeek
```

`git clone` downloads your fork to your computer. `cd` changes into the new local repository.

## Configure the upstream remote

Add the original repository as an `upstream` remote so you can fetch its latest changes and keep your fork current:

```sh
git remote add upstream https://github.com/diegobruegger-prog/cablepeek.git
git remote -v
```

The `origin` remote points to your fork, where you will push your work. The `upstream` remote points to the original CablePeek repository, where the project's changes are maintained.

## Create a new branch

Start from the latest `main` branch and create a separate branch for your contribution:

```sh
git switch main
git pull upstream main
git switch -c docs/improve-contributing-guide
```

Keeping your work on a branch leaves `main` available for syncing with the original repository and makes your contribution easier to review. Choose a name that describes the work:

- `docs/...` for documentation changes, such as `docs/improve-contributing-guide`.
- `fix/...` for bug fixes, such as `fix/usb-speed-display`.
- `feature/...` for new features, such as `feature/copy-diagnostics`.

## Make changes

Find the relevant files in the repository and make the smallest focused change that addresses the issue. Keep pull requests small and easy to review. For larger ideas, open an issue first so the approach can be discussed before implementation.

For user-facing text, provide both German and English using the existing `L(de, en)` localization function. Keep CablePeek's privacy and safety principles intact: it reads port and device information (including drive names) and pointer position, but does not open user files. Its only network use is the automatic updater's request to GitHub; no information about your Mac is sent. Ejecting must remain an explicit user action and must never force-eject a drive.

## Build and test

Build the app and open it with the project's build workflow:

```sh
./build.sh
open CablePeek.app
```

The build script compiles the Swift sources into `CablePeek.app` and ad hoc signs the app. No automated test command is provided in the repository, so build the app and manually check the behavior relevant to your change.

For changes that could affect detected hardware or diagnostic output, capture the output before and after the change and compare it:

```sh
CablePeek.app/Contents/MacOS/CablePeek --dump
```

The diagnostic output includes drive names. Review it before sharing and remove or redact names you do not want to disclose. Test with actual supported hardware where possible. In your pull request, state your Mac model and macOS version, and clearly identify anything you could not test.

## Commit changes

Review your work, stage the intended files, and commit with a short message that describes the change:

```sh
git status
git add .
git commit -m "docs: improve contribution guidelines"
```

Check `git status` before staging so you know which files will be included. Commit messages should briefly describe what the commit changes.

## Push changes

Push your branch to your fork. Replace the example branch with the name of the branch you actually created:

```sh
git push -u origin docs/improve-contributing-guide
```

The `-u` option sets the fork branch as the default destination for future pushes from this local branch.

## Open a pull request

After pushing your branch:

1. Visit your fork on GitHub.
2. Select **Compare & pull request** for the branch you pushed.
3. Set the base repository to `diegobruegger-prog/cablepeek`.
4. Set the base branch to `main`.
5. Set the compare branch to your contribution branch.
6. Write a descriptive title and explain your changes.
7. Submit the pull request.

A useful description says what changed and why, how you tested it, and any limitations or parts you could not test. For visual changes, include screenshots or a screencast when practical. Include the Mac model and macOS version used for testing. If you have not tested on actual hardware, say so clearly.

## Keep your fork updated

When the original repository has changes you want to bring into your fork's `main` branch, synchronize it with `upstream`:

```sh
git switch main
git fetch upstream
git merge upstream/main
git push origin main
```

This is useful before starting another contribution or when you need the latest project changes. It fetches the original repository's updates, merges them into your local `main`, and pushes the updated branch to your fork.

## Project-specific guidelines

- Keep changes focused and discuss larger ideas in an issue before implementation.
- Keep applicable user-facing text in German and English using `L(de, en)`.
- For relevant changes, compare `CablePeek.app/Contents/MacOS/CablePeek --dump` before and after implementation.
- Preserve the app's privacy and safety principles: do not open user files, add network access beyond the updater, or force-eject drives.
- Be transparent about testing: include your Mac model and macOS version, and disclose anything you could not test.

Thank you for helping improve CablePeek!
