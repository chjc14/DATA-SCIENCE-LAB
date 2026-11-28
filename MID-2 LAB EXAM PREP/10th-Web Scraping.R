#install.packages("rvest")
library(rvest)

url<-"https://www.w3schools.com/html/html_tables.asp"

page<-read_html(url)

text<-html_elements(page, "p") %>% html_text2()

print(text)

table<-html_table(page)
print(table)

images<-html_attr(html_elements(page,"img"),"src")
print(images)
