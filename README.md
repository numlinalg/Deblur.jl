# Deblur

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://numlinalg.github.io/Deblur.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://numlinalg.github.io/Deblur.jl/dev/)
[![Build Status](https://github.com/numlinalg/Deblur.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/numlinalg/Deblur.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/numlinalg/Deblur.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/numlinalg/Deblur.jl)
[![Code Style: Blue](https://img.shields.io/badge/code%20style-blue-4495d1.svg)](https://github.com/invenia/BlueStyle)

# Deblur.jl

Deblur.jl is a Julia package for image deblurring and restoration. The package currently implements classical non-blind deconvolution methods, blind deblurring algorithms, and sparse image priors for experimentation, benchmarking, and research in computational imaging.

```julia
using Pkg
Pkg.add(url="https://github.com/numlinalg/Deblur.jl")
```

## Repository Structure

```text
Deblur.jl/
├── .github/                
├── docs/                    # package documentation
│   ├── src/
│   └── make.jl
├── experiments/             # benchmarks and evaluation scripts
├── src/                     # package source code
│   ├── Deblur.jl            # module entry point and exports
│   ├── wiener.jl            # Wiener non-blind deconvolution
│   ├── pam.jl               # PAM blind deconvolution
│   └── hyper_laplacian.jl   # Hyper-Laplacian deconvolution
├── test/                    # unit tests
├── results/                 # generated outputs, plots, and metrics
├── Project.toml             # package dependencies
├── LICENSE
└── README.md
```

The package source is located in `src/`, tests in `test/`, experimental evaluations in `experiments/`, generated outputs in `results/`, and documentation in `docs/`.

## Example

```julia
using Deblur

restored = deblur(
    Wiener(1f-3),
    blurred,
    kernel
)
```

## Implemented Methods

- Wiener Filtering
- Projected Alternating Minimization (PAM)
- Hyper-Laplacian Regularization

## To do:

- [x] Wiener Filtering
- [x] PAM Blind Deblurring
- [x] Hyper-Laplacian Priors
- [x] Formatting
- [ ] Update Code
- [ ] Documentation
- [ ] Code Coverage
- [ ] Testing
- [ ] Deployable
- [ ] Local Patch Solver
- [ ] Blur Kernels
- [ ] Benchmarking
- [ ] GPU Support
