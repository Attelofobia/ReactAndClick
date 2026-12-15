box::use(
  shiny[bootstrapPage, moduleServer, NS],
)
box::use(
  app/view/dots,
)

#' @export
ui <- function(id) {
  ns <- NS(id)
  bootstrapPage(
    dots$ui(ns("dots"))
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    dots$server("dots")
  })
}