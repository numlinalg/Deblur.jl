Manual

Deblur.jl experiments with different image restoration methods for both blind and non-blind image deconvolution. The package currently includes FFT-domain Wiener filtering, Projected Alternating Minimization (PAM) blind deconvolution, and experimental Hyper-Laplacian image priors.

Forward Blur Model

Image acquisition is modeled as a linear degradation process:

y = k * x + n

where:

(y) is the observed blurred image
(x) is the latent sharp image
(k) is the blur kernel (point spread function)
(n) is additive noise

The blur operation is represented by a convolution:

(y = x * k)(i,j)
=
\sum_m \sum_n
x(i-m,j-n)k(m,n)

Each output pixel is a weighted combination of neighboring pixels determined by the kernel. This operation removes high-frequency image information and makes inversion ill-posed.

When the kernel (k) is known, the problem is called non-blind deconvolution. When both (x) and (k) must be estimated, the problem is called blind deconvolution.

Common Interface

All restoration algorithms are accessed through the common deblur interface:

method = Wiener(1f-3)
x = deblur(method, blurred_rgb, kernel)

or

method = PAM(0.1, 0.001, 0.01, 0.001, 1e-4, 20, 100)
x = deblur(method, blurred_rgb, kernel)

The package exports:

Wiener
PAM
HyperLaplacian
deblur

through Julia's multiple-dispatch system.

Wiener Deconvolution

Non-blind deconvolution is implemented through Wiener.

The method performs Fourier-domain inversion while regularizing frequencies where the blur kernel becomes small. The implementation supports RGB images and applies the filter independently to each channel.

The Wiener filter is:

W(u,v)
=
\frac{K^*(u,v)}
{|K(u,v)|^2 + \mathrm{nsr}}

and the reconstructed image is:

\hat X(u,v)
=
W(u,v)Y(u,v).

where:

(K) is the Fourier transform of the blur kernel
(Y) is the blurred image in the Fourier domain
(K^*) is the complex conjugate of the kernel
(\mathrm{nsr}) is the noise-to-signal ratio parameter

Small values of nsr approach exact inversion but amplify noise. Larger values improve stability at the cost of stronger smoothing.

The implementation precomputes:

Kfft
Kstar
Kabs

and applies the Wiener inverse filter separately to each RGB channel.

Blind Deblurring with PAM

Blind deconvolution is implemented through PAM, using Projected Alternating Minimization (PAM) with a vectorial Total Variation prior and a coarse-to-fine pyramid scheme.

The optimization model is:

\arg\min_{x,k}
\|k*x-y\|_2^2
+
\lambda J(x)
+
\gamma G(k)

where:

(|k*x-y|_2^2) is the data term
(J(x)) is the image prior
(G(k)) is the kernel prior

The implementation alternates between:

Image estimation
Kernel estimation
Kernel projection

until convergence.

After each kernel update, the kernel is constrained to remain a valid point spread function:

k \ge 0,
\qquad
\sum k = 1.

This projection step prevents trivial solutions and keeps the kernel physically meaningful.

The regularization parameter is annealed during optimization:

\lambda
\leftarrow
\max(0.99\lambda,\lambda_{\min})

allowing the algorithm to emphasize smoothness early and reconstruction fidelity later.

Vectorial Total Variation Prior

The PAM implementation uses the Blomgren-Chan Vectorial Total Variation (VTV) prior.

Unlike channel-wise TV, vectorial TV couples RGB gradients through a shared magnitude:

J(x)
=
\sum_{i,j}
\sqrt{
\sum_{c\in\{r,g,b\}}
\left(
|\nabla_x x^c_{i,j}|^2
+
|\nabla_y x^c_{i,j}|^2
\right)
}

where:

(\nabla_x) is the horizontal image gradient
(\nabla_y) is the vertical image gradient
(c\in{r,g,b}) indexes the RGB channels

The corresponding divergence term is:

\nabla J(x)
=
\operatorname{div}
\left(
\frac{\nabla x}
{|\nabla x|}
\right).

This coupling helps preserve aligned color edges while reducing color artifacts during deconvolution.

The implementation computes:

RGB gradients
Shared gradient magnitude
Normalized gradients
Divergence reconstruction

using reusable buffer structures to reduce memory allocation overhead.

Coarse-to-Fine Pyramid

The PAM solver uses a coarse-to-fine pyramid strategy.

The image is repeatedly downsampled until:

the kernel becomes smaller than (3\times3), or
image resolution becomes too small

Optimization begins at the coarsest level and progressively refines both the image and kernel at higher resolutions.

This approach improves stability and allows large blur structures to be estimated before fine-scale refinement.

Hyper-Laplacian Deconvolution

The repository also contains experimental Hyper-Laplacian image priors for non-blind deconvolution.

Natural image gradients are often modeled by heavy-tailed distributions:

p(\nabla x)
\propto
e^{-|\nabla x|^\alpha}

with:

\alpha=\frac{2}{3}.

The resulting optimization problem is:

\arg\min_x
\|k*x-y\|_2^2
+
\lambda
\sum_{i,j}
|\nabla x_{i,j}|^{2/3}.

Compared to quadratic regularization and Total Variation, Hyper-Laplacian priors preserve large image edges more aggressively while strongly penalizing small gradients.

The implementation follows a half-quadratic splitting formulation:

|w|^{2/3}
+
\frac{\beta}{2}
(w-\nabla x)^2

and solves quartic polynomial subproblems analytically during optimization.

The penalty parameter (\beta) is increased geometrically across outer iterations, progressively enforcing:

w \approx \nabla x.