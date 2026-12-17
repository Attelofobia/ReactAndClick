box::use(
    grDevices[hsv],
    stats[runif],
)

#' @export
create <- function() {
    config <- config::get(file = "canvas_config.yml")
    dot <- config$dot

    list(
        x = runif(dot$count, dot$min, dot$x_max), 
        y = runif(dot$count, dot$min, dot$y_max), 
        color = hsv(runif(1), dot$saturation, dot$value),
        shown = Sys.time()
    )
}