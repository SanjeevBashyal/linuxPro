# Scientific workstation tools

From the folder that contains the main README, install only the groups you need.

```bash
bash workflows/scientific/climate-data/00-install.sh
bash workflows/scientific/geospatial/00-install.sh
bash workflows/scientific/fortran/00-install.sh
```

These are system utilities. Python project dependencies should normally live in
a uv, Pixi, or project-specific environment instead of the system Python.

| Folder | What you will find |
| --- | --- |
| [Climate data](climate-data/) | CDO, NCO, NetCDF, HDF5, ecCodes, and VisiData |
| [Geospatial](geospatial/) | GDAL and PROJ command-line tools |
| [NetCDF](netcdf/commands.sh) | Inspect and process NetCDF files |
| [Fortran](fortran/) | Compilers, MPI, debugger, profiler, and memory checker |
| [OpenFOAM](openfoam/commands.sh) | Load and check an existing OpenFOAM environment |
| [Quantum computing](quantum/setup.sh) | Create a Conda environment for simulations, with optional GPU package commands |

