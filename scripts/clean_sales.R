# clean_sales.R
# Purpose: clean the synthetic sales dataset and summarise it by product.
# Input: data/sales_data_dirty.csv   Output: output/sales_data_clean.csv

# Load the data
raw <- read.csv("data/sales_data_dirty.csv", stringsAsFactors = FALSE)
str(raw)

# Check the problems
# Missing products are blank text, so turn them into NA first
raw$Product[raw$Product == ""] <- NA

colSums(is.na(raw))
sum(duplicated(raw))
sum(raw$Quantity <= 0, na.rm = TRUE)

# Clean the data
clean <- raw[!duplicated(raw), ]
clean <- clean[!is.na(clean$Product) & !is.na(clean$Quantity) & clean$Quantity > 0, ]
clean$Revenue <- clean$Quantity * clean$Price

# Summarise by product
summary_by_product <- aggregate(cbind(TotalUnits = Quantity, TotalRevenue = Revenue) ~ Product,
                                data = clean, FUN = sum)
summary_by_product$Orders <- as.vector(table(clean$Product))

summary_by_product

# Save the output
dir.create("output", showWarnings = FALSE)
write.csv(clean, "output/sales_data_clean.csv", row.names = FALSE)
