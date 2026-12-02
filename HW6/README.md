# Homework — Geometry and Modules (Lecture 6)

Modular Fortran project demonstrating shared numeric kind parameters (`types`), reusable geometry and matrix procedures (`tools`), arithmetic operations (`mathfun`), and automated dependency-based compilation using a `Makefile`.

## Project Structure

* `types.f90` — Defines shared integer (`ikind`) and real (`rkind`) kind parameters across all modules.
* `tools.f90` — Provides matrix printing (`printmatrix`) and geometry functions (`carea` for circle area, `sarea` for square area).
* `mathfun.f90` — Provides arithmetic procedures (`add` function and `swap` subroutine) using imported kinds from `types`.
* `main.f90` — Main program coordinating procedure calls with test inputs `3` and `4`.
* `Makefile` — Build rules enforcing module compilation order (`types` → `tools` & `mathfun` → `main`) and cleanup (`clean`).

---

## Compilation & Execution Instructions

Build and run the project from the directory containing the source files and `Makefile`:

```bash
make clean
make
./demo
```

---

## Expected vs. Observed Test Results

|Test Case / Operation| Inputs| Expected Output| Observed Output| Status|
|Addition (add)| "3, 4"| 7| 7| PASSED|
|Swap (swap)| "x = 3, y = 4"| 4 and 3| 4 and 3| PASSED|
|Circle Area (carea)| r = 3.0| 9π≈28.274333882308138| 28.274333882308138| PASSED|
|Square Area (sarea)| side = 4.0| 16.0| 16.000000000000000| PASSED+|