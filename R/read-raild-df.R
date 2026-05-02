raild_file <- here::here("data", "teste-raild-list.xlsx")

get_raild_file <- function() {
  rf <- readxl::read_excel(path = raild_file, sheet = "RAILD") |>
    janitor::clean_names()
}


read_raild_from_g <- function(week_file) {
  rf <-
    googledrive::drive_find(
      pattern = week_file,
      type = "spreadsheet"
    ) |>
    googlesheets4::read_sheet(sheet = "RAILD") |>
    janitor::clean_names()
}
