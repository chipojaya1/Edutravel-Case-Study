# EduTravel Case Assignment

### Important Dates

- **Presentations**: Monday, September 22, 2025 (in class)
- **Written Analysis**: Monday, September 29, 2025 (4:00 PM)

## Assignment Overview

This case focuses on visualization design using customer retention data from EduTravel, a specialized travel company organizing educational trips for middle and high school students. You will create static visualizations using ggplot2, making deliberate encoding choices and justifying your design decisions using visualization frameworks from class.

The dataset contains 2,392 customer groups with 56 variables including trip characteristics, school demographics, financial information, and customer retention outcomes.

## Team Presentation Assignments

### Presenting Teams - 8 minutes + 2 minutes Q&A

- **Team 4**: Question 1 - Customer Retention Patterns Across Trip Characteristics
- **Team 5**: Question 2 - Financial Engagement and Payment Behavior Analysis
- **Team 6**: Question 3 - School Demographics and Market Segmentation

### Non-Presenting Teams

- Attend all presentations and participate in Q&A
- Complete written analysis only (no presentation required)

## Case Questions

_Choose One of the following three questions for Part 1 of Written Analysis. Presenting teams will use their assigned question for their presentation._

### Question 1: Customer Retention Patterns Across Trip Characteristics

EduTravel offers diverse educational programs ranging from single-day local trips to week-long international experiences. Analyze how customer retention varies across trip characteristics including duration, travel type, program codes, and departure timing. What visualization approaches best reveal the relationship between trip features and retention? Consider the challenge of encoding both categorical program types and continuous variables like duration. How do seasonal patterns interact with retention outcomes?

**Visualization challenges**: Categorical encoding, seasonal patterns, overplotting with 2,392 observations, comparing retention rates across multiple trip dimensions.

### Question 2: Financial Engagement and Payment Behavior Analysis

EduTravel's revenue model involves complex payment structures including tuition, fundraising programs, easy payment plans, and discount passengers. Investigate how financial engagement patterns relate to customer retention. How do different payment behaviors and pricing structures correlate with loyalty? What's the most effective way to visualize the relationship between financial metrics and retention while handling the wide range of values (tuition from hundreds to thousands of dollars)?

**Visualization challenges**: Wide-ranging continuous variables, multiple financial metrics simultaneously, correlation patterns, handling extreme values and outliers.

### Question 3: School Demographics and Market Segmentation

EduTravel serves schools across different regions, poverty levels, school types, and enrollment sizes. Analyze how school characteristics influence both trip participation and retention patterns. Which demographic factors best predict customer loyalty? How do you effectively visualize the relationship between multiple categorical school characteristics and retention outcomes? Consider approaches for showing participation rates (FPP to enrollment ratios) across different school segments.

**Visualization challenges**: Multiple categorical variables, ratio calculations, geographic patterns, market segmentation visualization, avoiding misleading comparisons across school sizes.

_All teams must answer the following two questions in their written analysis._

### Question 4: Customer Engagement and Meeting Patterns

Educational trip organization involves extensive parent and school coordination, reflected in meeting patterns, lead times, and engagement levels. EduTravel tracks parent meetings, response patterns, and timeline variables that may indicate engagement strength. Develop visualizations that reveal how customer engagement behaviors relate to retention and trip success. How do you effectively show temporal patterns (lead times between deposits, meetings, and travel dates) alongside categorical outcomes? What encoding strategies best reveal the relationship between engagement intensity and loyalty?

**Visualization challenges**: Temporal relationships, engagement intensity measurement, combining time-based and categorical data, showing causation vs correlation patterns.

### Question 5: Operational Success and Group Formation

EduTravel's business model depends on achieving viable group sizes while managing cancellations and discounted passengers. Using variables like total passengers, cancelled passengers, final paying participants (FPP), and discount passengers, create visualizations that reveal operational success patterns and their relationship to retention. How do you visualize the balance between group size, revenue per participant, and customer satisfaction? What approach best shows the trade-offs between group composition and long-term customer relationships?

**Visualization challenges**: Multi-dimensional success metrics, trade-off visualization, group size distributions, ratio comparisons, operational efficiency indicators.

## Written Analysis Requirements

### All Teams Must Submit:

#### Part 1: Deep Analysis of One Question

- **Presenting teams**: Analyze your assigned question (1, 2, or 3)
- **Non-presenting teams**: Choose ANY question from 1, 2, or 3
- Create 2-3 polished visualizations
- Show design iterations and explain refinements
- Justify encoding choices using course frameworks

#### Part 2: Analysis of BOTH Questions

- Complete analysis of Question 4 (Customer Engagement)
- Complete analysis of Question 5 (Operational Success)
- Create 2-3 visualizations for EACH question
- Demonstrate handling/visualizaton of multivariate temporal and operational data

#### Part 3: Reflection on Visualization Design

- What worked well and what didn't?
- Key lessons about encoding effectiveness for educational travel data
- Technical challenges and solutions
- Framework application insights

## Technical Requirements

### Required Tools

- **R and RStudio** (or use provided GitHub Codespace)
- **ggplot2** for all visualizations
- **tidyverse** for data manipulation
- **Quarto** for document creation

### Visualization Types to Consider

- Scatterplots and scatterplot matrices for continuous relationships
- Box plots and violin plots for distributions across categories
- Bar charts and stacked bars for categorical comparisons
- Heatmaps for correlation and cross-tabulation patterns
- Faceted displays for comparing across multiple dimensions
- Line plots for temporal patterns and trends
- Density plots for overlapping distributions

### Code Standards

- Comment your code extensively (assume reader is new to R)
- Use meaningful variable names
- Include your reasoning for design choices in comments
- Make visualizations reproducible
- Handle missing values appropriately

## Starter Files Provided

1. **`edutravel_starter_code.R`** - Basic data loading, cleaning, and visualization examples
2. **`case_analysis_template.qmd`** - Quarto template for written analysis
3. **`presentation_template.qmd`** - Quarto template for presentations (presenting teams only)
4. **`data/edutravel_retention_data.csv`** - The dataset (2,392 customer groups, 56 variables)

---

## Evaluation Criteria

### Visualization Design (50%)

- Appropriate encoding choices (position, color, size, shape, faceting)
- Effective handling of data types (continuous vs. categorical vs. temporal)
- Clear visual hierarchy and composition
- Professional appearance (titles, labels, legends, annotations)
- Thoughtful use of color and space

### Technical Implementation (30%)

- Clean, well-commented R code
- Appropriate data transformations and filtering
- Proper use of ggplot2 features and grammar of graphics
- Reproducible analysis with clear data pipeline

### Framework Application (15%)

- Explicit use of Munzner's What/Why/How framework
- Reference to perceptual principles (pre-attentive attributes, effectiveness ranking)
- Justification of design decisions with visualization theory
- Discussion of design alternatives and trade-offs

### Communication (5%)

- Clear explanation of analytical approach
- Logical flow from data question to visual design
- Professional presentation of findings

---

## What I'm Looking For

### DO Focus On:

- **Visualization design rationale** - Why did you choose this encoding over alternatives?
- **Technical implementation details** - How did you handle overplotting, missing data, outliers?
- **Iterative design process** - Show 2-3 versions with progressive improvements
- **Framework application** - Explicit references to Munzner's taxonomy and perceptual principles
- **Data-driven insights** - What patterns emerge from your visualizations?

### DON'T Focus On:

- Business strategy recommendations beyond what visualizations reveal
- Statistical modeling or hypothesis testing
- Interactive features or animated visualizations
- External industry research or competitive analysis
- Detailed financial projections or business planning

---

## Tips for Success

1. **Start with exploration**: Try multiple visualization types before settling on final designs
2. **Handle the data complexity**: 2,392 observations with many categorical variables require careful encoding choices
3. **Iterate deliberately**: Each revision should solve a specific visual problem
4. **Use frameworks explicitly**: Quote Munzner and perceptual principles in your justifications
5. **Comment extensively**: Explain every design choice in your code
6. **Consider your audience**: Rachel Thompson needs insights she can act on with her sales team
7. **Mind the missing data**: Some variables have substantial missing values - address this in your visualizations
8. **Watch for spurious patterns**: Don't over-interpret noise in the data

---

## Technical Notes

### Data Handling

- The dataset includes 56 variables with different missing value patterns
- Financial variables span wide ranges (tuition: $376-$2,350)
- Categorical variables have many levels (e.g., Group.State has 35+ states)
- Temporal variables need date parsing and lead-time calculations

### Common Challenges

- **Overplotting**: With 2,392 points, use transparency, jittering, or binning
- **Category proliferation**: Consider grouping rare categories or using "Other"
- **Scale differences**: Financial and count variables need different treatments
- **Missing values**: Decide whether to exclude, impute, or explicitly show missingness

---

## Submission Instructions

### Presenting Teams

- Be ready to present at start of class
- Focus on design iteration and decision-making process
- Have backup visualizations in case of technical issues
- Practice timing: 8 minutes for content, 2 minutes for questions

### All Teams

- Submit `case_analysis.qmd` and rendered HTML file
- Include all code in the Quarto document
- Ensure reproducibility (we will run your code with the original dataset)
- Submit via course management system by 6:00 PM

### Quarto Rendering Instructions (RStudio)

To render Quarto documents in this project using RStudio:

1. Open the desired `.qmd` file (e.g., `case_analysis_template.qmd` or `presentation_template.qmd`).
2. Click the **Render** button at the top of the editor


### Upload to Blackboard

- Zip the entire project folder including:
  - `case_analysis.qmd`
  - Code files (if separate)
  - Rendered HTML file
  - Any additional files (images, data transformations)
  - Any additional files created by Quarto rendering

**You are welcome to use the team repository in GitHub Codespaces and Codespace environment for your work. However, you will still have to download and submit the final files as a zip file to Blackboard.**   

---

## Academic Integrity

- Teams may discuss approaches but must create unique visualizations and analyses
- Cite any external resources, examples, or inspiration
- Code should be your team's original work
- Use of AI tools must be disclosed with specific prompts and outputs shared
- When in doubt about collaboration boundaries, ask before submission
