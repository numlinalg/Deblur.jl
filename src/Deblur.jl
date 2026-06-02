"""
    Deblur

Image deblurring algorithms for RGB images (3×H×W, Float64)
All methods share interface: `deblur(method, image, kernel)`

# Available Methods
- `Wiener`         — non-blind FFT-domain Wiener deconvolution
- `PAM`            — blind deconvolution via Projected Alternating Minimization
- `HyperLaplacian` — non-blind deconvolution with hyper-Laplacian prior
"""

module Deblur

abstract type DeblurMethod end

include("pam.jl")
include("wiener.jl")
include("hyper_laplacian.jl")

export DeblurMethod
export PAM
export Wiener
export HyperLaplacian
export deblur

end