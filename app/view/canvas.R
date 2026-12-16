box::use(
  graphics[par, plot.new, plot.window, symbols],
  grDevices[adjustcolor, hsv],
  shiny[actionButton, updateActionButton, moduleServer, NS, observeEvent],
  shiny[plotOutput, reactiveVal, renderPlot, tagList],
  stats[runif],
  shiny[renderTable, tableOutput],
  shiny.router[change_page]
)


radius <- 15

random_dot <- function() {
  list(
    x = runif(1, 40, 560), 
    y = runif(1, 40, 360), 
    color = hsv(runif(1), 0.8, 1),
    shown = Sys.time()
  )
}

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    actionButton(ns("start"), "Start Test"),
    actionButton(ns("end"), "End Test", disabled = TRUE),
    actionButton(ns("result"), "See Results", disabled = TRUE),
    plotOutput(ns("board"), width = "600px", height = "400px", click = ns("hit")),
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    dot <- reactiveVal(NULL)
    results <- reactiveVal(data.frame())

    start_test <- function() {
      dot(random_dot())
      updateActionButton(session, "start", disabled = TRUE)
      updateActionButton(session, "end", disabled = FALSE)
    }

    end_test <- function() {
      updateActionButton(session, "start", disabled = FALSE)
      updateActionButton(session, "end", disabled = TRUE)
      if (nrow(results()) > 0) {
        updateActionButton(session, "result", disabled = FALSE)
      }
    }

    display_results <- function() {
      change_page("statistics")
    } 

    observeEvent(input$start, start_test())
    observeEvent(input$end, end_test())
    observeEvent(input$result, display_results())

    observeEvent(input$hit, {
      clicked <- Sys.time()
      d <- dot()

      if (!is.null(d) && sqrt((input$hit$x - d$x)^2 + (input$hit$y - d$y)^2) <= radius) {
        entry <- data.frame(
          display_time = d$shown,
          time_clicked = clicked,
          difference_ms = as.numeric(difftime(clicked, d$shown, units = "secs")) * 1000
        )
        results(rbind(results(), entry))
        dot(random_dot())
      }
    })

    output$board <- renderPlot({
      par(mar = c(0, 0, 0, 0), bg = "#111111")
      plot.new()
      plot.window(xlim = c(0, 600), ylim = c(0, 400), xaxs = "i", yaxs = "i")

      d <- dot()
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