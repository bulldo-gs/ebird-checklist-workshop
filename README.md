# Was a robin counted on this checklist?

An atlas trainer has six observer submissions from five fictional visits. Two birders shared one checklist. On another visit the observer recorded an American Robin as **X**. Which visits count as detections, and where can you actually report an abundance?

[Download the classroom kit](https://github.com/bulldo-gs/ebird-checklist-workshop/releases/download/v1.0.0/checklist-workshop.zip) · [Read the field trainer’s lesson](https://bulldo.gs/field-notes/check-ebird-record-format-field-cards/#robin-checklists)

## Use the exercise in Sheets

Import **robin-checklists.xlsx** into Google Sheets and open **Review**. Green cells hold the practice inputs. Ask a partner to explain the difference between the blank raw entry on LAB-C and the same blank on LAB-D. Compare against these five outcomes:

| Visit | Focal record | Interpretation |
| --- | --- | --- |
| LAB-A | X | American Robin detected, count unknown |
| LAB-G | 3 | Two copies of one shared group checklist, count three once |
| LAB-C | No robin on a complete list | Non-detection for this survey, derived abundance 0 |
| LAB-D | No robin on an incomplete list | Focal status and abundance unknown |
| LAB-E | 2 on an incomplete list | Two robins reported, even though other birds may have been left off |

For the trainer’s correction, the fictional observer confirms that LAB-D was complete. Change **Review!B5** from FALSE to TRUE. Leave C5 empty. The last column now shows 0. Change it back to see the withheld result. A derived zero says the observer did not detect the focal species during that visit. It cannot establish that the species was absent from the area.

## Reproduce the results with Cornell’s auk package

Extract the ZIP, install R and the package with `install.packages("auk")`, and in the extracted directory run:

```sh
Rscript review.R
```

The script reads **observations.tsv** and **sampling.tsv** using `read_ebd()` and `read_sampling()`. Both identify the fictional shared group from its group identifier. It runs `auk_zerofill()` on complete checklists, retains explicit observations on incomplete lists, and leaves unreported incomplete-list values unknown. Compare **robin-review.csv** by checklist ID. To repeat the correction in R, set ALL SPECIES REPORTED to 1 for LAB-D in both source TSVs and rerun.

This fixed-species exercise uses only unambiguous species-level rows. Shared group IDs are one reason for duplicate rows. The East Bay Regional Park District’s NatureCheck report also describes a study-specific same-location/same-day filter; that is a different decision. Its bird-analysis methods discuss completeness, detectability and duplication on printed page 35. These original location-free training records are not for submission to eBird. The kit contains no EBD download, institutional field data, or copy of the R package.

[East Bay Regional Park District, NatureCheck appendices, PDF page 37](https://www.ebparks.org/sites/default/files/NatureCheck-Appendices-FINAL.pdf#page=37) · [Cornell’s checklist zero-filling guidance](https://cornelllabofornithology.github.io/auk/reference/auk_zerofill.html) · [eBird on count estimates and X](https://support.ebird.org/en/support/solutions/articles/48000838845-how-to-count-birds)
