library(shiny)

f <- function(x) g(x) # 193
g <- function(x) h(x) # 194
h <- function(x) {
    as.numeric(x) * 2
} # as.numeric(x)

ui <- fluidPage(
  selectInput("n", "N", 1:10),
  plotOutput("plot")
)
server <- function(input, output, session) {
  output$plot <- renderPlot({
    n <- f(input$n) # 192
    plot(head(cars, n))
  }, res = 96)
}
shinyApp(ui, server)


