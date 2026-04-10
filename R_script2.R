getwd()


download.file("http://www.openintro.org/stat/data/ames.RData", destfile = "ames.RData")
load("ames.RData")
population <- ames$Gr.Liv.Area
population
samp <- sample(population, 60)
samp

sample_mean <- mean(samp)
se <- sd(samp) / sqrt(60)

lower <- sample_mean - 1.96 * se
upper <- sample_mean + 1.96 * se
c(lower, upper)

install.packages("dplyr")
library(dplyr)
glimpse(ames)

My_Data<-ames


# Pipe operator for the sequence of orders

My_Data<-My_Data%>%filter(Neighborhood==16 | Neighborhood==9) 

My_Data<-ames%>%filter(Neighborhood=="Blmngtn" | Sale.Condition =="Normal") 

My_Data<-ames%>%filter(Neighborhood==1 | Sale.Condition =="Normal")

save(My_Data,file="My_Data.rda")
load("My_Data.rda")

#To create table with descripive statistics
install.packages("gtsummary")
library(gtsummary)
install.packages("flextable")
library(flextable)
tbl_summary <-ames %>% select(Neighborhood,Sale.Condition,Utilities )%>% tbl_summary(missing = "always",digits=all_categorical() ~ 2)
tbl_summary

#Declare it as flex table to export it to word file
tb1 <- as_flex_table( tbl_summary,include = everything())
tb1
save_as_docx(tb1, path = "Table1.docx")

#Summary table that includes the numerical variables
tbl_summary <-ames %>% select(Neighborhood,Sale.Condition,Utilities,Gr.Liv.Area )%>%tbl_summary(
  statistic = list(
    all_continuous() ~ "{mean} ± {sd}",
    all_categorical() ~ "{n} ({p}%)"
  )
)
tb1 <- as_flex_table( tbl_summary,include = everything(),return_calls = FALSE)
tb1
save_as_docx(tb1, path = "Table1.docx")
save_as_docx(tb1, path = "Table1.docx")

##Note rep(NA, 50): This creates a vector of length 50, filled with NA values (missing values in R).
##This initializes a variable (samp_mean) as an empty container for 50 elements, which can later be filled with computed values.
mean(population)
samp_mean <- rep(NA, 50)
samp_mean
samp_sd <- rep(0, 50)
samp_sd

##Create a loop to assign values (mean and standard deviation) in vector of length 50, we have 50 samples , each sample of size 60
n <- 60
for(i in 1:50){
  samp <- sample(population,n)
  samp_mean[i] <- mean(samp)
  samp_sd[i] <-sd(samp)
}

samp_mean
samp_sd

##Confidence interval for each  of the 50 samples
lower_vector <- samp_mean - 1.96 * samp_sd / sqrt(n)
upper_vector <- samp_mean + 1.96 * samp_sd / sqrt(n)
c(lower_vector[1], upper_vector[1])
plot_ci(lower_vector, upper_vector, mean(population))





