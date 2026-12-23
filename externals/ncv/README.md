# NCV NetCDF viewer

Install NCV in the chosen Python environment, for example:

```bash
uv tool install ncv
```

Register the currently active `ncv` executable as the user's default NetCDF
viewer:

```bash
bash externals/ncv/10-file-association.sh
```

Verify:

```bash
xdg-mime query default application/x-netcdf
```

The desktop entry is installed under
`~/.local/share/applications/ncv.desktop`; no `sudo` is used.

