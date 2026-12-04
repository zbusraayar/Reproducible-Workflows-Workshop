

#https://babeheim.com/2026-11-30-leipzig/.

# ctrl+ enter runs the line you are at. 
5+5
x <- 5 == 5-> x
# assignment operator (<-) and equal operator (=) can both assign stuff but dont use = 

#vectors------------------------------------------------------------------------------
my_vec1 <- c(5, 3, 2, 5)
my_vec1[1] #indexing starts from 1 not 0 
my_vec1[length(my_vec1)]
str(my_vec1)

#if you do operation on my_vec1, it will do it to each element. my_vec1 + 1 just adds 1 to each element. 
my_vec1 + 1
my_vec1 * my_vec1 

#matrix objects: -------------------------------------------------------------------

my_martix = matrix(data = my_vec1, ncol = 2, nrow = 2)
my_martix = matrix(data = my_vec1, ncol = 2, nrow = 2, byrow = TRUE)

help(matrix)

# types or classes-------------------------------------------------------------------

class(5) # will say it is numeric
class(my_vec1) # will say it is numeric again
class(my_martix) #will say it is martix array

my_str_vec = c("banana", "apple", "star fruit")
class(my_str_vec)


#logicals ------------------------------------------------------------------------

5<3
floor(5.3) == 5
round(5.6) == 5


#run the r script from terminal : ~/Desktop $ Rscript Git_course.R


#Missing data --------------------------------------------------------------------------

results <- c(TRUE, FALSE, NA, TRUE)
heights<- c(15, 12, NA, 6, NA)
heights > 10


#OR operator

# for | the order doesnt matter, NA | TRUE is TRUE. 
# for || the order matters. stop("error")|| TRUE is the error but TRUE || stop("error") is TRUE. 

signal1 <- TRUE
signal2 <- FALSE
signal3 <- NA

signal1 | signal2 #TRUE
signal1 | signal3 #TRUE
signal2 | signal3 #NA

#AND Operator

signal1&signal2 #FALSE
signal1&signal3 #NA
signal2&signal3 #FALSE


# any() and all()

my_readings <- c(5.3, 5.1, 3, -5.1, 0)
my_readings > 0 #gives a vector of true and falses
any(my_readings > 0)
all(my_readings > 0)

#is there data missing?

is.na(NA)
is.na(5)
is.na(my_readings) #gives a vector of trues / falses
any(is.na(my_readings)) #gives if there is any NA

#NOT operator:

all(!is.na(my_readings))

any(is.na(my_readings)) == !all(!is.na(my_readings))


#naming conventions ------------------------------------------------------------

myRespondentAge <- 35 #camelCase format
my_respondent_age <- 35 #snake_case format

#another convention in R is separating words with . 
my.respondent.age <- 35 #but fortunately it is not considered bad practice. 

`my respondent age` <- 35 #this works, bc you are using back tick (the button under ESC)



# dataframes and lists ---------------------------------------------------------

#named lists: they are like dicts, they have keys

my_cat <- list(
  name = "Felix", 
  age = 9, 
  sex = "male",
  type = "British Shorthair"
    )


str(my_cat)

my_dog <- list(
  name = "Penelope", 
  age = 3, 
  sex = "female",
  type = "Yorkshire Terrier"
)

#unnamed list: they dont have keys

my_pets <- list(my_cat, my_dog)

length(my_dog)
length(my_pets)

my_fish <- list(
  name = "Nemo",
  sex = NA,
  type = "Clownfish"
)



my_pets <- list(my_fish, my_pets) #it will be nested still, not all pets will be at the same level

str(my_pets)

my_pets <- list(my_fish, my_cat, my_dog) #all pets will be at the equal level

str(my_pets)

#also if you make my_fish a list of lists like the other 2, then they will be at the same level


my_pets <- list(list(my_fish), my_pets)
str(my_pets)



# call elements

my_pets[[2]]
my_cat$name #but you can't do my_pets $ my_cat $ name cuz my_pets is an unnamed list, it doesnt know my_cat exists

#if you cant it to work, you need to do it like this:
my_pets <- list("my_fish"=my_fish, "my_cat"=my_cat, "my_dog"=my_dog)
my_pets $ my_cat $ name

#OR this also works! : 
my_pets <- list(my_fish=my_fish, my_cat=my_cat, my_dog=my_dog)
my_pets $ my_cat $ name


# dataframes are lists! 
# dataframes are lists of vectors but the dimensions need to be the same

my_pets_df <- data.frame(
  name= c("Felix", "Penelope", "Nemo"), 
  age = c(9, 3, NA),
  sex = c("male", "female", "NA"),
  type = c("British Shorthair", "Yorkshire Terrier", "Clownfish")
)



my_pets_df $ name [1] #gives 1st element in name vec, class = character vector
my_pets_df [["name"]] # gives all elements in name vec, equal to using the $, class = char vec
my_pets_df["name"] # gives the 1st col, also with the header, class = dataframe
                   #using single bracket gives you the subset and preserves the class. 
                   #if its a df, it gives df, if list, gives list

#matrix notation also works [row, col]


my_pets_df [1,]
my_pets_df[,1]
dim(my_pets_df) #gives the dimensions of the dataframe or matrix, doesnt work on lists. row col


#how do you get the number of cells in a matrix or df? product or a vector funct:
prod(dim(my_pets_df))

sum(my_vec1) # sums all elements, only works on numeric vectors
diff(my_vec1) # gives the difference from one element to the next. 

#loops and ifs -----------------------------------------------------

i <- 1
while (i <= 10) {
  print(i)
  i <- i+1
}

my_blood_pressure <- 100

if (my_blood_pressure > 150) {
  print("too high")
} else if (my_blood_pressure < 80) {
  print("too low")
} else {
  print("everything is ok")
}



#exercise, write  a loop and use conditional within the loop. 

#give a num of blood pressure values in a vector, test if they are high, low, normal

blood_pressures <- c(50, 100, 150)

for (i in blood_pressures) {
  if (i >= 150) {
    print("too high")
  } else if (i < 80) {
    print("too low")
  } else {
    print("everything is ok")
  }
  
}


#questions 

#how to make your loop handle NA values, defensive programming. 
#how to combine pets/cases/units with diff or missing variables into a unified data structure?


#https://swcarpentry.github.io/r-novice-gapminder/02-project-intro.html

# get working directory by going to Files > navigate to the directory > settings icon > 
#                                   set as working directory > getwd() to check if it is correct. 

dat <- read.table("gapminder_data.csv", header=TRUE, sep=",")

dat <- read.csv("gapminder_data.csv") # the difference is that the header and separator are already set

str(dat)

head(dat, n=10) # get 1st 10 rows of the df

table (dat$country) #gives all countries, then a number saying how many times a country was mentioned
table (unique(dat$country)) # gives all countries but the number is always 1. cuz unique. 

table (sort(unique(dat$year)))
range(dat$year) # tells you the min and max of a numerical vector. 
min(dat$year)
max(dat$year)

#install.packages("dplyr) #using the CRAN archive

library(dplyr)

#pipes
dat$country|> unique() |> sort() == sort(unique(dat$country))


#summarize example (better than table)

dat_sum <- dat |> 
  summarize(   
  n_row = n(), #command n tells you the sample size
  n_countries = length(unique(country)),
  first_year = min(year),
  last_year= max(year),
  avg_life_exp = mean(lifeExp),
  n_continents = length(unique(continent))
)

#you can also store the whole thing as an object by putting the assignment at the end
dat |> 
  summarize(   #summarize funct also inherits the type, so output will be df
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year= max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_sum


#------------

dat |> 
  group_by(continent) |> 
  summarize( 
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year= max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_continent_sum




dat |> 
  group_by(country) |> 
  summarize(   
    first_year = min(year),
    last_year= max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_country_sum

dat_country_sum

#group by continent first, then year

dat |> 
  group_by(continent, year) |> #group_by(1st group, 2nd group, nth group)
  summarize(   
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_cont_and_year_sum

dat_cont_and_year_sum



dat |> filter(continent == "Asia" #you can only filter by row
  
)|> 
  group_by(continent, year) |> #group_by(1st group, 2nd group, nth group)
  summarize(   
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_asia_sum

dat_asia_sum



#-------

dat |> filter(continent == "Asia" |
                continent == "Africa"
              )|> 
  group_by(year) |> #group_by(1st group, 2nd group, nth group)
  summarize(   
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_aa_sum

dat_aa_sum


dat |> filter(continent %in% c("Asia","Africa") )|>  #you need to use "%in%" here not "in"
  group_by(year) |> #group_by(1st group, 2nd group, nth group)
  summarize(   
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_afas_sum

dat_afas_sum == dat_aa_sum




dat |> filter(continent %in% c("Asia","Africa") )|>  #you need to use "%in%" here not "in"
  group_by(year) |> #group_by(1st group, 2nd group, nth group)
  summarize(   
    n_row = n(), #command n tells you the sample size
    n_countries = length(unique(country)),
    avg_life_exp = mean(lifeExp),
    first_year = min(year),
    last_year= max(year),
    n_continents = length(unique(continent))
  ) |> select(year, avg_life_exp, n_countries) -> gapminder_asia_year_sum #selects which cols to show 


write.csv(gapminder_asia_year_sum , "gapminder_asia_year_summary.csv", row.names=FALSE)

#options for saving pretty tables
libabry(kable)
libarar(officer)



# GG PLOT ----------------------------------


data(iris)

iris
install.packages("ggplot2")
library(ggplot2)

summary(iris)

#hyp: sepal length increases as petal length increases

iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(shape = "square", color = "violetred2")

View(iris) #shows the whole df as a table



#create a plot that compares sepal width and petal width


iris |> ggplot(
  mapping = aes(x = Sepal.Width, y = Petal.Width) 
  
) + geom_point(shape = "triangle", color = "turquoise4")



iris |> filter (Species == "versicolor") -> versicolor_only


View(versicolor_only)


versicolor_only |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(shape = "triangle", color = "darkgreen")




#------------


iris |> ggplot(
  mapping = aes(x = Sepal.Width, y = Petal.Width) 
  
) + geom_point(
  shape = "triangle", color = "turquoise4"
  ) + facet_wrap("Species") #create different plots in the same figure by diff species. 




iris |> mutate( # mutate() appends a new column to rhe end of the df. 
  big_sepal = Sepal.Width > 3.1,
) |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length)
) + geom_point(shape = "circle", color = "darkgreen") + facet_wrap("big_sepal")



#other types of graphs are in a cheat sheet here: 

#https://rstudio.github.io/cheatsheets/data-visualization.pdf



#boxplots are nice if you have one discrete and one continuous var
# hyp: petal widths are larger in some species than others. 

iris |> ggplot(
  mapping = aes(x= Species, y = Petal.Width)) + 
    geom_boxplot()



#distribution of sepal widths , histogram

iris |> mutate(
  mean_sepal_width = mean(Sepal.Width)
) |> 
  
  ggplot(
  mapping = aes(x= Sepal.Width)) + 
  geom_histogram(color = "darkred", fill = "pink") +
  geom_vline(aes(xintercept = mean_sepal_width), color = "black", linetype= "dashed") 
#geom_vline(aes(xintercept)) gives a vertical line with x interceot val coming from the df
# without aes() you can use geom_vline(xintercept) to just make a random line




iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(shape = "diamond fill", color = "violetred2", fill ="aquamarine" ,size = 4)+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
       )





#colors determined by another variable

iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(aes(color = Species), shape = "triangle", size = 4)+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  )


#---------------------


iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(aes(color = Species, shape = Species), size = 4)+ #anything that comes from the df should be wrapped in aes()
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  )





#determine the colors in the color coded by species graph
iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(aes(color = Species, fill = Species), shape = "circle filled", size = 2)+
  scale_color_manual(values = c("violet", "orange", "darkred"))+
  scale_fill_manual(values = c("purple", "yellow", "pink"))+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  )


#themes----------------

iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(aes(color = Species, fill = Species), shape = "circle filled", size = 2)+
  scale_color_manual(values = c("violet", "orange", "darkred"))+
  scale_fill_manual(values = c("purple", "yellow", "pink"))+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  ) + 
  theme_bw() #black and white theme, preset
#more themes at:
# https://ggplot2.tidyverse.org/reference/ggtheme.html


# you can also make your own themes


iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_point(aes(color = Species, fill = Species), shape = "circle filled", size = 2)+
  scale_color_manual(values = c("violet", "orange", "darkred"))+
  scale_fill_manual(values = c("purple", "yellow", "pink"))+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  ) + 
  theme_bw() +
  theme(plot.title = element_text(size=20, color = "red"),
        axis.title = element_text(size=10, color = "blue"),
        axis.text = element_text(angle= 45, color = "blue"),
        legend.position = "top", 
        panel.background = element_rect(fill = "pink"),
        panel.grid = element_line(color = "black")
        ) -> ugly_plot


ggsave("ugly_plot.png", ugly_plot)#this will save the last plot that you run


#try to make the ugliest plot

iris |> ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length) 
  
) + geom_line(aes(color = Species, fill = Species)
  
  ) + 
  geom_point(aes(color = Species, fill = Species), shape = "circle filled", size = 2)+
  scale_color_manual(values = c("violet", "orange", "darkred"))+
  scale_fill_manual(values = c("purple", "yellow", "pink"))+
  labs(title ="Iris sepal length compared to petal length",
       x = "length of petal (cm)",
       y = "length of sepal (cm)"
  ) +
  geom_vline(aes(xintercept = 6.5), color = "navyblue", linetype= "dashed", linewidth = 4) + 
  theme_bw() +
  theme(plot.title = element_text(size=35, color = "red"),
        axis.title = element_text(size=10, color = "magenta"),
        axis.text.x = element_text(angle= 45, color = "gold4"),
        axis.text.y = element_text(size=20, angle= -45, color = "blue"),
        legend.position = "top", 
        panel.background = element_rect(fill = "chartreuse"),
        panel.grid = element_line(color = "black")
  ) 



#-----------------------------------------------------------

# long data vs wide data

dat <- read.csv("gapminder_data.csv")

#what does a row represent? gapminder: one row is one country in a year

# Long toy data / data model:

gap <- data.frame(
  country = c("Germany", "Germany", "USA", "USA", "Japan", "Japan"), 
  year = c(1962, 2002, 1962, 2002, 1962, 2002),
  pop = c(1234, 2345, 5555, 6666, 2313, 2345), 
  gdpPercap = c(40,45,65,70,60,65)
)

view(gap)

# Wide version of the same data model:
library(tibble)


gap_long <- tribble( # when you create a tribble (not a tibble) you do it like a csv, you can even copy paste from csv directly
  ~country, ~year, ~pop, ~gdpPercap,
  "Germany", 1962, 1234, 40,
  "Germany", 2002, 2345, 45,
  "USA",     1962, 5555, 65,
  "USA",     2002, 6666, 70,
  "Japan",   1962, 2313, 60,
  "Japan",   2002, 2345, 65,
)



gap_wide <- tribble( 
  ~country, ~pop_1962, ~pop_2002, ~gdp_1962, ~gdp_2002,
  "Germany", 1234,     2345,      40,       45, 
  "USA",     5555,     6666,      65,       70, 
  "Japan",   2313,     2345,      60,       65,
)



# super-long format (EAV table). always has 2 columns (attribute and value) + whatever constitutes one row (country, year)
gap_superlong <- tribble(
  ~country, ~year, ~attribute, ~value,
  "Germany", 1962, "pop",       1234, 
  "Germany", 1962, "gdpPercap", 40,
  "Germany", 2002, "pop",       2345,
  "Germany", 2002, "gdpPercap", 45,
  
  "USA", 1962, "pop",       5555, 
  "USA", 1962, "gdpPercap", 65,
  "USA", 2002, "pop",       6666,
  "USA", 2002, "gdpPercap", 70,      # alt+shift for multiple cursors, crtl+right arrow will push cursor to end of the word
  
  "Japan", 1962, "pop",       2313, 
  "Japan", 1962, "gdpPercap", 60,
  "Japan", 2002, "pop",       2345,
  "Japan", 2002, "gdpPercap", 65,   
)



# reshape data ---------------

library(tidyr)
library(dplyr)

# from long to superLong:

gap_long |> 
  tidyr::pivot_longer(
    cols = c("pop", "gdpPercap"), #the vals that will go into the attributes col
    names_to = "attribute", # name of the col that the col names pop and gdpPercap will go into
    values_to = "value"  #name of the col that the values of pop and gdpPercap will go into
  )



#from superLong to long:

gap_superlong |> 
  pivot_wider(
    names_from = attribute, 
    values_from = value 
  )


#to go from wide to long, first you need to make it superlong, then from superlong to long. 

gap_wide |> 
  pivot_longer(
    cols = c(starts_with("pop"), starts_with("gdp")), # you automatically get ~pop_1962, pop_2002, ~gdp_1962, ~gdp_2002
    names_to = "attribute_year",
    values_to = "value" 
  ) |> #but this is not enough, we need to separate the year:
  separate(
    attribute_year, 
    into = c("attribute", "year"), 
    sep = "_"
  ) |> 
  select(
    country, 
    year,
    attribute,
    value
  ) |>  #now we made it superlong
  pivot_wider(
    names_from = attribute, 
    values_from = value  #now we widened the superlong and turned it into long. 
  ) -> transform_gap


view(transform_gap)


# from superlong to wide

gap_superlong |> 
  unite(attribute_year, attribute, year, sep = "_") |> 
  pivot_wider(
    names_from = attribute_year,
    values_from = value
  )


#long to wide
#you need to go to superlong first then to wide

gap_long |> 
  tidyr:: pivot_longer(
    cols = c("pop", "gdpPercap"), 
    names_to = "attribute", 
    values_to = "value"
  ) |> #superlong
  unite(attribute_year, attribute, year, sep = "_") |> 
  pivot_wider(
    names_from = attribute_year,
    values_from = value
  ) #widened
  


#wrangling the data

gap_1962 <- tribble(
  ~country, ~pop, ~gdp_percap,
  "Germany", 1234, 40,
  "USA", 5555, 65,
  "Japan", 2313, 60,
  )


write.csv(gap_1962,"gap_1962.csv", row.names = FALSE)



gap_2002 <- tribble( #the naming conventions are not consistent between gap_1962 and 2002
  ~Country, ~Pop, ~GdpPercap,
  "Germany", 2345, 45,
  "USA", 6666, 70,
  "Japan", 2345, 65,
)

write.csv(gap_2002,"gap_2002.csv", row.names = FALSE)

dir()

#regular expressions will be identified:
gap_files <- list.files(".", pattern="^gap\\_", full.names=TRUE)

mapper <- tribble(
  ~old_name, ~standard_name, 
  "GdpPercap", "gdpPercap",
  "Pop", "pop",
  "Country", "country",
  "gdp_percap", "gdpPercap",
)
mapper <- setNames(mapper$old_name, mapper$standard_name)

for (i in seq_along(gap_files)) {
  temp <- read.csv(gap_files[i])
  temp <- dplyr::rename(temp, any_of(mapper))
  
  if (i == 1){
    gap <- temp
  
  } else {
    gap <- dplyr::bind_rows(gap, temp)
  }
}

view(gap)



# https://github.com/babeheim/2026-11-30-leipzig/blob/gh-pages/cardio-project-site-example.zip

#this is a file that is supposed to represent a really bad file, many files named data_new, data_final, etc. 
#there is no README file

"
issues we noticed :
- no readme
- no data dictionary / metadata documentation
    * Data dictionary is in the excel file, which is bad, not accessible
- no automatic repositroy runner (e.g., make or run_project.R) that runs all the other code
- specify the execution sequence of the scripts


How to fix
- add readme / documentation
- make a runner script that runs the other scripts and specifies execution order
- dont have commented out code
- dont hard code the set working diractory. it should work between diff. PCs. 
- datafile should just be called data
- have order of scrips in the name, like 01_process_data.R, 02_analyze_data.R
- specify that opjects (in python) are objects in the name. echo_engine_obj
- use csv, not excel
- dependencies should be mentioned in the README
- also good to set the seed and mention the seed explicitly so everyone gets the same thing


"


data_dictionary <- tribble(
  ~Name,        ~Description,
  "partID",     "participant ID",
  "year",       "year of observation",
  "sex",        "1 = male, 2=female, 3=unknown",
  "CoronaryCA", "calcium scores",
  #etc.
)

write.csv(data_dictionary, "data_dictionary.csv", row.names = FALSE)



#Make an R file that runs the code that is in the folder "R"
# just these 2 lines in a file, then if you run this file it runs 1_process_data.R and then 2_analyze_data.R

source("R/1_process_data.R")
source("R/2_analyze_data.R")









