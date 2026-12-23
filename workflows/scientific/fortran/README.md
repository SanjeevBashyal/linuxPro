# Fortran, MPI, and native debugging

Configure a debug build:

```bash
cmake -S . -B build-debug \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Debug
cmake --build build-debug
```

Debug an executable:

```bash
gdb --args ./build-debug/program arguments
```

Check memory access:

```bash
valgrind --leak-check=full --track-origins=yes ./program
```

Run four local MPI processes:

```bash
mpirun -np 4 ./mpi-program
```

On an HPC cluster, use the MPI implementation supplied through its module
system rather than assuming the local OpenMPI installation is compatible.

