# EduTravel Analytics Visualization Case - Starter Code
#
# This file provides basic data loading, cleaning, and example visualizations
# to help you get started with the case analysis. Read through all comments
# carefully and run code section by section.

# ================================
# SECTION 1: SETUP AND PACKAGES
# ================================

# Install and load required packages
# If you're new to R: packages are collections of functions that extend R's capabilities
# The tidyverse includes ggplot2 (for visualization) and dplyr (for data manipulation)

if (!require("tidyverse")) {
  install.packages("tidyverse")
  library(tidyverse)
}

if (!require("lubridate")) {
  install.packages("lubridate")
  library(lubridate)
}

if (!require("scales")) {
  install.packages("scales")
  library(scales)
}

# Optional: Set a theme for consistent plot appearance
theme_set(theme_minimal())

# ================================
# SECTION 2: DATA LOADING
# ================================

# Load the EduTravel dataset
# Make sure the CSV file is in your working directory or adjust the path
raw <- read_csv("data/edutravel_retention_data.csv")

# First look at the data structure
glimpse(edutravel) # Shows variable types and first few values
summary(edutravel) # Basic statistics for all variables

# Check the dimensions
cat(
  "Dataset has",
  nrow(edutravel),
  "observations and",
  ncol(edutravel),
  "variables\n"
)

# ================================
# SECTION 3: DATA CLEANING AND PREPARATION
# ================================

# Convert date columns from character to proper date format
# Note: Some date columns may have missing values (NA)
edutravel <- raw |>
  mutate(
    # Convert date columns from character to date (adjust format as needed)
    Departure.Date = ymd(Departure.Date),
    Return.Date = ymd(Return.Date),
    Deposit.Date = ymd(Deposit.Date),
    FirstMeeting = ymd(FirstMeeting),
    LastMeeting = ymd(LastMeeting),

    # Convert numeric variables that should be factors
    From.Grade = factor(From.Grade),
    To.Grade = factor(To.Grade),
    Days = factor(Days),
    Is.Non.Annual. = factor(Is.Non.Annual., labels = c("Annual", "Non-Annual")),
    Parent.Meeting.Flag = factor(
      Parent.Meeting.Flag,
      labels = c("No Meeting", "Meeting Held")
    ),
    SingleGradeTripFlag = factor(
      SingleGradeTripFlag,
      labels = c("Multi-Grade", "Single Grade")
    ),
    School.Sponsor = factor(
      School.Sponsor,
      labels = c("Not Sponsored", "Sponsored")
    ),

    # Convert the target variable to a factor
    Retained.in.2012. = factor(
      Retained.in.2012.,
      labels = c("Not Retained", "Retained")
    ),

    # Create some useful derived variables
    Trip.Length.Category = case_when(
      Days == "1" ~ "Day Trip",
      Days %in% c("2", "3") ~ "Short Trip",
      Days %in% c("4", "5", "6") ~ "Medium Trip",
      TRUE ~ "Long Trip"
    ),

    # Calculate lead time between deposit and departure (in days)
    Lead.Time.Days = as.numeric(Departure.Date - Deposit.Date),

    # Calculate participation rate (FPP / School Enrollment)
    Participation.Rate = FPP.to.School.enrollment,

    # Group states into regions for easier analysis
    Region.Group = case_when(
      Group.State %in% c("CA", "WA", "OR", "NV", "AK", "HI") ~ "West Coast",
      Group.State %in% c("TX", "OK", "NM", "AZ", "AR", "LA") ~ "Southwest",
      Group.State %in% c("FL", "GA", "SC", "NC", "VA", "TN", "KY", "AL", "MS") ~
        "Southeast",
      Group.State %in% c("NY", "NJ", "PA", "CT", "MA", "VT", "NH", "ME", "RI") ~
        "Northeast",
      Group.State %in% c("IL", "IN", "OH", "MI", "WI", "MN", "IA", "MO") ~
        "Midwest",
      TRUE ~ "Other"
    )
  )

# Check for missing values in key variables
missing_summary <- edutravel |>
  summarise(across(everything(), ~ sum(is.na(.x)))) |>
  pivot_longer(
    everything(),
    names_to = "variable",
    values_to = "missing_count"
  ) |>
  filter(missing_count > 0) |>
  arrange(desc(missing_count))

print("Variables with missing values:")
print(missing_summary)

# Look at the distribution of the target variable
table(edutravel$Retained.in.2012.)
prop.table(table(edutravel$Retained.in.2012.))

# ================================
# SECTION 4: BASIC EXPLORATION EXAMPLES
# ================================

# Example 1: Simple retention rate calculation
# Shows basic data manipulation for retention analysis
edutravel |>
  filter(!is.na(Retained.in.2012.)) |>
  count(Retained.in.2012.) |>
  mutate(percentage = n / sum(n) * 100)

# Example 2: Basic categorical comparison
# Demonstrates fundamental bar chart approach
edutravel |>
  filter(!is.na(Travel.Type)) |>
  ggplot(aes(x = Travel.Type)) +
  geom_bar() +
  labs(
    title = "Distribution of Travel Types",
    x = "Travel Type",
    y = "Number of Groups"
  ) +
  theme_minimal()

# Example 3: Handling missing values
# Shows different approaches to missing data
edutravel |>
  summarise(
    total_groups = n(),
    missing_meetings = sum(is.na(NumberOfMeetingswithParents)),
    missing_percentage = missing_meetings / total_groups * 100
  )

# Example 4: Basic continuous variable exploration
# Demonstrates summary statistics and simple plotting
edutravel |>
  filter(!is.na(Tuition)) |>
  ggplot(aes(x = Tuition)) +
  geom_histogram(bins = 30, alpha = 0.7) +
  labs(
    title = "Distribution of Trip Costs",
    x = "Tuition per Participant",
    y = "Number of Groups"
  ) +
  theme_minimal()

# ================================
# SECTION 5: HELPER FUNCTIONS (Optional to Use)
# ================================

# Function to calculate retention rate by any grouping variable
# This is just one approach - you may find better ways!
calculate_retention_rate <- function(data, group_var) {
  data |>
    filter(!is.na(.data[[group_var]])) |>
    group_by(.data[[group_var]]) |>
    summarise(
      total_groups = n(),
      retained_groups = sum(Retained.in.2012. == "Retained", na.rm = TRUE),
      retention_rate = retained_groups / total_groups * 100,
      .groups = 'drop'
    )
}

# Example usage (delete this if you don't need it):
# retention_by_program <- calculate_retention_rate(edutravel, "MajorProgramCode")

# ================================
# SECTION 6: EXPLORATION HINTS (NOT SOLUTIONS!)
# ================================

# These are just starting points - you need to develop your own approach

# For exploring categorical variables:
# - Use count() to see distributions
# - Consider grouping rare categories
# - Think about meaningful orderings

# For continuous variables:
# - Check for outliers with summary()
# - Consider transformations (log, sqrt) for skewed data
# - Use appropriate binning for visualization

# For retention analysis:
# - Compare means across groups
# - Look for interesting patterns in cross-tabulations
# - Consider creating composite measures

# Key variables to explore for different questions:
cat("Variables to consider by question (just hints, not requirements!):\n\n")

cat("Question 1 (Trip Characteristics):\n")
cat("- Travel.Type, Days, MajorProgramCode\n")
cat("- Program.Code, SPR.Product.Type, SingleGradeTripFlag\n")
cat("- DepartureMonth, Tuition\n\n")

cat("Question 2 (Financial Patterns):\n")
cat("- Tuition, Special.Pay, SPR.Group.Revenue\n")
cat("- FRP.Active, EZ.Pay.Take.Up.Rate\n")
cat("- Total.Discount.Pax, FPP\n\n")

cat("Question 3 (School Demographics):\n")
cat("- School.Type, Region, Income.Level, Poverty.Code\n")
cat("- Total.School.Enrollment, SchoolSizeIndicator\n")
cat("- Group.State, CRM.Segment\n\n")

cat("Question 4 (Customer Engagement):\n")
cat("- Parent.Meeting.Flag, NumberOfMeetingswithParents\n")
cat("- FirstMeeting, LastMeeting, DifferenceTraveltoFirstMeeting\n")
cat("- Initial.System.Date, Departure.Date\n\n")

cat("Question 5 (Operational Success):\n")
cat("- FPP, Total.Pax, Cancelled.Pax\n")
cat("- FPP.to.PAX, FPP.to.School.enrollment\n")
cat("- SPR.Group.Revenue, Total.Discount.Pax\n\n")

# ================================
# SECTION 7: COMMON CHALLENGES TO CONSIDER
# ================================

# Challenge 1: Overplotting with 2,392 observations
# Some techniques to research and try:
# - Alpha transparency: geom_point(alpha = ?)
# - Jittering for categorical data: geom_jitter()
# - Different geom types: geom_bin2d(), stat_density_2d()
# - Sampling for exploration: sample_n()

# Challenge 2: Many categorical levels
# Group.State has 35+ levels - this could be a problem!
# Research these approaches:
# - Grouping rare categories with case_when()
# - Focusing on top categories with slice_max()
# - Using coord_flip() for label readability
# - Faceting instead of cramming everything into one plot

# Challenge 3: Wide range of values
# Tuition ranges from $376 to $2,350+ - huge range!
# Consider these solutions:
# - Log transforms: scale_x_log10()
# - Filtering outliers: filter()
# - Binning continuous variables into categories
# - Using appropriate axis breaks

# Challenge 4: Missing values
# Many variables have NAs - you need to handle these thoughtfully
# Options to explore:
# - Explicit filtering: filter(!is.na(variable))
# - Showing missingness as a category
# - Using complete.cases() for multiple variables
# - Considering whether missingness is meaningful

# Example of checking missing value patterns:
edutravel |>
  summarise(across(everything(), ~ sum(is.na(.x)))) |>
  pivot_longer(
    everything(),
    names_to = "variable",
    values_to = "missing_count"
  ) |>
  filter(missing_count > 0) |>
  arrange(desc(missing_count)) |>
  slice_head(n = 10) # Show top 10 variables with missing values

# ================================
# SECTION 8: FRAMEWORK APPLICATION REMINDERS
# ================================

# When designing visualizations, explicitly consider:

# Munzner's What/Why/How Framework:
# WHAT: What data are you showing? (attributes, data types)
# WHY: What is the user's goal? (discover patterns, compare groups, etc.)
# HOW: What visual encoding best serves the goal?

# Effectiveness Ranking (from most to least effective):
# 1. Position (x, y coordinates)
# 2. Length
# 3. Angle/Slope
# 4. Area
# 5. Volume
# 6. Color saturation
# 7. Color hue

# Pre-attentive Attributes:
# - Motion, color, form differences are processed automatically
# - Use these for the most important distinctions
# - Don't overuse - creates visual clutter

# Remember: Your goal is to help Rachel Thompson understand customer
# patterns that can inform retention strategies. Focus on actionable insights!

print("Setup complete! You're ready to start your analysis.")
print("Remember to:")
print("1. Start with simple visualizations and iterate")
print("2. Comment your design choices")
print("3. Apply Munzner's framework explicitly")
print("4. Consider your audience (Rachel and the sales team)")
print("5. Handle missing values thoughtfully")
