#
# Copyright (C) 2013-2025 University of Amsterdam
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#

# This is a generated file. Don't change it!

#' Bayesian State Space Models
#'
#' @param dynamicRegregressionComponent, This component allows you to model the effect of covariates or fixed factors on the dependent variable. The lag of coefficients can be specified to account for delayed effects. Only available when covariates or fixed factors are present in the model.
#'    Defaults to \code{FALSE}.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
bayesianStateSpace <- function(
          data = NULL,
          version = "1",
          formula = NULL,
          isNuisance = NULL,
          aggregatedStatesPlot = FALSE,
          aggregatedStatesPlotCiLevel = 0.95,
          aggregatedStatesPlotObservationsShown = FALSE,
          automaticBurninProportion = 0.1,
          autoregressiveComponent = FALSE,
          burninMethod = "auto",
          componentStatesPlot = FALSE,
          controlChartPlot = FALSE,
          controlPeriod = 100,
          controlSigma = 2,
          covariates = list(types = list(), value = list()),
          dependent = list(types = list(), value = ""),
          dynamicRegregressionComponent = FALSE,
          expectedPredictors = 1,
          fixedFactors = list(types = list(), value = list()),
          forecastErrorPlot = FALSE,
          lagSelectionMethod = "manual",
          lags = 1,
          localLevelComponent = TRUE,
          localLinearTrendComponent = FALSE,
          manualBurninAmount = 0,
          maxLags = 1,
          modelTerms = list(optionKey = "components", types = list(), value = list()),
          plotHeight = 320,
          plotWidth = 480,
          posteriorSummaryCiLevel = 0.95,
          posteriorSummaryTable = FALSE,
          predictionHorizon = 0,
          probalisticControlPlot = FALSE,
          residualPlot = FALSE,
          samples = 2000,
          seasonalities = list(),
          seed = 1,
          semiLocalLinearTrendComponent = FALSE,
          showCoefMeanInc = FALSE,
          time = list(types = list(), value = ""),
          timeout = 120,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to bayesianStateSpace must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("bayesianStateSpace has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   if (!is.null(formula)) {
      if (!inherits(formula, "formula")) {
         formula <- as.formula(formula)
      }
      options$formula <- jaspBase::jaspFormula(formula, data)
   }
   optionsWithFormula <- c("isNuisance", "covariates", "dependent", "fixedFactors", "modelTerms", "seasonalities", "time")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspBsts", "bayesianStateSpace", "bayesianStateSpace.qml", options, version, FALSE))
}