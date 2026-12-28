# Shared HTML helpers for the website's Quarto pages.

icon_link <- function(
  icon = NULL,
  text = NULL,
  url = NULL,
  class = "icon-link",
  target = "_blank"
) {
  label <- text

  if (!is.null(icon)) {
    label <- htmltools::tagList(
      htmltools::tags$i(class = icon, `aria-hidden` = "true"),
      if (!is.null(text)) " ",
      text
    )
  }

  htmltools::tags$a(
    href = url,
    label,
    class = class,
    target = target,
    rel = "noopener"
  )
}
