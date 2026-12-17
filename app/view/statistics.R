box::use(
  graphics[abline, boxplot, hist],
  shiny[moduleServer, NS, plotOutput, renderPlot, renderTable, req],
  shiny[tableOutput, tabPanel, tabsetPanel],
  shiny[tagList, actionButton, observeEvent],
  shiny.i18n[Translator],
  shiny.router[change_page],
)
box::use(
  app/logic/dataprocessor,
  app/logic/translator[i18n],
)

#' @export
ui <- function(id) {
  ns <- NS(id)

  actionButton(ns("return_btn"), i18n$t("Return to Test"))
  tabsetPanel(
    tabPanel(i18n$t("Table"), tableOutput(ns("result_table")), value = "table"),
    tabPanel(i18n$t("Over time"), plotOutput(ns("line")), value = "line"),
    tabPanel(i18n$t("Distribution"), plotOutput(ns("histogram")), value = "histogram"),
    tabPanel(i18n$t("Spread"), plotOutput(ns("box")), value = "box")
  )
}

#' @export
server <- function(id, results) {
  moduleServer(id, function(input, output, session) {
    observeEvent(input$return_btn, function() {
      print("return button pressed!")
      change_page("/")

    })
    translator <- Translator$new(translation_json_path = "app/translation/translations.json")

    # Translates plot labels into this session's language
    tr <- function(text) {
      translator$set_translation_language(session$userData$lang())
      translator$t(text)
    }

    times <- function() {
      req(nrow(results()) > 0) # show nothing until there is data
      results()$difference_ms
    }

    output$result_table <- renderTable({
      dataprocessor$format_results(results())
    })

    output$line <- renderPlot({
      ms <- times()
      plot(ms, type = "b", pch = 19, col = "#007bc2",
           xlab = tr("Hit"), ylab = tr("Reaction time (ms)"))
      abline(h = mean(ms), lty = 2) # average
    })

    output$histogram <- renderPlot({
      hist(times(), col = "#007bc2", border = "white", main = NULL,
           xlab = tr("Reaction time (ms)"), ylab = tr("Number of hits"))
    })

    output$box <- renderPlot({
      boxplot(times(), horizontal = TRUE, col = "#007bc2",
              xlab = tr("Reaction time (ms)"))
    })
  })
}