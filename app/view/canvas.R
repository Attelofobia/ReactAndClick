box::use(
  graphics[par, plot.new, plot.window, symbols],
  grDevices[adjustcolor, hsv],
  shiny[moduleServer, NS, observeEvent],
  shiny[plotOutput, reactiveVal, renderPlot, tagList],
  stats[runif],
  shiny[renderTable, tableOutput],
)

box::use(
  dot = app/logic/dot,
  app/view/controls,
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    controls$ui(ns("controls")),
    plotOutput(ns("board"), width = "600px", height = "400px", click = ns("hit")),
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    config <- config::get(file = "canvas_config.yml")
    radius <- config$dot$radius
    next_dot <- reactiveVal(NULL)
    results <- controls$server("controls", results)$results
    running <- controls$server("controls", results)$running

    observeEvent(running(), {
      next_dot(if (running()) dot$create() else NULL)
    }, ignoreInit = TRUE)

    observeEvent(input$hit, {
      clicked <- Sys.time()
      d <- next_dot()

      if (!is.null(d) && sqrt((input$hit$x - d$x)^2 + (input$hit$y - d$y)^2) <= radius) {
        entry <- data.frame(
          display_time = d$shown,
          time_clicked = clicked,
          difference_ms = as.numeric(difftime(clicked, d$shown, units = "secs")) * config$millisecond_factor
        )
        results(rbind(results(), entry))
        next_dot(dot$create())
      }
    })

    output$board <- renderPlot({
      par(mar = c(0, 0, 0, 0), bg = "#111111")
      plot.new()
      plot.window(xlim = c(0, 600), ylim = c(0, 400), xaxs = "i", yaxs = "i")

      d <- next_dot()
      if (!is.null(d)) {
        # Faint outer circles create the glow; the last one is the dot
        sizes <- c(34, 27, 21, radius)
        alphas <- c(0.1, 0.2, 0.35, 1)
        for (i in seq_along(sizes)) {
          symbols(d$x, d$y, circles = sizes[i], inches = FALSE, add = TRUE,
                  fg = NA, bg = adjustcolor(d$color, alpha.f = alphas[i]))
        }
      }
    })

    results
  })
}