#' Tutorials for Pattern Recognition and Machine Learning
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Pattern Recognition and Machine Learning* by Christopher M. Bishop.
#' Tutorials are built with the learnr2 package: Quarto documents rendered to
#' static web pages. Students do the work in their own `analysis.qmd`, using
#' AI, and submit evidence of each step.
#'
#' @description
#' The bishop.prml package provides interactive tutorials on probabilistic machine learning: probability distributions, linear models, neural networks, kernel methods, graphical models, mixture models and EM, approximate inference, sampling, latent variables, sequential data, and combining models.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Introduction} (introduction): Chapter 1 --- polynomial curve fitting, over-fitting, regularization, more data, the curse of dimensionality
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "bishop.prml")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
