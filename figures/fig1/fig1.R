library(ggplot2)
library(dplyr)

raw <- read.csv('range.csv',header=TRUE)
data <- tibble(raw)

g = 9.81
# define function for galileo-newton on level
gnlevel <- function(theta,v0) {
  v0^2/g*sin(2*theta*pi/180)
}
gn <- function(theta,v0,h0) {
  v0*cos(theta*pi/180)*((v0*sin(theta*pi/180)+sqrt(v0^2*(sin(theta*pi/180))^2+2*g*h0))/g)
}

# define tartaglia table data


# make figure 1
fig1 <- ggplot(data)+geom_point(aes(x=ang_deg,y=range_m))+
     geom_hline(yintercept=0,color='gray70')+
     geom_function(fun=gnlevel,
	args = list(v0=3),color='blue')+
     geom_function(fun=gn,
	args = list(v0=2.9,h0=0.1),color='green')+
     theme_bw(base_size=8)+
     xlab('angle, deg')+
     ylab('range, \\unit{\\meter}')

ggsave('fig1.svg',plot=fig1,width=3.4167,height=2,units="in")

# need to add three fitted functions

# get stats for table 1
