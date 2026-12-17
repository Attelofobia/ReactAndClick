box::use(
  shiny.i18n[Translator],
)

#' @export
i18n <- Translator$new(translation_json_path = "app/translation/translations.json")
i18n$set_translation_language("en")