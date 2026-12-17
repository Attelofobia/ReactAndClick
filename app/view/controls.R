box::use(
  shiny[actionButton, moduleServer, NS, observeEvent],
  shiny[reactiveVal, tagList, updateActionButton],
  shiny.router[change_page],
  shiny[observe], 
  shiny.i18n[Translator]
)
box::use(
  app/logic/dataprocessor[is_empty],
  app/logic/translator[i18n],
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  tagList(
    actionButton(ns("canvas_btn"), i18n$t("Start Test")),
    actionButton(ns("result"), i18n$t("See Results"), disabled = TRUE)
  )
}

#' @export
server <- function(id, results) {
  moduleServer(id, function(input, output, session) {
    running <- reactiveVal(FALSE)
    results <- reactiveVal(data.frame())

    observeEvent(input$canvas_btn, {
      running(!running())
      if (running())
        results(data.frame())
        translator <- Translator$new(translation_json_path = "app/translation/translations.json")

        observe({
        translator$set_translation_language(session$userData$lang())
        label <- if (running()) translator$t("End Test") else translator$t("Start Test")
        updateActionButton(session, "canvas_btn", label = label)
        })

      if (!running() && !is_empty(results())) {
        updateActionButton(session, "result", disabled = FALSE)
      }
    })

    observeEvent(input$result, change_page("statistics"))

    list(running = running, results = results)
  })
}