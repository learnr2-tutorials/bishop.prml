# Project guide: bishop.prml

`bishop.prml` is a learnr2 tutorial package with one tutorial per
chapter of *Pattern Recognition and Machine Learning* (2006), covering
probabilistic machine learning: probability distributions, linear
models, neural networks, kernel methods, graphical models, mixture
models and EM, approximate inference, sampling, latent variables,
sequential data, and combining models.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored. When a lesson learned here applies to every collection,
fix it in making-tutorials, not here.

## The source

**[*Pattern Recognition and Machine
Learning*](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/)**
(2006) by Christopher M. Bishop. The book has no public source files.
Work from its free PDF, which the book’s web site links. Extracted text
(`pdftotext -layout`) is easiest to read and search, but it garbles some
symbols, so check every equation and figure against the PDF itself. The
PDF’s page numbers run 20 ahead of the book’s.

**License: No license stated. Microsoft Research offers a free PDF; the
book’s figures may be reproduced for non-commercial use with
acknowledgement.**

**The guide’s *restate* rules apply** (§7, *The source’s license*).
Restate each chapter’s points in our own words. Copy no sentences, no
code, and no figures. A short quotation, in quotation marks and
attributed to the book, is fine where the exact wording matters, but use
it rarely. There is no acknowledgment paragraph: the Introduction’s
first sentence links the book and names the chapter, and the Summary
repeats that link. The tests check that every tutorial links the book.

Check every tutorial with
`python3 tools/overlap.py <tutorial.qmd> <chapter.txt>`, where
`<chapter.txt>` is the chapter’s text extracted from the PDF
(`pdftotext -layout -f <first> -l <last> <book.pdf> <chapter.txt>`, with
the PDF pages from the table below). It lists every run of eight or more
words the tutorial shares with the chapter. Every run it marks `COPIED`
must be rewritten. Common technical phrases (“the residual sum of
squares”) are fine, but whole clauses are not.

Each chapter’s tutorial:

| \# | Directory | Chapter | Book pages | PDF pages |
|----|----|----|----|----|
| 1 | `introduction` | Introduction | 1-66 | 21-86 |
| 2 | `probability-distributions` | Probability Distributions | 67-136 | 87-156 |
| 3 | `linear-regression` | Linear Models for Regression | 137-178 | 157-198 |
| 4 | `linear-classification` | Linear Models for Classification | 179-224 | 199-244 |
| 5 | `neural-networks` | Neural Networks | 225-290 | 245-310 |
| 6 | `kernel-methods` | Kernel Methods | 291-324 | 311-344 |
| 7 | `sparse-kernel-machines` | Sparse Kernel Machines | 325-358 | 345-378 |
| 8 | `graphical-models` | Graphical Models | 359-422 | 379-442 |
| 9 | `mixture-models-em` | Mixture Models and EM | 423-460 | 443-480 |
| 10 | `approximate-inference` | Approximate Inference | 461-522 | 481-542 |
| 11 | `sampling-methods` | Sampling Methods | 523-558 | 543-578 |
| 12 | `continuous-latent-variables` | Continuous Latent Variables | 559-604 | 579-624 |
| 13 | `sequential-data` | Sequential Data | 605-652 | 625-672 |
| 14 | `combining-models` | Combining Models | 653-676 | 673-696 |

## What this package sets

- **Reference tutorial:** `inst/tutorials/introduction/`. Copy its
  patterns.
- **Students arrive** having done the tutorials of
  [**james.islr**](https://github.com/learnr2-tutorials/james.islr), or
  the equivalent, together with calculus, linear algebra, and
  probability at the level the book’s first chapter assumes.
- **The book has no code.** Each tutorial turns the chapter’s ideas into
  R: the student implements the algorithm in plain R (matrix algebra,
  [`optim()`](https://rdrr.io/r/stats/optim.html), loops where they
  teach) on a small dataset, then compares the result with a CRAN
  package that does the same job, where one exists
  ([`lm()`](https://rdrr.io/r/stats/lm.html),
  [`glm()`](https://rdrr.io/r/stats/glm.html), **nnet**, **MASS**,
  **kernlab**, **mclust**, **e1071**). The book’s equations are restated
  in LaTeX (`$...$`) and may cite the book’s equation numbers (“the
  book’s (3.15)”).
- **Data.** Mostly the book’s own synthetic examples, regenerated in R
  with a seed given in the prompt (for example, ten points from
  $`\sin(2\pi x)`$ plus Gaussian noise, as in Chapter 1), and small
  datasets that ship with R or CRAN packages
  ([`datasets::faithful`](https://rdrr.io/r/datasets/faithful.html),
  [`datasets::iris`](https://rdrr.io/r/datasets/iris.html)). The book’s
  web site offers some data sets with no license stated; do not ship
  them.
- **No book figures.** Bishop allows his figures to be reproduced for
  non-commercial use, but the tutorials draw their own plots from data
  instead, so every plot is one the student can make.
- **Mathematics.** Students need not derive results. A prompt asks for
  code that computes something; a knowledge drop states the result and
  what it means. Keep each drop to two sentences, with at most one
  displayed equation.
- **Random numbers.** Set a seed in every answer chunk that simulates or
  samples, and give the seed in the prompt, so that results can be
  compared. Use the seed the book shows, if any; otherwise 1.
- **Shared data.** A file that several tutorials use ships once, in the
  `data/` of the first tutorial that uses it; a later tutorial downloads
  it from there and copies it in at render, as `think.stats` does (guide
  §6, *Data handling*).
- **The book’s exercises** are not ours (guide §7, *Not its exercises*).

## Patterns from the reference tutorial

- **Book link.** “This tutorial covers Chapter N: Title from [*Pattern
  Recognition and Machine
  Learning*](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/)
  by Christopher M. Bishop.” The Summary repeats it in the past tense.
- **Simulated data from a function.** Topic 1’s first chunk defines a
  data function (`make_data(N)`), runs `set.seed(1)`, and makes the
  training and test sets; later exercises call it again after
  `set.seed(1)`. With no `data/`, the Introduction has two exercises.
- **Implement, then compare.** The student codes the method with matrix
  algebra, then matches a CRAN function
  ([`lm()`](https://rdrr.io/r/stats/lm.html)); a drop explains any
  difference (the normal equations lose digits where QR does not).
- **Helper functions grow at the top of the working chunk**
  (`fit_poly()`, `rms()`), gaining arguments as the chapter goes on.
  Every answer chunk shows the whole chunk, functions included, so it
  matches what `show_file()` prints. Prompts say “Keep both functions.
  Replace the table with …”.
- **Equations in prompts** are inline LaTeX, cited as “(the book’s
  (1.2))”. The `question()` text spells mathematics in ASCII (“sin(2 pi
  x)”, “lambda”).
- **No non-ASCII in code or plot strings**: “ln lambda = -10”, not λ.
- **Captions on simulated plots** read “Source: simulated …, seed 1”.
- **Sections that are not topics** go into knowledge drops, each tied to
  an output.
- **Further reading** may cite *The Elements of Statistical Learning*
  and MacKay’s *Information Theory, Inference, and Learning Algorithms*.
- **Multivariate Gaussian draws** name
  [`MASS::mvrnorm()`](https://rdrr.io/pkg/MASS/man/mvrnorm.html) in the
  prompt, so that students’ draws match ours under the same seed. A
  tutorial that loads MASS loads it before the tidyverse, so that
  dplyr’s `select()` is not hidden; one that only calls
  [`MASS::mvrnorm()`](https://rdrr.io/pkg/MASS/man/mvrnorm.html) need
  not load it.
- **Package quirks.** e1071 reports an SVM’s w and b with the opposite
  sign when the first row’s class is the negative one; kernlab’s
  `rbfdot(sigma)` plays the role of gamma, not of the book’s σ;
  [`quadprog::solve.QP`](https://rdrr.io/pkg/quadprog/man/solve.QP.html)
  needs 1e-9 added to the diagonal and a `1e-3 * C` snap tolerance at
  the bounds. kernlab masks
  [`ggplot2::alpha`](https://scales.r-lib.org/reference/alpha.html) and
  [`purrr::cross`](https://purrr.tidyverse.org/reference/cross.html),
  and e1071 masks
  [`ggplot2::element`](https://ggplot2.tidyverse.org/reference/element.html).
- **Load mclust before the tidyverse**: it exports `map()` and
  `count()`, which would otherwise hide purrr’s and dplyr’s. Name our
  own helpers so they do not clash with a package’s (`e_step()`, not
  mclust’s `estep()`).
- **Misprinted equations.** Where the book prints an equation wrongly,
  the prompt gives the corrected form, marked “(the book’s (10.29),
  corrected)”, and a drop says what differs and how the correction was
  checked. Known so far: (10.29) (a_N = a_0 + (N + 1)/2), (10.164)
  (signs of the m_N and m_0 terms), (13.68) and (13.100).

## Discoveries already made

A later tutorial must end its topics on findings not listed here. Add
each tutorial’s findings when it is pushed.

- **Chapter 1.** Ten points over-fit past M = 3, while a ridge penalty
  or 100 points keeps even M = 9 near the noise floor (test RMS against
  M). As dimension grows, Gaussian draws move out to a thin shell at
  radius $`\sqrt{D}`$.
- **Chapter 2.** Bent coin: after three tails the maximum likelihood
  estimate is 0, while a Beta(2,2) posterior updated flip by flip has
  mean 0.286 and narrows to a 95% interval of 0.197 to 0.368 around the
  true 0.25 after 100 flips. Faithful `eruptions` (one variable only):
  durations are heavily rounded; a Gaussian puts 31% of its probability
  in a gap holding 4.4% of eruptions; kernel density peaks fall from 53
  to 2 to 1 as the bandwidth grows, and held-out data favour h of 0.1 to
  0.15; the nearest-neighbour estimate integrates to more than
  1.  Chapter 9 owns the two-variable clusters.
- **Chapter 3.** Over 100 simulated data sets with 24 Gaussian bumps,
  squared bias plus variance is lowest at ln λ = 0, as is the test
  error. One-point-at-a- time Bayesian updates match the batch
  posterior; the predictive band widens away from the data but narrows
  again beyond the bumps’ reach. On Chapter 1’s ten points, the best-fit
  likelihood rises with every order while the evidence peaks at order 4
  (seed 1), just ahead of order 3.
- **Chapter 4.** Two tilted Gaussian classes (correlation 0.9):
  projecting onto the line joining the means misclassifies 17 of 100,
  Fisher’s direction 4, and least squares and `lda()` find Fisher’s
  direction exactly. Twenty easy points far on the correct side raise
  least squares and `lda()` errors from 4 to 20, while logistic
  regression stays at 4.
- **Chapter 6.** Dual ridge regression gives the primal weights; the
  sigmoidal kernel’s Gram matrix has a negative eigenvalue. As the
  Gaussian kernel widens, Nadaraya-Watson’s test RMS rises from 0.272 to
  0.516, while kernel ridge regression stays near the noise floor and
  gives some points negative weight.
  [`MASS::mcycle`](https://rdrr.io/pkg/MASS/man/mcycle.html): a Gaussian
  process fitted by maximum likelihood (matching DiceKriging’s `km()`)
  uses one noise level, so its band is far too wide before impact (28
  readings, none near the band edge).
- **Chapter 5.** Backpropagation agrees with central differences to
  within 2e-9; from one start, gradient descent reaches an error of
  0.0278 after 2,000 steps while BFGS reaches 0.00516, and the Hessian’s
  eigenvalues span a factor of 1.6 million; three tanh units add up to
  the V of \|x\|. On Chapter 1’s ten points, test error without weight
  decay depends on the starting weights as much as on M (0.338 to 10.2
  across 30 starts at M = 6), and a decay of 0.001 makes all starts
  agree.
- **Chapter 8.** Fuel network: battery and tank are independent until
  the gauge or a driver’s report of it is observed; then a flat battery
  explains away an empty reading (0.111 against 0.308), and 100,000
  ancestral samples land within 0.003 of every exact value. Ising
  de-noising of a 64 by 64 ring by ICM reaches 95.3% at beta = 1 and
  stops at a local optimum; its accuracy changes only in steps, at beta
  = eta/4 and eta/2.
- **Chapter 7.** A soft-margin linear SVM on 100 overlapping points
  keeps 23 support vectors, with the KKT groups exact; lowering C widens
  the margin while test error barely moves; raising the Gaussian
  kernel’s gamma from 0.1 to 100 raises support vectors from 31 to 99
  and test error from 7.7% to 28.6%. The RVM prunes 51 basis functions
  to 4 relevance vectors with the same test RMS (0.317) as an SVM with
  23, and its band shrinks to the noise level away from the data.
- **Chapter 9.** Faithful (both variables, standardized): from a poor
  start K-means stops after 4 iterations (J 79.28, matching
  [`kmeans()`](https://rdrr.io/r/stats/kmeans.html)); with K = 3 half of
  ten random starts stop at a local minimum (J near 64 against 56.1). A
  component shrunk onto one eruption raises the likelihood without
  limit. EM rises every iteration to -384.46 (matching `Mclust()`), is
  at least 99% sure of 270 of 272 eruptions, and gives the one eruption
  K-means calls short to the long cluster; left to choose, `Mclust()`
  picks 3 components by BIC.
- **Chapter 13.** Dishonest casino (300 rolls, seed 1): reading each
  roll alone names the die right 71.3% of the time, forward-backward
  79.7%, Viterbi 74.0%; short loaded runs hold a large share of the
  errors. Random walk: RMS error 2.86 raw, 1.71 for the best moving
  average, 1.53 Kalman filter, 1.15 smoother. Nile: an ML fit by
  [`optim()`](https://rdrr.io/r/stats/optim.html) matches
  [`StructTS()`](https://rdrr.io/r/stats/StructTS.html); the level falls
  from about 1,100 to about 850 around 1899, and the smoother turns down
  years before the filter.
- **Chapter 12.** `USJudgeRatings`: the eleven ratings correlate at 0.74
  to 0.99, the first component carries 84.8% of the variance and the
  second is almost pure `CONT`; reconstruction error equals the sum of
  the eigenvalues left out. Simulated PPCA data (M = 3): EM matches the
  closed form in WWᵀ though not in W; validation reconstruction error
  falls with every M while validation likelihood peaks at M = 3.
- **Chapter 10.** Correlated Gaussian (rho = 0.9): the factorized q
  minimizing KL(q\|\|p) has sd 0.436 against the true 1, while
  KL(p\|\|q) recovers the marginals. Gaussian mean and precision: the
  factorized q matches the exact posterior means but cannot tilt (sd of
  mu 0.238 at every tau). Variational logistic regression (30 points):
  the bound rises every iteration; its slope (1.60) is nearer the exact
  1.69 than Laplace’s 1.53, but its sd (0.27) is far below the exact
  0.47.
- **Chapter 11.** Gamma(10, 1) target with a Cauchy proposal: at every
  proposal width, importance sampling’s effective share beats
  rejection’s acceptance rate (best 77.0% at b = 2 against 59.2% at b =
  3.36; the book’s b = sqrt(19) gives 54.2%). Correlated bivariate
  Gaussian: Metropolis’s effective sample size peaks at a step of 2
  though acceptance falls; Gibbs follows n(1 - rho²)/(1 + rho²), from
  10,000 at rho = 0 to 125 at 0.99, about ten times Metropolis.
- **Chapter 14.** Two-class Gaussian mixture (100 training, 1,000 test
  points): bagging 50 unpruned trees cuts test error from 16.0% to
  11.9%, while bagging 50 decision stumps stays stuck at 34.2% (error
  correlation 0.58); AdaBoost on the same stumps cuts test error to
  12.6% at m = 25 (Bayes error 7.5%), and flipping 8% of training labels
  gives those 8 rows 22.3% of the final weight. Two linear regimes with
  logistic switching: a constant-weight mixture of lines lifts test
  log-likelihood from -746 ([`lm()`](https://rdrr.io/r/stats/lm.html))
  and -717 (`rpart()`) to -158 while worsening conditional-mean RMS
  error (0.564 vs 0.504), and a logistic-gated mixture of experts lifts
  test log-likelihood to 41.7 and cuts RMS error to 0.434.

## Departures from the guide

Record any departure here: name the rule, say what this package does
instead, and why. Mark a known gap that is not yet fixed *not yet done*.

- **`theme_void()` for pixel images** (style rules, where `theme_void()`
  is for maps). An image drawn as tiles has no meaningful axes, so it is
  treated like a map (`graphical-models`).
