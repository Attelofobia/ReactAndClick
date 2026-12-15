box::use(
  shiny[actionButton, moduleServer, NS, tagList, tags],
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    actionButton(
      ns("new_dot"),
      "Start Test",
      onclick = sprintf("App.showDot('%s')", ns("board"))
    ),
    tags$div(
      tags$canvas(
        id = ns("board"),
        width = 600,
        height = 400,
        style = "background: #111; border-radius: 8px;"
      )
    )
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    # Your reaction times will arrive here later
  })
}