# Run inside the extracted kit with Rscript review.R
library(auk)
target <- "Turdus migratorius"
effort <- read_sampling("sampling.tsv")
birds <- read_ebd("observations.tsv", rollup = FALSE)

# Both files contain synthetic species-level records. Keep the shared group once.
# Study-specific same-site/day deduplication is a separate scientific decision.
stopifnot(!anyDuplicated(effort$checklist_id))
complete_ids <- effort$checklist_id[effort$all_species_reported]
observed <- birds[birds$scientific_name == target, ]
if (anyDuplicated(observed$checklist_id)) stop("Review duplicate focal-species records.")

# Fill only the complete lists. Preserve explicit detections on incomplete lists.
count <- rep(NA_character_, nrow(effort))
if (length(complete_ids)) {
  if (any(observed$checklist_id %in% complete_ids)) {
    zeros <- auk_zerofill(birds[birds$checklist_id %in% complete_ids, ],
                          effort[effort$checklist_id %in% complete_ids, ],
                          rollup = FALSE)
    complete <- zeros$observations[zeros$observations$scientific_name == target, ]
    count[effort$all_species_reported] <- as.character(
      complete$observation_count[match(complete_ids, complete$checklist_id)])
  } else {
    # auk only expands species present somewhere in its input. Here the fixed
    # focal species was not reported on any of the supplied complete lists.
    count[effort$all_species_reported] <- "0"
  }
}
partial <- observed[!observed$checklist_id %in% complete_ids, ]
i <- !effort$all_species_reported
count[i] <- as.character(partial$observation_count[match(effort$checklist_id[i], partial$checklist_id)])
status <- ifelse(is.na(count), "Unknown on incomplete list",
                 ifelse(count == "X", "Observed, count unknown",
                        ifelse(count == "0", "Not detected on complete list", "Counted")))
abundance <- rep(NA_integer_, length(count))
known <- !is.na(count) & count != "X"
abundance[known] <- as.integer(count[known])
review <- data.frame(checklist = effort$checklist_id, complete = effort$all_species_reported,
                     focal_record = count, interpretation = status, abundance = abundance)
review <- review[order(review$checklist), ]
write.csv(review, "robin-review.csv", row.names = FALSE, na = "")
print(review, row.names = FALSE)
