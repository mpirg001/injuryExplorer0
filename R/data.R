injuries <- vroom::vroom(
  system.file("neiss/injuries.tsv.gz", package = "injuryExplorer0"),
  show_col_types = FALSE
)

products <- vroom::vroom(
  system.file("neiss/products.tsv", package = "injuryExplorer0"),
  show_col_types = FALSE
)