box::use(
    app/view/canvas[server]
)

#' @export
format_results <- function(df) {
  if (nrow(df) > 0) {
    df$display_time <- format(df$display_time, "%H:%M:%OS3")
    df$time_clicked <- format(df$time_clicked, "%H:%M:%OS3")
  }
}

#' @export
is_empty <- function(df) {
  nrow(df) == 0
}