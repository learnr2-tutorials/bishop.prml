# Tutorials for Pattern Recognition and Machine Learning

The bishop.prml package provides interactive tutorials on probabilistic
machine learning: probability distributions, linear models, neural
networks, kernel methods, graphical models, mixture models and EM,
approximate inference, sampling, latent variables, sequential data, and
combining models.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*Pattern Recognition and Machine Learning* by Christopher M. Bishop.
Tutorials are built with the learnr2 package: Quarto documents rendered
to static web pages. Students do the work in their own `analysis.qmd`,
using AI, and submit evidence of each step.

## Tutorials

- **Introduction** (introduction): Chapter 1 — polynomial curve fitting,
  over-fitting, regularization, more data, the curse of dimensionality

- **Probability Distributions** (probability-distributions): Chapter 2 —
  binomial and beta distributions, conjugate priors, sequential Bayesian
  updating, Gaussian maximum likelihood, histogram, kernel and
  nearest-neighbour density estimation, choosing the bandwidth

- **Linear Models for Regression** (linear-regression): Chapter 3 —
  basis functions, the bias-variance trade-off, Bayesian linear
  regression, the predictive distribution, and the evidence

- **Linear Models for Classification** (linear-classification): Chapter
  4 — least squares for classification, Fisher's linear discriminant and
  lda(), generative Gaussian classifiers, logistic regression by IRLS
  and glm(), probit, the Laplace approximation, robustness to outliers

- **Neural Networks** (neural-networks): Chapter 5 — forward
  propagation, backpropagation and finite-difference checks, gradient
  descent and BFGS, nnet, local minima, early stopping, weight decay

- **Kernel Methods** (kernel-methods): Chapter 6 — dual representations,
  valid kernels, kernel ridge regression, Nadaraya-Watson, Gaussian
  process priors, predictions, and maximum likelihood hyperparameters

- **Sparse Kernel Machines** (sparse-kernel-machines): Chapter 7 — the
  SVM dual as a quadratic program, support vectors, soft margins and C,
  Gaussian kernels and gamma, the relevance vector machine and its
  sparsity

- **Graphical Models** (graphical-models): Chapter 8 — Bayesian
  networks, ancestral sampling, d-separation and explaining away, Markov
  random fields, image de-noising by iterated conditional modes

- **Mixture Models and EM** (mixture-models-em): Chapter 9 — K-means,
  distortion and local minima, Gaussian mixtures, EM, likelihood
  singularities, responsibilities versus hard assignments

- **Approximate Inference** (approximate-inference): Chapter 10 —
  KL(q\|\|p) against KL(p\|\|q), factorized variational inference for a
  Gaussian's mean and precision, the Jaakkola-Jordan bound on the
  sigmoid, variational logistic regression compared with maximum
  likelihood, Laplace, and the exact posterior

- **Sampling Methods** (sampling-methods): Chapter 11 — inverse-CDF
  sampling, rejection sampling, importance sampling and effective sample
  size, Metropolis and Gibbs samplers, autocorrelation

- **Continuous Latent Variables** (continuous-latent-variables): Chapter
  12 — principal component analysis, reconstruction error, probabilistic
  PCA by maximum likelihood and EM, factor analysis, choosing the number
  of components

- **Sequential Data** (sequential-data): Chapter 13 — hidden Markov
  models, forward-backward, Viterbi, Kalman filter and smoother, the
  Nile

- **Combining Models** (combining-models): Chapter 14 — committees and
  bagging, AdaBoost and exponential loss on decision stumps,
  classification and regression trees, mixtures of linear regressions by
  EM, mixtures of experts

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "bishop.prml")`

## See also

Useful links:

- <https://learnr2-tutorials.github.io/bishop.prml/>

- <https://github.com/learnr2-tutorials/bishop.prml>

- Report bugs at
  <https://github.com/learnr2-tutorials/bishop.prml/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]

Authors:

- David Kane <dave.kane@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
