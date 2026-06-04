app_ui <- function() {

  shiny::fluidPage(
    shiny::titlePanel("ER Injuries Explorer - NEISS Data"),

    shiny::sidebarLayout(
      shiny::sidebarPanel(
        width = 3,

        shiny::selectInput(
          "product",
          label = "Choose a Product:",
          choices = NULL,
          selected = 649
        ),

        shiny::conditionalPanel(
          condition = "input.main_tabs == 'Summaries'",
          shiny::radioButtons(
            "yvar",
            "Show on Y-axis:",
            choices = c(
              "Number of Injuries" = "count",
              "Rate per 10,000 people" = "rate"
            ),
            selected = "count"
          )
        ),

        shiny::conditionalPanel(
          condition = "input.main_tabs == 'Narratives'",
          shiny::selectInput(
            "body_part",
            label = "Choose Body Part:",
            choices = NULL,
            selected = "Head"
          )
        )
      ),

      shiny::mainPanel(
        width = 9,

        shiny::tabsetPanel(
          id = "main_tabs",

          shiny::tabPanel(
            "Summaries",
            shiny::h3("Summary of Injuries"),
            shiny::fluidRow(
              shiny::column(6, shiny::h4("Top Diagnoses"), shiny::tableOutput("diag_table")),
              shiny::column(6, shiny::h4("Top Body Parts"), shiny::tableOutput("body_table"))
            ),
            shiny::h4("Injuries by Age and Sex"),
            shiny::plotOutput("age_sex_plot", height = "420px")
          ),

          shiny::tabPanel(
            "Narratives",
            shiny::h3("Patient Stories"),
            shiny::p("Showing up to 50 recent narratives."),
            DT::DTOutput("narrative_table")
          ),

          shiny::tabPanel(
            "Extra: Age Patterns",
            shiny::h3("Injuries by Age Group"),
            shiny::plotOutput("extra_plot", height = "450px")
          )
        )
      )
    )
  )
}