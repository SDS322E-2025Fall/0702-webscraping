library(tidyverse)
library(rvest)

######################################################################
######################################################################
# toy example

html <- minimal_html("
<head>
<title></title>
</head>
<body>
<h1 id='welcome'>Page title</h1>
<p>Welcome to HTML-CSS-JS.com</p>
<p>Online HTML, CSS and JavaScript editor with instant preview.</p>

<table>
<tr>
<td>Name</td>
<td>Region</td>
<td>Population</td>
</tr>
<tr>
<td>New York</td>
<td>Northeast</td>
<td>19,940,274</td>
</tr>
</table>
</body>
")

html

# Take the html object created above, extract the `<h1>` element and parse it to text.
html |> html_element("h1")
html |> html_element("h1") |> html_text()



# Take the html object created above, extract all `<p>` elements and parse them to text.
html |> ...


# Take the html object created above, extract the `<table>` element and parse it to a data frame.
html |> ...


######################################################################
######################################################################
# A full example: US population table
url <- "https://en.wikipedia.org/wiki/United_States"

# read in the webpage
html <- ...(url)

# extract the first table on the page and parse it to a data frame
tables <- html |> ... |> ...

# print the table

######################################################################
######################################################################
# Case study example: List of minimum annual leave by country
url <- "https://en.wikipedia.org/wiki/List_of_minimum_annual_leave_by_country"

# read in the webpage
...(url) |>
  # extract the second level headings and parse them to text
  ...(...) |>
  html_text()


# extract the main table and call the result `raw`
read_html(url) |> ... |> html_table()

# clean up the table
holiday_df <- raw |> janitor::clean_names() |> select(1:5)
names(holiday_df) <- c("country", "notes", "paid_vacation", "public_holiday", "total")
holiday_df
