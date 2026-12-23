# Git configuration

Apply defaults for the current user. This affects all your Git repositories.
It uses `main` for new repositories, prunes stale remote-tracking branches
when fetching, and allows pulls only when they can fast-forward.

```bash
bash configurations/git/configure-git.sh
```

Choose a name and email for your commits. Run these commands inside your Git
project after replacing the example values. With `--local`, the identity
applies only to that repository.

```bash
git config --local user.name "Your Name"
git config --local user.email "you@example.org"
```

For public GitHub commits, you can use the provided noreply address from
your GitHub email settings. Check the effective commit author before committing.

```bash
git var GIT_AUTHOR_IDENT
```

