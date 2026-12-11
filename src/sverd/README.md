# Sverd variants (pilot)

Eight kernels of the suite written in [Sverd](https://github.com/comuafr/sverd),
as the variant `Sverd_Seq`: `Stream_ADD`, `Stream_COPY`, `Stream_MUL`,
`Stream_TRIAD`, `Basic_DAXPY`, `Basic_INIT3`, `Basic_MULADDSUB` and
`Basic_IF_QUAD`.

Each kernel is a `KERNEL.sverd` file that exports one C function. It makes
views of the pointers it receives (`View::<f64, 1>::from_raw(p, n)`) and
calls an ordinary Sverd function on them. `KERNEL-Sverd.cpp` keeps the
repetition loop and the timer of the suite, and calls that function once per
repetition.

## Building

```
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DENABLE_OPENMP=Off \
      -DENABLE_SVERD=On -DSVERDC=/path/to/sverdc
cmake --build build
./build/bin/raja-perf.exe -k ADD COPY MUL TRIAD DAXPY INIT3 MULADDSUB IF_QUAD \
      -v Base_Seq RAJA_Seq Sverd_Seq
```

`SVERD_FLAGS` holds the options given to `sverdc` (default: `-O2 -march=native`).
The kernels are written for `Real_type = double`.

## Not there yet

Reductions (`DOT`, `TRAP_INT`, ...), the OpenMP and GPU variants, and the
other kernels of the suite.
