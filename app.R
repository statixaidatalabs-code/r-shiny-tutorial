# selectInput()
# checkboxGroupInput()
# slideInput()
# dateRangeInput()



library(shiny)
adsl <- data.frame(
  USUBJID = sprintf("SUBJ-%03d", 1:8),
  TRT01A = rep(c("Placebo", "Drug A"), 4),
  SEX = c("F", "F", "M", "F", "F", "F", "M", "F"),
  AGE = c(45, 34, 36, 37, 49, 29,36, 37),
  TRTSDT = as.Date("2026-01-05") + seq(0, 70, by = 10)
)

ui <- fluidPage(
  titlePanel("Clinical Data Exp"),
  selectInput("trt", "Treatment", choices= unique(adsl$TRT01A)),
  checkboxGroupInput("sex", "Sex", choices = unique(adsl$SEX)),
  sliderInput("age", "Age",
              min=min(adsl$AGE), max = max(adsl$AGE), value = range(adsl$AGE)), 
  textOutput("n")
)


server <- function(input, output, session){
  output$n <- renderText({
    keep <- adsl$TRT01A == input$trt &
      adsl$SEX %in% input$sex &
      adsl$AGE >= input$age[1] & 
      adsl$AGE >= input$age[2]
    paste("Subjects : ", sum(keep))
  }
  )
}

shinyApp(ui, server)