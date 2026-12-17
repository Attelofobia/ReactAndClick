box::use(
  shiny[observeEvent, actionButton, moduleServer, NS, renderTable, tableOutput, tagList],
  shiny.router[change_page],
)

box::use(
  app/logic/dataprocessor,
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    actionButton(ns("return_btn"), "Return to Test"),
    tableOutput(ns("result_table"))
  )
}

#' @export
server <- function(id, results) {
  moduleServer(id, function(input, output, session) {
    observeEvent(input$return_btn, change_page("/"))
    output$result_table <- renderTable({
        dataprocessor$format_results(results())
    })
  })
}