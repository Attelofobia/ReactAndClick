box::use(
  shiny[div, moduleServer, NS, observeEvent, selectInput],
  shiny.i18n[update_lang],
  shinyWidgets[pickerInput],
)
box::use(
  app/logic/translator[i18n],
)

flag_option <- function(code, name) {
  sprintf(
    "<img src='https://flagcdn.com/w20/%s.png' alt='' width='20'> %s",
    code, name
  )
}

#' @export
ui <- function(id) {
  ns <- NS(id)

  div(
    style = "display: flex; justify-content: flex-end; padding: 8px;",
    pickerInput(
      ns("lang"),
      label = i18n$t("Language"),
      choices = c("English" = "en", "Deutsch" = "de"),
      selected = "en",
      choicesOpt = list(
        content = c(
          flag_option("gb", "English"), 
          flag_option("de", "Deutsch")
        )
      ),
      width = "160px"
    )
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    observeEvent(input$lang, {
      session$userData$lang(input$lang)
      update_lang(input$lang, session)
    })
  })
}