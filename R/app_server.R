app_server <- function(input, output, session) {

  injuries <- vroom::vroom(system.file("neiss/injuries.tsv.gz", package = "injuryExplorer0"))
  products <- vroom::vroom(system.file("neiss/products.tsv", package = "injuryExplorer0"))

  product_choices <- setNames(products$prod_code, products$title)
  body_part_choices <- sort(unique(injuries$body_part))

  updateSelectInput(session, "product", choices = product_choices)
  updateSelectInput(session, "body_part", choices = body_part_choices)

  filtered_data <- reactive({
    injuries %>% dplyr::filter(prod_code == input$product)
  })

  output$diag_table <- renderTable({
    filtered_data() %>% dplyr::count(diag, wt = weight, sort = TRUE)
  })

  output$body_table <- renderTable({
    filtered_data() %>% dplyr::count(body_part, wt = weight, sort = TRUE)
  })

  output$age_sex_plot <- renderPlot({
    filtered_data() %>%
      dplyr::count(age, sex, wt = weight) %>%
      ggplot2::ggplot(ggplot2::aes(age, n, color = sex)) +
      ggplot2::geom_line()
  })

  output$narrative_table <- DT::renderDT({
    filtered_data() %>%
      dplyr::filter(body_part == input$body_part)
  })

  output$extra_plot <- renderPlot({
    injuries %>%
      dplyr::count(body_part, wt = weight) %>%
      ggplot2::ggplot(ggplot2::aes(body_part, n)) +
      ggplot2::geom_col()
  })
}