# Deblur

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://numlinalg.github.io/Deblur.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://numlinalg.github.io/Deblur.jl/dev/)
[![Build Status](https://github.com/numlinalg/Deblur.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/numlinalg/Deblur.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/numlinalg/Deblur.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/numlinalg/Deblur.jl)
[![Code Style: Blue](https://img.shields.io/badge/code%20style-blue-4495d1.svg)](https://github.com/invenia/BlueStyle)
# Current Implementations

## Wiener Deconvolution

Implemented:
- FFT-domain Wiener filtering
- RGB image support
- NSR regularization
- benchmarking experiments

Model:

```math
X(u,v)=
\frac{K^*(u,v)}
{|K(u,v)|^2 + NSR}
Y(u,v)
```
---

## Blind Deblurring (PAM)

Blind deconvolution using:
- Projected Alternating Minimization (PAM)
- Total Variation image priors
- pyramid coarse-to-fine optimization
- iterative kernel estimation

Optimization model:

```math
\arg\min_{x,k} \|k*x-y\|_2^2 + \lambda J(x) + \gamma G(k)
```

Current work includes:
- parameter tuning
- convergence behavior
- kernel estimation improvements
- runtime optimization

---

### Vectorial Total Variation Prior

The blind deconvolution implementation uses a Vectorial Total Variation (VTV) prior for RGB images, coupling all color channels into a single regularization term.

```math
J(x)=\sum_{i,j}\sqrt{
\sum_{c\in\{r,g,b\}}
\left(
|\nabla_x x^c_{i,j}|^2 +
|\nabla_y x^c_{i,j}|^2
\right)
}
```

where:
- `∇x` is the horizontal image gradient
- `∇y` is the vertical image gradient
- `c ∈ {r,g,b}` indexes the RGB channels

The corresponding divergence term is:

```math
\nabla J(x)=div\left(
\frac{\nabla x}{|\nabla x|}
\right)
```

Unlike channel-wise TV, Vectorial TV couples RGB gradients together, helping preserve aligned color edges and reducing color artifacts during deconvolution.

---

### Hyper-Laplacian Prior

The repository also contains experiments with Hyper-Laplacian image priors for non-blind deconvolution.

The method uses the prior:

```math
J(x)=|x|^{2/3}
```

leading to the regularization term:

```math
J(x)=\sum_{i,j}|\nabla x_{i,j}|^{2/3}
```

Derivative leads to a quartic polynomial with multiple possible roots. This prior penalizes small gradients strongly while preserving larger edges in the image.

# Repository Structure

- `src/` contains algorithm implementations
- `experiment/` contains experimentation and benchmarking scripts
- `notes/` contains derivations and research notes
- `results/` stores generated figures and outputs

---

# Installation

```julia
using Pkg
Pkg.activate(".")
Pkg.instantiate()
```


# Future Directions

Planned future directions:
- Optimization
- Blind ADMM methods
- improved kernel estimation
- large-scale visual data deconvolution
- patch-wise local PSF methods
- further Hyper-Laplacian refinement

---

# References

- Wiener filtering methods for image restoration
- Total Variation blind deconvolution methods
- MAP-based blind image deconvolution
- Hyper-Laplacian image priors