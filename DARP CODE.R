
library(readxl)
data <- read.csv("C:\\Users\\paras\\Downloads\\darp project\\RA2019_A1 (1).csv")
View(data)

names(data) <- c("Year", "Total_Accidents", "Persons_Killed", "Persons_Injured", 
                 "Population", "Total_Vehicles", "Road_Length", 
                 "Accidents_per_Lakh_Pop", "Accidents_per_10k_Vehicles", "Accidents_per_10k_Km_Road", 
                 "Killed_per_Lakh_Pop", "Killed_per_10k_Vehicles", "Killed_per_10k_Km_Road", 
                 "Injured_per_Lakh_Pop", "Injured_per_10k_Vehicles", "Injured_per_10k_Km_Road")


data$Year <- as.numeric(as.character(data$Year))
data <- na.omit(data)

print("Summary of Total Accidents:")
summary(data$Total_Accidents)

boxplot(data$Total_Accidents, 
        main = "Boxplot of Total Accidents", 
        ylab = "Number of Accidents", 
        col = "lightblue")



barplot(data$Total_Vehicles, 
        names.arg = data$Year, 
        col = "lightgreen", 
        main = "Growth of Registered Vehicles", 
        ylab = "Total Vehicles (in thousands)", 
        las = 2)

hist(data$Persons_Killed, 
     main = "Histogram of Persons Killed", 
     xlab = "Number of Deaths", 
     col = "salmon", 
     breaks = 10)


plot(data$Road_Length, data$Total_Accidents, 
     main = "Bivariate: Road Length vs Total Accidents",
     xlab = "Road Length (in km)", 
     ylab = "Total Accidents",
     col = "blue", pch = 16) # pch=16 makes the dots solid circles

abline(lm(Total_Accidents ~ Road_Length, data = data), col = "red", lwd = 2)

cor_road_acc <- cor(data$Road_Length, data$Total_Accidents)


print(paste("Correlation between Road Length and Accidents:", round(cor_road_acc, 2)))

plot(data$Population, data$Persons_Killed, 
     main = "Bivariate: Population vs Persons Killed",
     xlab = "Total Population", 
     ylab = "Persons Killed",
     col = "darkorange", pch = 16)


abline(lm(Persons_Killed ~ Population, data = data), col = "black", lwd = 2)


cor_pop_kill <- cor(data$Population, data$Persons_Killed)
print(paste("Correlation between Population and Fatalities:", round(cor_pop_kill, 2)))

multi_data <- data[, c("Persons_Killed", "Total_Accidents", "Population", "Total_Vehicles", "Road_Length")]

print("--- MULTIVARIATE CORRELATION MATRIX ---")

cor_matrix <- cor(multi_data)
print(round(cor_matrix, 2)) 
pairs(multi_data, 
      main = "Multivariate Analysis: How Every Variable Interacts",
      pch = 16, 
      col = "darkcyan")

plot(data$Year, data$Killed_per_Lakh_Pop, 
     type = "o", col = "darkred", lwd = 2,
     main = "Danger to Citizens: Deaths per 1 Lakh People", 
     xlab = "Year", ylab = "Deaths per 1 Lakh People")


plot(data$Year, data$Accidents_per_10k_Vehicles, 
     type = "o", col = "darkgreen", lwd = 2,
     main = "Vehicle Safety: Accidents per 10,000 Vehicles", 
     xlab = "Year", ylab = "Accidents per 10k Vehicles")

