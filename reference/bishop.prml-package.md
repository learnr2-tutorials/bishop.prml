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
