#' Compare a numeric measurement across groups
#'
#' @param data A data frame.
#' @param group The name of the grouping column, in quotes.
#' @param value The name of the numeric measurement column, in quotes.
#' @return A data frame of class friedman_summary with one row per observed
#'   group. The count and mean use nonmissing measurements. Rows with a
#'   missing group are excluded. A group with no measurements has an NA mean.
#' @examples
#' compare_groups(iris, "Species", "Sepal.Length")
#' @export
compare_groups <- function(data, group, value) {
  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }
  for (column in list(group, value)) {
    if (!is.character(column) || length(column) != 1L ||
        !column %in% names(data)) {
      stop("Provide each column name in quotes and check its spelling.")
    }
  }

  values <- data[[value]]
  if (!is.numeric(values)) {
    stop("The measurement column must be numeric.")
  }

  groups <- split(values, data[[group]], drop = TRUE)
  counts <- vapply(groups, function(x) sum(!is.na(x)), integer(1))
  means <- vapply(groups, mean, numeric(1), na.rm = TRUE)
  means[counts == 0L] <- NA_real_

  result <- data.frame(
    group = as.character(names(groups)),
    count = unname(counts),
    mean = unname(means),
    stringsAsFactors = FALSE
  )
  class(result) <- c("friedman_summary", "data.frame")
  result
}

#' Print a Friedman group summary
#'
#' @param x A friedman_summary object returned by compare_groups().
#' @param ... Additional arguments passed to print.data.frame().
#' @return The input object, invisibly.
#' @examples
#' print(compare_groups(iris, "Species", "Sepal.Length"))
#' @export
print.friedman_summary <- function(x, ...) {
  cat("Group comparison\n")
  print.data.frame(x, row.names = FALSE, ...)
  invisible(x)
}
