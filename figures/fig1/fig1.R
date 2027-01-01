library(ggplot2)
library(dplyr)

raw <- read.csv('range.csv',header=TRUE)
data <- tibble(raw)

# make figure 1
fig1 <- ggplot(data)+geom_point(aes(x=ang_deg,y=range_m))+
     geom_hline(yintercept=0,color='gray70')+
     theme_bw(base_size=8)+
     xlab('angle, deg')+
     ylab('range, \\unit{\\meter}')

ggsave('fig1.svg',plot=fig1,width=3.4167,height=2,units="in")

# need to add three fitted functions

# get stats for table 1
