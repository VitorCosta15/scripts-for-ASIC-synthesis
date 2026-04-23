##################
#Constraints file
#$DESIGN -> must be set by before
##################

#-period em ps , "CLOCK" is the clock name in top design
#15MHz => 66667ps; 50MHz => 20000 ps; 100MHz => 10000ps; 150MHZ => 6666ps; 200MHz => 5000ps; 300 MHZ => 3333ps 333 MHZ => 3000ps; 370 MHZ => 2700ps; 400MHz => 2500ps; 500MHz => 2000ps; 600MHZ => 1666ps; 700MHZ => 1427ps; 770 MHz => 1300ps; 800MHZ => 1250ps; 900MHZ => 1111ps; 1GHz => 1000ps; 1.4GHZ => 714ps; 1.6GHZ => 625ps; 2GHZ => 500ps

define_clock -period 1000 -name clock [find / -port clock] 

set_clock_uncertainty -setup -hold  0.2 clock 

external_delay -clock [find / -clock clock] -output 200  -name in_con [all_outputs]
external_delay -clock [find / -clock clock] -input 200 -name out_con [all_inputs]


#capacitancia
#set_load 0.32 [all_outputs]
set_load -min 0.0014 [all_outputs]
set_load -max 0.32 [all_outputs]

#Cria um clock virtual de todas as portas de entrada para todas as portas de saida (Usar somente quando não tem clock no circuito).
#path_delay -delay 3333 -from [all_inputs] -to [all_outputs]










