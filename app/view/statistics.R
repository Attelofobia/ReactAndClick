box::use(
  shiny[moduleServer, NS, renderTable, tableOutput, tagList],
)

box::use(
  app/logic/dataprocessor,
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    tableOutput(ns("result_table"))
  )
}

#' @export
server <- function(id, results) {
  moduleServer(id, function(input, output, session) {
    output$result_table <- renderTable({
        dataprocessor$format_results(results())
    })
  })
}