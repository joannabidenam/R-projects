# R project 1

##Exploratory analysis

str(retail_sales_dataset) # To understand the structure of the dataset
summary(retail_sales_dataset) # To get the statistical summary of all the columns
##Descriptive analysis

#Let's calculate the Variance and the Standard deviation of Age, Quantity, Price per Unit and Total amount
#Variance and standard deviation of Age
var(retail_sales_dataset$Age)
sd(retail_sales_dataset$Age)

#Variance and standard deviation of Quantity
var(retail_sales_dataset$Quantity)
sd(retail_sales_dataset$Quantity)

#Variance and standard deviation of Price per unit
var(retail_sales_dataset$`Price per Unit`)
sd(retail_sales_dataset$`Price per Unit`)

#Variance and standard deviation of Total amount
var(retail_sales_dataset$`Total Amount`)
sd(retail_sales_dataset$`Total Amount`)

##Correlation 
# 1. Correlation of Price per unit(x) vs Total amount(y)
cor(retail_sales_dataset["Price per Unit"], retail_sales_dataset["Total Amount"])

# 2. Correlation of Quantity(x) vs Total amount(y)
cor(retail_sales_dataset["Quantity"], retail_sales_dataset["Total Amount"])
 
# 3. Correlation of Age(x) vs Total amount(y)
cor(retail_sales_dataset["Age"], retail_sales_dataset["Total Amount"])

# 4. Correlation of Quantity(x) vs Price per Unit(y)
cor(retail_sales_dataset["Quantity"], retail_sales_dataset["Price per Unit"])

# 5. Correlation of Age(x) vs Price per Unit(y)
cor(retail_sales_dataset["Age"], retail_sales_dataset["Price per Unit"])

# 6. Correlation of Age(x) vs Quantity(y)
cor(retail_sales_dataset["Age"], retail_sales_dataset["Quantity"])

#Let's generate a random sampling of the different age from the dataset

sample(retail_sales_dataset$Age,100)

##Questions that we want to answer in this project 

#1. How many customer do we have in total?
#2. How many category do we have how many products per category?
#3. What is the frequency of the Age in general
#4. What is the total amount per category?
#5. How many customer do we have per gender

##Solving the questions and ploting

#1. How many customer do we have in total?
length(unique(retail_sales_dataset$`Customer ID`))
#Ans: We have 1000 row with 1000 unique customer ID

#2. How many category do we have how many products per category?
length(unique(retail_sales_dataset$`Product Category`))
unique(retail_sales_dataset$`Product Category`)
#Ans: We have 3 different products categories: Beauty, Clothing and Electronics.

counts <- table(retail_sales_dataset$`Product Category`)
barplot(counts,
        main = "Product Categories",
        xlab = "Category",
        ylab = "Count",
        col = c("lightblue", "pink", "lightyellow"),
        las = 2)

#3. What is the frequency of the Age 
hist(retail_sales_dataset$Age,
     main = "Age Distribution",
     xlab = "Age",
     ylab = "Frequency",
     col = "lightblue")

#4. What is the total amount per category?
sales_per_category <- tapply(retail_sales_dataset$`Total Amount`,
                             retail_sales_dataset$`Product Category`,
                             sum)
barplot(sales_per_category,
        main = "Total Sales per Category",
        xlab = "Category",
        ylab = "Total Amount",
        col = c("lightblue", "pink", "lightyellow"),
        las = 2)

#5. How many customer do we have per gender
gender <- table(retail_sales_dataset$Gender)
barplot(gender,
        main = "Customers per Gender",
        xlab = "Gender",
        ylab = "Count",
        col = c("pink","lightblue"),
        las = 2)
