#' Plot a numeric measurement over time
#'
#' @param data A data frame containing one series of measurements.
#' @param time The time column name, in quotes. Use numeric periods,
#'   dates, or date-times, with one row per time point.
#' @param value The numeric measurement column name, in quotes.
#' @return A ggplot object that can be displayed or customized.
#' @examples
#' readings <- data.frame(day = c(1, 2, 3), temperature = c(21, 24, 22))
#' plot_changes(readings, "day", "temperature")
#' @export
plot_changes <- function(data, time, value) {
  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }
  for (column in list(time, value)) {
    if (!is.character(column) || length(column) != 1L ||
        !column %in% names(data)) {
      stop("Provide each column name in quotes and check its spelling.")
    }
  }

  times <- data[[time]]
  values <- data[[value]]

  if (!is.numeric(times) && !inherits(times, c("Date", "POSIXct"))) {
    stop("Use a numeric, Date, or POSIXct time column.")
  }
  if (!is.numeric(values)) {
    stop("The measurement column must be numeric.")
  }
  if (anyNA(times) || anyDuplicated(times) > 0L) {
    stop("Use one row per time point, with no missing times.")
  }

  ggplot2::ggplot(data, ggplot2::aes(x = !!as.name(time),
                                     y = !!as.name(value))) +
    ggplot2::geom_line() +
    ggplot2::geom_point() +
    ggplot2::labs(x = time, y = value) +
    ggplot2::theme_minimal()
}
