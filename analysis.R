# Sales Analysis using R

library(DBI)
library(RMySQL)
library(dplyr)
library(ggplot2)

# Database Connection
con <- dbConnect(RMySQL::MySQL(),
                 dbname = "salesdb",
                 host = "localhost",
                 user = "root",
                 password = "password")

sales_data <- dbGetQuery(con, "SELECT * FROM sales")

# KPI Calculation
total_sales <- sum(sales_data$sales)
total_profit <- sum(sales_data$profit)

print(total_sales)
print(total_profit)

# Monthly Sales Trend
sales_data$order_date <- as.Date(sales_data$order_date)

monthly_sales <- sales_data %>%
  mutate(month = format(order_date, "%Y-%m")) %>%
  group_by(month) %>%
  summarise(total_sales = sum(sales))

ggplot(monthly_sales, aes(x = month, y = total_sales)) +
  geom_line() +
  theme(axis.text.x = element_text(angle = 90))

# Profit by Category
category_profit <- sales_data %>%
  group_by(category) %>%
  summarise(total_profit = sum(profit))

ggplot(category_profit, aes(x = category, y = total_profit)) +
  geom_bar(stat="identity")
