# Development tools

Install the Ubuntu-packaged compiler, debugger, linting, and Git utilities:

```bash
bash workflows/development/install-development-tools.sh
```

Check existing user-level language managers without changing them:

```bash
bash workflows/development/verify-language-managers.sh
```

Use one environment manager per project:

- `uv` for primarily Python packages and applications.
- `Pixi` for scientific environments with compiled native dependencies.
- Miniforge/Conda only where an existing workflow requires it.

