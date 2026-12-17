box::use(
  shiny[moduleServer, NS, bootstrapPage],
  shiny.router[route, router_ui, router_server],
  shiny[reactiveVal], 
  shiny.i18n[usei18n]
)
box::use(
  app/view/canvas,
  app/view/statistics,
  app/logic/translator[i18n], 
  app/view/language
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  bootstrapPage(
    usei18n(i18n),
    language$ui(ns("language")),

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
    session$userData$lang <- reactiveVal("en")
    language$server("language")

    results <- canvas$server("canvas")

    statistics$server("statistics", results)
  })
}

# TODO - tabs with diagrams