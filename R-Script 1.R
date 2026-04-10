# To kow your working directory

getwd()

# Writing a vector of numbers

x=c(5,6,7)

#Writing it in another way (<-) the arrow is equivalent to the (=)

x<-c(5,6,7)

##[1] is the element number
c(500:539)

## To get the SUM
sum(x)

##To get mean 
mean(x)

## Assign a name to the mean

x_Bar<-mean(x)

## R is case sensitive (Capital letters are different from small letters)
##Vector can be vector of attributes

Body_Style=c("Sedan", "SUV", "Truck", "Other")

Body_Style

##Try with small letters, it will give you an error
body_style

##Create another factor variable
x <- factor(c("A","B","A","C"))
str(x)
levels(x)
class(x)

##To generate a random sample 

My_sample<-sample(0:1000,5)

My_sample

##Click ctrl+c on the clipboard, then write the following command, \t means that 

Maternity=read.table(file="clipboard",sep="\t",header=TRUE)

x<-Maternity_1$`LOS Hours`

mean(x)
sd(x)


LowerLim <- mean(x) + qt(0.025, length(x) - 1) * sd(x) / sqrt(length(x))
UpperLim <- mean(x) + qt(0.975, length(x) - 1) * sd(x) / sqrt(length(x))

LowerLim
UpperLim


mean(x) + qt(c(0.025, 0.975), length(x) - 1) * sd(x) / sqrt(length(x))


###Try another data

download.file("http://www.openintro.org/stat/data/ames.RData", destfile = "ames.RData")
load("ames.RData")
View(ames)

##Types of variables
str(ames)
head(ames)
dim(ames)
names(ames)
summary(ames)

##Different categories of factor variable
levels(ames$MS.Zoning)

table(ames$MS.Zoning)

population <- ames$Gr.Liv.Area

population
samp <- sample(population, 1000)
samp
hist(samp)
sample_mean <- mean(samp)
se <- sd(samp) / sqrt(60)

lower <- sample_mean - 1.96 * se
upper <- sample_mean + 1.96 * se
c(lower, upper)
