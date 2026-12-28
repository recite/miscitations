misc <- read.csv("data/review_population.csv", stringsAsFactors = FALSE)
slots <- paste0("ref_", 1:15)
stopifnot(
    !anyNA(misc$randid), !anyDuplicated(misc$randid),
    setequal(grep("^ref_[0-9]+$", names(misc), value = TRUE), slots)
)

# Preserve the published column names. time identifies the draw slot, so
# repeated references within a review remain separate rows.
misc_lng <- stats::reshape(
    misc, direction = "long", varying = list(slots), idvar = "randid",
    times = seq_along(slots), timevar = "time", v.names = "ref_1"
)
write.csv(misc_lng, "data/review_sample.csv", row.names = FALSE)
