## Load your packages, e.g. library(targets).
targets::tar_source(c("./packages.R", ".R"))

## Load your R files

## tar_plan supports drake-style targets and also tar_target()
tar_assign(
  {
    base_url <- "https://ftp.ebi.ac.uk/pub/databases/pmc/oa/" |> tar_target()
    pmc_files <- tar_file("data/europe_pmc_filelisting_2.txt")
    pmc_files_to_download <- readLines(pmc_files) |> tar_target()
  }
)
