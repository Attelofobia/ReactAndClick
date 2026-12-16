box::use(
  shiny[div, moduleServer, NS, bootstrapPage],
  shiny.router[make_router, route, router_ui, router_server],
)
box::use(
  app/view/canvas,
  app/view/statistics,
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  bootstrapPage(
    router_ui(
      route("/", canvas$ui(ns("canvas"))),
      route("statistics", statistics$ui(ns("statistics")))
    )
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    router_server()
    results <- canvas$server("canvas")
    statistics$server("statistics", results)
  })
}

# TODO - magic numbers -> config file
# TODO - tabs with diagrams
# TODO - Add internationalization