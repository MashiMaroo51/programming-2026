## Homework — Arrays, Vectors, and Matrices (Lecture 5)

Solutions for Lecture 5 assignments demonstrating dynamic array allocation (`allocatable`), assumed-shape array arguments (`dimension(:)` and `dimension(:,:)`), array sections, and runtime bounds checking.

### Compilation & Execution Instructions

Both programs are compiled with debugging symbols and runtime bounds checking enabled (`-g -fcheck=bounds`):

```bash
# Homework 1: Readings above the mean
gfortran -g -Wall -Wextra -fcheck=bounds above_mean.f90 -o above_mean
./above_mean

# Homework 2: Totals for a product table
gfortran -g -Wall -Wextra -fcheck=bounds product_totals.f90 -o product_totals
./product_totals