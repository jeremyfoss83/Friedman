#' Calculate percentage change between paired measurements
#'
#' @param before A numeric vector of nonnegative starting measurements.
#' @param after A numeric vector of ending measurements, the same length as
#'   before. Missing values in either input produce a missing result.
#' @return A numeric vector of percentage changes. A negative value indicates
#'   a decrease. A zero starting value produces NA because percentage change
#'   from zero is undefined.
#' @examples
#' percent_change(40, 50)
#' percent_change(c(40, 50, 0), c(50, 40, 12))
#' @export
percent_change <- function(before, after) {
  if (!is.numeric(before) || !is.numeric(after)) {
    stop("before and after must be numeric.")
  }
  if (length(before) != length(after)) {
    stop("before and after must have the same length.")
  }
  if (any(is.infinite(before)) || any(is.infinite(after))) {
    stop("Use finite measurements or NA for missing values.")
  }
  if (any(before < 0, na.rm = TRUE)) {
    stop("Starting measurements must be zero or positive.")
  }

  baseline <- before
  baseline[!is.na(baseline) & baseline == 0] <- NA_real_
  100 * (after - before) / baseline
}

