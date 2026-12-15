# Contributing

UeX is an experimental project. Contributions should be small, reviewable and tested. Use a feature branch and a pull request describing the problem, changes, test environment and rollback.

- Prefer Bash for the Linux launcher and PowerShell for Windows integration.
- Use least privilege, quote paths, validate input and handle errors.
- Preserve existing user configuration and WSLg sockets.
- Never commit passwords, tokens, private logs or institutional data.
- Test repeat installation, startup, shutdown and coexistence with other WSL distributions.
- Document limitations and distinguish verified behavior from proposed functionality.
- Run bash -n and ShellCheck for shell changes where available; syntax checks do not replace real WSL2 testing.

Keep optional artwork separate from the core. Confirm redistribution rights before including assets. Contributions to the code are under the repository MIT license.
