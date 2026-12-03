# Friedman

  Friedman is an R package for students learning to compare numeric measurements.
It answers three questions: How much did a value change? How does that change
compare across groups? What happened between the first and last measurement?

  The package works with your own data frames. It uses base R for calculations
and ggplot2 for plotting. Its benefit for a beginner is that the same three
function calls work when the dataset or column names change.

## Installation

```r
# Run once if remotes is not installed:
# install.packages("remotes")

remotes::install_github("jeremyfoss83/Friedman")
library(Friedman)
```

## Example: Comparing laptop battery modes

  These fictional readings illustrate four one-hour tests. Each run starts at
100% charge. The example demonstrates the package and makes no claim about
the performance of actual laptops.

```r
runs <- data.frame(
  mode  = c("Balanced", "Balanced", "Power saver", "Power saver"),
  start = c(100, 100, 100, 100),
  end   = c(80, 82, 88, 90)
)

runs$change_pct <- percent_change(runs$start, runs$end)
compare_groups(runs, "mode", "change_pct")
```

| Mode | Runs with a measurement | Mean change |
|---|---:|---:|
| Balanced | 2 | −19% |
| Power saver | 2 | −11% |

`percent_change()` calculates the change for each pair of measurements.
`compare_groups()` then summarizes those changes by mode. Its count makes
the sample size visible alongside the mean.

To explore what happened during the first Balanced run:

```r
first_run <- data.frame(
  minutes = c(0, 20, 40, 60),
  battery_pct = c(100, 94, 87, 80)
)

plot_changes(first_run, "minutes", "battery_pct")
```

  The four points show the battery at 100%, 94%, 87%, and 80%. The function
returns a ggplot object, so the user can customize the chart or save it.

## Function behavior and design

- `percent_change(before, after)` accepts paired numeric vectors of equal
  length. A zero starting value produces `NA` for that pair because dividing
  by zero would make its percentage change undefined.
- `compare_groups(data, group, value)` returns a `friedman_summary` S3
  object that also inherits from `data.frame`. Its `print()` method displays
  a labeled summary, and its columns remain available for further analysis.
  Missing measurements are excluded from each group's count and mean.
- `plot_changes(data, time, value)` draws one numeric series over time.
  Supply one row per time point. Duplicate or missing time points produce
  an error so the user can resolve them before plotting.

After loading the package, run `?percent_change`, `?compare_groups`, or
`?plot_changes` for argument details and runnable examples.

## License

GPL-3. See the LICENSE file.

## AI use statement

  I used ChatGPT to help format the functions I proposed in
Assignment 10, troubleshoot the package build, and structure this README and
the fictional battery example. I chose to keep the package general-purpose,
ran the examples in RStudio, checked the numerical and graphical output,
and verified that the package installed and loaded from GitHub.
