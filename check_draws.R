# Run from the repository root. Keep the recorded export intact for comparison.
check_draws <- function() {
    scratch <- tempfile()
    dir.create(scratch)
    dir.create(file.path(scratch, "data"))
    previous <- setwd(scratch)
    on.exit({
        setwd(previous)
        unlink(scratch, recursive = TRUE)
    })
    input <- "data/review_population.csv"
    output <- "data/review_sample.csv"
    stopifnot(file.copy(file.path(previous, input), input))
    expected <- read.csv(file.path(previous, output))
    script <- file.path(previous, "miscitation_script.R")
    source(script, local = TRUE)
    stopifnot(identical(read.csv(output), expected))

    # A changed column order should not assign a reference to another slot.
    population <- read.csv(input)
    order <- rev(seq_len(ncol(population)))
    write.csv(population[order], input, row.names = FALSE)
    source(script, local = TRUE)
    keys <- c("randid", "keep", "time", "ref_1")
    stopifnot(identical(read.csv(output)[keys], expected[keys]))
}
check_draws()
