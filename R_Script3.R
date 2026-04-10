
install.packages("BSDA")
library(BSDA)
# set seed
set.seed(1)

# generate sample data
sampledata <- rnorm(100, 10, 10)

z.test<-z.test(sampledata, mu = 10, sigma.x = 10)


ls(z.test)

z.test

install.packages("openintro")
library(openintro)

data(ames)

##Selecting rows and columns from datasets
  #`dataset[rows , columns]` | general structure 
  # `dataset[rows , ]`        | all columns       
  #`dataset[ , columns]`     | all rows          
  # `dataset[ , ]`            | entire dataset    
  
trial1<-ames[1:5,]

trial1<-ames[,1:5]

trial1<-ames[1:5,1:5]

trial1<-ames[,]

set.seed(1)

sampledata <- sample(ames, 100)

dim(ames) ##Dimension of data

nrow(ames) #Number of rows

ncol(ames) #Number of columns

sampledata <- ames[sample(nrow(ames), 100), ]         #Taking sample from data frame


##Mean and stadard deviation of house price (population)
mean(ames$price)
sd(ames$price)

z_test<-z.test(sampledata$price,
       mu = 180796.1,
       sigma.x =79886.69,
       conf.level = 0.95)

z_test

# set seed
set.seed(1)

# generate some sample data (r. sample from normal dist, with mean 10, and std 10)
sampledata <- rnorm(100, 10, 10)

t.test(sampledata)

# check the type of the outcome produced by t.test
typeof(t.test(sampledata))
#> [1] "list"

# display the list elements produced by t.test
ls(t.test(sampledata))
#>  [1] "alternative" "conf.int"    "data.name"   "estimate"    "method"     
#>  [6] "null.value"  "p.value"     "parameter"   "statistic"   "stderr"
#>  
t.test(sampledata)$"conf.int"

