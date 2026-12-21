
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Pattern Recognition and Machine Learning Tutorials, in R

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/bishop.prml/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/bishop.prml/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/bishop.prml/>

## About this package

**bishop.prml** is a collection of tutorials, one per chapter,
accompanying [*Pattern Recognition and Machine
Learning*](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/)
(2006) by Christopher M. Bishop. Students work through each chapter’s
ideas in R, using AI to build an analysis in their own Quarto document.
Built with **[learnr2](https://github.com/PPBDS/learnr2)**: each
tutorial is a Quarto document rendered to a static web page.

The book’s text is not openly licensed, so the tutorials restate its
ideas in their own words and copy no text, code, or figures from it. The
whole package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/bishop.prml", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/). The tutorials assume
students have done the tutorials of
[**james.islr**](https://github.com/learnr2-tutorials/james.islr), or
the equivalent, together with calculus, linear algebra, and probability
at the level the book’s first chapter assumes.

## Suggested paths

The book suggests no particular path. Its chapters build on each other,
so the tutorials are best done in order. There is one tutorial per
chapter.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "introduction",
                         package = "bishop.prml")

The tutorials are being written, one per chapter, in the book’s order.
Each is listed here when it is added.

- *Introduction* (“introduction”). Chapter 1: polynomial curve fitting
  on noisy sine data, implemented with matrix algebra and checked
  against `lm()`, and the curse of dimensionality. The first topic finds
  that ten points over-fit past M = 3, while a ridge penalty or 100
  points keeps even M = 9 near the noise floor. The second finds that,
  as the dimension grows, Gaussian draws move out to a thin shell at
  radius √D, far from the mode. <!-- 1 -->
- *Probability Distributions* (“probability-distributions”). Chapter 2:
  Bayesian inference for a bent coin with a beta prior updated one flip
  at a time, and density estimation for Old Faithful’s eruption
  durations with a Gaussian, histograms, kernels, and nearest
  neighbours, each coded by hand and checked against R. The first topic
  finds that three tails make the maximum likelihood estimate 0 while
  the posterior narrows to a peak near the true 0.25. The second finds
  that the kernel width decides whether the density shows rounding
  spikes, two clusters, or one hump, and held-out data favour h near
  0.15. <!-- 2 -->
- *Linear Models for Regression* (“linear-regression”). Chapter 3:
  Gaussian basis functions fitted with matrix algebra and checked
  against `lm()`, the bias-variance decomposition, Bayesian linear
  regression, and the evidence. The first topic refits a 24-bump model
  to 100 simulated data sets and finds that squared bias plus variance,
  like the test error, is lowest at ln λ = 0. The second finds that the
  predictive band widens away from the data but narrows again where the
  basis functions vanish, and that the best-fit likelihood keeps rising
  with polynomial order while the evidence peaks at order 3 to 4.
  <!-- 3 -->
- *Linear Models for Classification* (“linear-classification”). Chapter
  4: least squares for classification, Fisher’s linear discriminant, and
  logistic regression fitted by iterative reweighted least squares and
  checked against `lda()` and `glm()`, with probit and the Laplace
  approximation in drops. The first topic finds that on two tilted
  classes the line joining the means misclassifies 17 of 100 points
  while Fisher’s direction, which least squares and `lda()` also find,
  misclassifies 4. The second finds that 20 easy points far from the
  boundary swing the least squares boundary, raising its errors from 4
  to 20, but leave logistic regression unchanged. <!-- 4 -->
- *Neural Networks* (“neural-networks”). Chapter 5: a two-layer tanh
  network written in plain R, with backpropagation checked against
  finite differences and training by gradient descent, BFGS, and
  `nnet()`, followed by local minima, early stopping, and weight decay
  on the sinusoidal data. The first topic finds that three tanh hidden
  units, smooth steps at different places and steepnesses, add up to the
  V of \|x\|, and that gradient descent crawls because the Hessian’s
  eigenvalues span a factor of 1.6 million. The second finds that,
  without weight decay, test error depends on the starting weights as
  much as on the number of hidden units, while a decay of 0.001 makes
  all 30 starts agree at every M. <!-- 5 -->
- *Kernel Methods* (“kernel-methods”). Chapter 6: ridge regression
  rewritten in dual form so that it needs only a kernel, valid and
  invalid Gram matrices, Nadaraya-Watson, and Gaussian process
  regression built in R. The first topic finds that Nadaraya-Watson gets
  steadily worse as its Gaussian kernel widens while kernel ridge
  regression stays near the noise floor. The second fits a Gaussian
  process to the `mcycle` crash-helmet data, choosing the kernel’s
  parameters by maximum likelihood with `optim()` (matching
  DiceKriging’s `km()`), and finds that a single noise level makes the
  band far too wide before impact. <!-- 6 -->
- *Sparse Kernel Machines* (“sparse-kernel-machines”). Chapter 7:
  support vector machines fitted by solving the dual with **quadprog**
  and checked against **e1071**, and a relevance vector machine written
  in R and checked against **kernlab** and SVM regression. The first
  topic finds that only 23 of 100 points are support vectors, and that
  narrowing the Gaussian kernel (gamma from 0.1 to 100) raises them to
  99 and test error from 7.7% to 28.6%. The second finds that the RVM
  prunes 51 basis functions to 4 relevance vectors, against the SVM’s 23
  support vectors, with the same test RMS error of 0.317. <!-- 7 -->
- *Graphical Models* (“graphical-models”). Chapter 8: the book’s
  battery, fuel tank and fuel gauge network, computed exactly and by
  ancestral sampling, and image de-noising with an Ising-model Markov
  random field by iterated conditional modes. The first topic finds that
  battery and tank are independent until the gauge (or a driver’s report
  of it) is observed, and then a flat battery explains away an empty
  reading (11% against 31%). The second finds that the de-noising
  accuracy changes only in steps, where beta passes eta/4 and eta/2, the
  points at which all four, then three of four, neighbours can outvote a
  noisy pixel. <!-- 8 -->
- *Mixture Models and EM* (“mixture-models-em”). Chapter 9: the student
  writes K-means and EM for a two-component Gaussian mixture in R on the
  standardized Old Faithful data, and checks them against `kmeans()` and
  `mclust::Mclust()`. The first topic finds that with K = 3, half of ten
  random starts stop at a local minimum (J near 64 instead of 56.1). The
  second finds that EM is at least 99% sure of 270 of 272 eruptions, and
  gives the one eruption K-means calls short to the long cluster.
  <!-- 9 -->
- *Approximate Inference* (“approximate-inference”). Chapter 10:
  factorized (mean-field) variational inference and variational logistic
  regression, implemented in plain R and checked against exact
  posteriors computed on a grid. The first topic finds that the
  factorized approximation for a Gaussian’s mean and precision gets both
  posterior means right but cannot tilt, so it is too narrow in mu where
  tau is small and too wide where tau is large. The second finds that
  the Jaakkola-Jordan bound gives a variational mean of the slope closer
  to the exact one than the Laplace approximation does, but a posterior
  far too narrow (sd 0.27 against the exact 0.47). <!-- 10 -->
- *Sampling Methods* (“sampling-methods”). Chapter 11: inverse-CDF
  sampling, then rejection and importance sampling of a Gamma(10, 1)
  target with a Cauchy proposal, each coded by hand and checked against
  `rexp()`, `rcauchy()` and `rgamma()`; then Metropolis and Gibbs
  samplers for a correlated bivariate Gaussian, checked against **mcmc**
  and measured with **coda**. The first topic finds that, at every
  proposal width, importance sampling’s effective sample size beats the
  share that rejection sampling accepts. The second finds that effective
  sample size falls nearly a hundredfold as the correlation rises to
  0.99, with Gibbs following the formula n(1 - rho²)/(1 + rho²) and
  staying about ten times ahead of Metropolis. <!-- 11 -->
- *Continuous Latent Variables* (“continuous-latent-variables”). Chapter
  12: principal component analysis coded from the eigenvectors of a
  covariance matrix and checked against `prcomp()`, then probabilistic
  PCA fitted in closed form and by EM, with factor analysis compared
  through `factanal()`. The first topic finds that lawyers’ ratings of
  43 judges are close to a single number: one component loses only 15%
  of the variance and three lose 3%. The second finds that
  reconstruction error falls with every added component, but the
  held-out likelihood of probabilistic PCA stops rising at the true
  dimension, M = 3. <!-- 12 -->
- *Sequential Data* (“sequential-data”). Chapter 13: hidden Markov
  models, with scaled forward-backward and Viterbi written by hand and
  checked against **HMM**, and linear dynamical systems, with a Kalman
  filter and smoother written by hand and checked against `StructTS()`
  on the Nile’s annual flow. The first topic finds that using
  neighbouring rolls raises the share of a casino’s dice named correctly
  from 71% to 80%, though short loaded stretches still go unseen. The
  second finds that the Kalman filter beats every moving-average window,
  and that on the Nile the smoother sees the drop around 1899 coming
  years before the filter. <!-- 13 -->
- *Combining Models* (“combining-models”). Chapter 14: bootstrap
  committees and AdaBoost written in plain R on decision stumps and
  checked against **rpart**, then regression trees, mixtures of linear
  regressions fitted by EM and checked against weighted `lm()`, and
  mixtures of experts with logistic gating. The first topic finds that
  bagging 50 decision stumps leaves test error stuck at 34.2% while
  AdaBoost cuts it to 12.6%, and that flipping 8% of training labels
  concentrates 22.3% of the final weight on those few rows. The second
  finds that a constant-weight mixture of lines lifts test
  log-likelihood from -746 to -158 yet leaves two ridges where only one
  regime operates, and an input-dependent logistic gate lifts test
  log-likelihood to 42. <!-- 14 -->
