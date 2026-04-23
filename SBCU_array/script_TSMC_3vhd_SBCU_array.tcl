#### Template Script for RTL->Gate-Level Flow (generated from RC RC14.28 - v14.20-s067_1) 

if {[file exists /proc/cpuinfo]} {
  sh grep "model name" /proc/cpuinfo
  sh grep "cpu MHz"    /proc/cpuinfo
}

puts "Hostname : [info hostname]"

##############################################################################
## Preset global variables and attributes
##############################################################################
set DESIGN SBCU_array
#sad_calculator_baseline

#change switch activity; low use 50%, medium: propagate from other nodes to nodes not declared, high: propagate with more accuracy. default: low{low | medium | high}

set SYN_EFF high
set MAP_EFF high
set PHYS_EFF high 

set DATE [clock format [clock seconds] -format "%b%d-%T"] 
set _FOLDER_NAME outputs_${DATE}_${SYN_EFF}_TSMC

set _OUTPUTS_PATH $_FOLDER_NAME
set _REPORTS_PATH $_FOLDER_NAME
set _LOG_PATH $_FOLDER_NAME

##set ET_WORKDIR <ET work directory>
set_attribute lib_search_path {. /home/murilo/cadence/Library/TSMC/40/LP/plvt/lib/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn40lpbwp12tm1plvt_200a/ /home/murilo/cadence/Library/TSMC/40/LP/plvt/lef/TSMCHOME/digital/Back_End/lef/tcbn40lpbwp12tm1plvt_133a/lef/HVH_0d5_0/ /home/murilo/cadence/Library/TSMC/40/LP/plvt/lef/TSMCHOME/digital/Back_End/lef/tcbn40lpbwp12tm1plvt_133a/techfiles/captable/ /home/murilo/cadence/Library/TSMC/40/LP/IO1.8V/lef/ } /

set_attribute script_search_path {. ../scripts} /
set_attribute hdl_search_path {. ../rtl } /
##Uncomment and specify machine names to enable super-threading.
##set_attribute super_thread_servers {<machine names>} /

##Default undriven/unconnected setting is 'none'.  
##set_attribute hdl_unconnected_input_port_value 0 | 1 | x | none /
##set_attribute hdl_undriven_output_port_value   0 | 1 | x | none /
##set_attribute hdl_undriven_signal_value        0 | 1 | x | none /


##set_attribute wireload_mode <value> /
set_attribute information_level 9 /
set_attribute wireload_mode top /
set_attribute lib_lef_consistency_check_enable true /

set_attribute auto_super_thread true /
set_attribute hdl_track_filename_row_col true /

set_attribute auto_ungroup area /
set_attribute auto_ungroup_min_effort high /
set_attribute dp_sharing advanced /
set_attribute dp_area_mode true /


###############################################################
## Library setup #nand2 0.9408um2
###############################################################

#25c 1.1V (recomendado1)
#set_attribute library {tcbn45gsbwp12thvttc.lib tcbn45gsbwp12tlvttc.lib}
set_attribute library {tcbn40lpbwp12tm1plvttc.lib}

#25c 0.9V (recomendado2)
#set_attribute library {tcbn40lpbwp12tm1phvttc0d9.lib tcbn40lpbwp12tm1plvttc0d9.lib}
#set_attribute library {tcbn40lpbwp12tm1plvttc0d9.lib}


#Wire Delay Estimation
# from cadence path   
set_attribute lef_library {tcbn40lpbwp12tm1plvt_8lm5X2ZRDL.lef tphn40lpgv2od3_sl_9lm.lef} /

#dc::set_dont_use NAND2_X2 true
set_attribute cap_table_file {cln40lp_1p08m+alrdl_5x2z_typical.captab}

######

## Power root attributes
set_attribute lp_insert_clock_gating true /
#set_attribute lp_clock_gating_prefix <string> /
set_attribute lp_power_analysis_effort high /
set_attribute lp_power_unit mW /
#set_attribute lp_toggle_rate_unit /ns /
## The attribute has set to default value "medium"
## you can try setting it to high to explore MVT QoR for low power optimization
set_attribute leakage_power_effort low /
set_attribute tns_opto true /

####################################################################
## Load Design
####################################################################

#read_hdl -v2001 twoStep.v
#read_hdl -v2001 kernel.v
#read_hdl -vhdl booth_vector.vhd
#read_hdl -v2001 arquivos.v
#read_hdl -vhdl -lib work me_de_package.vhd

#read_hdl -vhdl -lib work PackageProject.vhd


#read_hdl -vhdl sad_calculator_baseline/ABSS.vhd
#read_hdl -vhdl sad_calculator_baseline/mux_4_1.vhd
#read_hdl -vhdl sad_calculator_baseline/somador_1_bit.vhd
#read_hdl -vhdl sad_calculator_baseline/somador_subtrator_N_bits.vhd
#read_hdl -vhdl sad_calculator_baseline/sad_calculator_baseline.vhd


#read_hdl -vhdl sad_calculator/ABSS.vhd
#read_hdl -vhdl sad_calculator/mux_4_1.vhd
#read_hdl -vhdl sad_calculator/mode_analyser.vhd
#read_hdl -vhdl sad_calculator/somador_1_bit.vhd
#read_hdl -vhdl sad_calculator/somador_subtrator_N_bits.vhd
#read_hdl -vhdl sad_calculator/sad_calculator.vhd

read_hdl -vhdl SBCU_array/ME_types.vhd
read_hdl -vhdl SBCU_array/somador_1_bit.vhd
read_hdl -vhdl SBCU_array/somador_subtrator_N_bits.vhd
read_hdl -vhdl SBCU_array/SomadorPadraoH.vhd
read_hdl -vhdl SBCU_array/SubtratorPadraoH.vhd
read_hdl -vhdl SBCU_array/SqrdSad.vhd
read_hdl -vhdl SBCU_array/mux_4_1.vhd
read_hdl -vhdl SBCU_array/mux_2_1.vhd
read_hdl -vhdl SBCU_array/mux_16_1.vhd
read_hdl -vhdl SBCU_array/ABSS.vhd
read_hdl -vhdl SBCU_array/registrador_N_bits.vhd
read_hdl -vhdl SBCU_array/data_compression.vhd
read_hdl -vhdl SBCU_array/SBCU_array.vhd


#read_hdl -vhdl data_compression_VERTICAIS/ME_types.vhd
#read_hdl -vhdl data_compression_VERTICAIS/somador_1_bit.vhd
#read_hdl -vhdl data_compression_VERTICAIS/somador_subtrator_N_bits.vhd
#read_hdl -vhdl data_compression_VERTICAIS/SomadorPadraoH.vhd
#read_hdl -vhdl data_compression_VERTICAIS/SubtratorPadraoH.vhd
#read_hdl -vhdl data_compression_VERTICAIS/mux_4_1.vhd
#read_hdl -vhdl data_compression_VERTICAIS/SqrdSad.vhd
#read_hdl -vhdl data_compression_VERTICAIS/mux_2_1.vhd
#read_hdl -vhdl data_compression_VERTICAIS/mux_16_1.vhd
#read_hdl -vhdl data_compression_VERTICAIS/ABSS.vhd
#read_hdl -vhdl data_compression_VERTICAIS/registrador_N_bits.vhd
#read_hdl -vhdl data_compression_VERTICAIS/data_compression.vhd

#read_hdl -vhdl data_compression_QUADRANTE/ME_types.vhd
#read_hdl -vhdl data_compression_QUADRANTE/somador_1_bit.vhd
#read_hdl -vhdl data_compression_QUADRANTE/somador_subtrator_N_bits.vhd
#read_hdl -vhdl data_compression_QUADRANTE/SomadorPadraoH.vhd
#read_hdl -vhdl data_compression_QUADRANTE/SubtratorPadraoH.vhd
#read_hdl -vhdl data_compression_QUADRANTE/SqrdSad.vhd
#read_hdl -vhdl data_compression_QUADRANTE/mux_2_1.vhd
#read_hdl -vhdl data_compression_QUADRANTE/mux_4_1.vhd
#read_hdl -vhdl data_compression_QUADRANTE/mux_16_1.vhd
#read_hdl -vhdl data_compression_QUADRANTE/ABSS.vhd
#read_hdl -vhdl data_compression_QUADRANTE/registrador_N_bits.vhd
#read_hdl -vhdl data_compression_QUADRANTE/data_compression.vhd




#read_hdl -vhdl multiplicador_serial/multiplicador_sequencial.vhd
#read_hdl -vhdl multiplicador_serial/somador_subtrator_N_bits.vhd
#read_hdl -vhdl multiplicador_serial/somador_1_bit.vhd
#read_hdl -vhdl multiplicador_serial/registrador_N_bits.vhd
#read_hdl -vhdl multiplicador_serial/mux_2_1.vhd.vhd
#read_hdl -vhdl multiplicador_serial/maquina_de_estados.vhd

#read_hdl -vhdl multiplicador_matricial/somador_1_bit.vhd
#read_hdl -vhdl multiplicador_matricial/multiplicador_matricial.vhd
#read_hdl -vhdl multiplicador_matricial/somador_subtrator_N_bits.vhd
#read_hdl -vhdl multiplicador_matricial/multiplicador_matricial_registradores.vhd
#read_hdl -vhdl multiplicador_matricial/registrador_N_bits.vhd

#read_hdl -vhdl datapath_controle/trabalho2.vhd
#read_hdl -vhdl datapath_controle/registrador_N_bits.vhd
#read_hdl -vhdl datapath_controle/registrador_1_bit.vhd
#read_hdl -vhdl datapath_controle/banco_registradores.vhd
#read_hdl -vhdl datapath_controle/maquina_estados.vhd
#read_hdl -vhdl datapath_controle/datapath.vhd
#read_hdl -vhdl datapath_controle/multiplicador_matricial.vhd
#read_hdl -vhdl datapath_controle/somador_subtrator_N_bits.vhd
#read_hdl -vhdl datapath_controle/somador_1_bit.vhd
#read_hdl -vhdl datapath_controle/mux_2_1.vhd
#read_hdl -vhdl datapath_controle/mux_32_1.vhd
#read_hdl -vhdl datapath_controle/decodificador_5_32.vhd
#read_hdl -vhdl datapath_controle/Ula_N_bits.vhd
#read_hdl -vhdl datapath_controle/top_level.vhd






elaborate $DESIGN
puts "Runtime & Memory after 'read_hdl'"
timestat Elaboration
check_design -unresolved

####################################################################
## Constraints Setup
####################################################################

read_sdc ../scripts/constraints.sdc
puts "The number of exceptions is [llength [find /designs/$DESIGN -exception *]]"


#set_attribute force_wireload <wireload name> "/designs/$DESIGN"

if {![file exists ${_REPORTS_PATH}]} {
  file mkdir ${_REPORTS_PATH}
  puts "Creating directory ${_REPORTS_PATH}"
}
report timing -lint


#####################################################################################
#### Retime
#####################################################################################


#set rt_subds {mysub1  mysub2 mysub3}
#foreach subd $rt_subds {
#  set_attribute retime true $subd
  ####Uncomment to prevent registers from being moved across the subdesign boundaries
  ##set_attribute retime_hard_region true $subd 
#}
####Setting 'retime' attribute on the top-level as shown below 
####is not recommended due to possible verification/ECO issues unless for very small designs
##set_attribute retime true   "/designs/$DESIGN"

####set dont_retime on registers which should not be retimed
#set dont_rt_flops "myflop1 myflop2 myflop3 .."
#foreach rtf $rt_flops {
#  set_attribute dont_retime true $rtf
#}
# Enable verification flow 
#set_attr retime_verification_flow true /
#######################################################################################
## Leakage/Dynamic power/Clock Gating setup.
#######################################################################################

write_saif  -computed $DESIGN > output1.saif 

#set_attribute lp_clock_gating_cell [find /lib* -libcell <cg_libcell_name>] "/designs/$DESIGN"
#set_attribute max_leakage_power 0.0 "/designs/$DESIGN"
#set_attribute lp_power_optimization_weight <value from 0 to 1> "/designs/$DESIGN"
#set_attribute max_dynamic_power 2 "/designs/$DESIGN"

#set_attribute lp_clock_gating_test_signal <test_signal_object> "/designs/$DESIGN"
## read_tcf <TCF file name>
## read_saif <SAIF file name>
## read_vcd <VCD file name>

#set_attribute lp_default_probability 0.5 $DESIGN


 
#SETA O TC do saif 3 AQUI!!!!  (CHaveamento sem testbench)
set_attribute lp_default_toggle_rate 0.2 $DESIGN 




#TESTBENCH AQUI!!! #############################################################################################################################
#shell irun -64 ../testbench/IDCT_testbench.v -v93 ../rtl/*.vhd -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.multiplicador_matricial_registradores_TB ../rtl/multiplicador_matricial/*.vhd ../testbench/multiplicador_matricial/multiplicador_matricial_registradores_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.multiplicador_sequencial_TB ../rtl/multiplicador_serial/*.vhd ../testbench/multiplicador_serial/multiplicador_sequencial_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.data_compression_TB ../rtl/data_compression/*.vhd ../testbench/data_compression/data_compression_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.sad_calculator_TB ../rtl/sad_calculator/*.vhd ../testbench/sad_calculator/sad_calculator_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.sad_calculator_baseline_TB ../rtl/sad_calculator_baseline/*.vhd ../testbench/sad_calculator_baseline/sad_calculator_baseline_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log
#read_vcd -static -vcd_module arch -module $DESIGN  chaveamento_BCU.vcd 
#read_vcd -static -vcd_module arch -module $DESIGN  IDCT2.vcd
#set_attribute find_takes_multiple_names  true
#################################################################################################################################################





build_rtl_power_models -clean_up_netlist -design $DESIGN

#### To turn off sequential merging on the design 
#### uncomment & use the following attributes.
##set_attribute optimize_merge_flops false /
##set_attribute optimize_merge_latches false /
#### For a particular instance use attribute 'optimize_merge_seqs' to turn off sequential merging. 

####################################################################################################
## Synthesizing to generic 
####################################################################################################


synthesize -to_generic -eff $SYN_EFF
puts "Runtime & Memory after 'synthesize -to_generic'"
timestat GENERIC
#report datapath > $_REPORTS_PATH/${DESIGN}_datapath_generic.rpt
#generate_reports -outdir $_REPORTS_PATH -tag generic
#summary_table -outdir $_REPORTS_PATH


#### Build RTL power models
#build_rtl_power_models -design $DESIGN -clean_up_netlist
#report power -rtl

####################################################################################################
## Synthesizing to gates
####################################################################################################

## Add '-auto_identify_shift_registers' to 'synthesize -to_map' to automatically 
## identify functional shift register segments.
synthesize -to_mapped -eff $MAP_EFF -no_incr
puts "Runtime & Memory after 'synthesize -to_map -no_incr'"
timestat MAPPED

#report datapath > $_REPORTS_PATH/${DESIGN}_datapath_map.rpt

#foreach cg [find / -cost_group *] {
#  report timing -cost_group [list $cg] > $_REPORTS_PATH/${DESIGN}_[basename $cg]_post_map.rpt
#}
#generate_reports -outdir $_REPORTS_PATH -tag map
#summary_table -outdir $_REPORTS_PATH



##Intermediate netlist for LEC verification..
#write_hdl -lec > ${_OUTPUTS_PATH}/${DESIGN}_intermediate.v
#write_do_lec -revised_design ${_OUTPUTS_PATH}/${DESIGN}_intermediate.v -logfile ${_LOG_PATH}/rtl2intermediate.lec.log > ${_OUTPUTS_PATH}/rtl2intermediate.lec.do

## ungroup -threshold <value>

#######################################################################################################
## Incremental Synthesis
#######################################################################################################
synthesize -to_mapped -eff $MAP_EFF -incr   
generate_reports -outdir $_REPORTS_PATH -tag incremental
summary_table -outdir $_REPORTS_PATH

puts "Runtime & Memory after incremental synthesis"
timestat INCREMENTAL

#foreach cg [find / -cost_group *] {
#  report timing -cost_group [list $cg] > $_REPORTS_PATH/${DESIGN}_[basename $cg]_post_incr.rpt
#}

#######################################################################################################
## Incremental Synthesis
#######################################################################################################
 
## Uncomment to remove assigns & insert tiehilo cells during Incremental synthesis
##set_attribute remove_assigns true /
##set_remove_assign_options -buffer_or_inverter <libcell> -design <design|subdesign>
##set_attribute use_tiehilo_for_const <none|duplicate|unique> /
 
## An effort of low was selected to minimize runtime of incremental opto.
## If your timing is not met, rerun incremental opto with a different effort level
synthesize -to_mapped -eff medium -incr
puts "Runtime & Memory after incremental synthesis"
timestat INCREMENTAL_POST_SCAN_CHAINS

#####################################################################################################
## QoS Prediction & Optimization.
#####################################################################################################
#synthesize -to_placed -eff $PHYS_EFF
#puts "Runtime & Memory after incremental synthesis"
#timestat INCREMENTAL

###################################################
## Spatial mode optimization
###################################################
## Uncomment to enable spatial mode optimization
#synthesize -to_mapped -spatial -eff $PHYS_EFF

report area > $_REPORTS_PATH/${DESIGN}_area_1preNetlist.rpt
report datapath > $_REPORTS_PATH/${DESIGN}_datapath_incr_1preNetlist.rpt
report power > $_REPORTS_PATH/RC_power_1preNetlist.log
report timing > $_REPORTS_PATH/RC_timing_1preNetlist.log

#############################################################################
## Swicthing Activity (after synthesis to mapped)
#############################################################################
write_saif  -computed $DESIGN > output2.saif 


#shell rm -r INCA_libs
shell rm -r fv
shell rm -r libscore_work

write_hdl > netlist.v

#shell python3 ../scripts/insereTimescaleNoNetlist.py netlist.v
#puts "Se deu erro de timescale, insira `timescale 1ns/1ps na primeira linha do netlist.v"

#shell irun -64 ../testbench/IDCT_testbench.v  netlistedit.v /cadence/Library/TSMC/40/LP/plvt/Verilog/TSMCHOME/digital/Front_End/verilog/tcbn40lpbwp12tm1plvt_200a/tcbn40lpbwp12tm1plvt.v -access +rw  > irun.log
#shell irun -64 -v93 -top worklib.IDCT_tb ../work/netlistedit.v /cadence/Library/TSMC/40/LP/plvt/Verilog/TSMCHOME/digital/Front_End/verilog/tcbn40lpbwp12tm1plvt_200a/tcbn40lpbwp12tm1plvt.v ../testbench/IDCT_tb.vhd -input ../testbench/vcd.tcl -access +rw > irunIDCT2_2netlist.log
#read_vcd -static -vcd_module arch -module $DESIGN  ../work/IDCT2.vcd


######################################################################################################
## write Encounter file set (verilog, SDC, config, etc.)
######################################################################################################


##write_encounter design -basename <path & base filename> -lef <lef_file(s)>

#report clock_gating > $_REPORTS_PATH/${DESIGN}_clockgating.rpt
#report power -depth 0 > $_REPORTS_PATH/${DESIGN}_power.rpt
#report gates -power > $_REPORTS_PATH/${DESIGN}_gates_power.rpt
#
###report qor > $_REPORTS_PATH/${DESIGN}_qor.rpt
report area > $_REPORTS_PATH/${DESIGN}_area_2Final.rpt
report datapath > $_REPORTS_PATH/${DESIGN}_datapath_incr_2Final.rpt
report power > $_REPORTS_PATH/RC_power_2Final.log
report timing > $_REPORTS_PATH/RC_timing_2Final.log
#report messages > $_REPORTS_PATH/${DESIGN}_messages.rpt
#write_design -basename ${_OUTPUTS_PATH}/${DESIGN}_m
### write_hdl  > ${_OUTPUTS_PATH}/${DESIGN}_m.v
### write_script > ${_OUTPUTS_PATH}/${DESIGN}_m.script
#write_sdc > ${_OUTPUTS_PATH}/${DESIGN}_m.sdc

write_saif  -computed $DESIGN > output3.saif 

#################################
### write_do_lec
#################################


#write_do_lec -golden_design ${_OUTPUTS_PATH}/${DESIGN}_intermediate.v -revised_design ${_OUTPUTS_PATH}/${DESIGN}_m.v -logfile  ${_LOG_PATH}/intermediate2final.lec.log > ${_OUTPUTS_PATH}/intermediate2final.lec.do
##Uncomment if the RTL is to be compared with the final netlist..
##write_do_lec -revised_design ${_OUTPUTS_PATH}/${DESIGN}_m.v -logfile ${_LOG_PATH}/rtl2final.lec.log > ${_OUTPUTS_PATH}/rtl2final.lec.do

puts "Final Runtime & Memory."
timestat FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"

report area -depth 3 > area_SBCU_array.txt
report power -depth 2 
#report qor



read_vcd  -static -vcd_module arch -module $DESIGN chaveamento_SBCU_array_ParkRunning3.vcd
report power -depth 2 > power_SBCU_array_ParkRunning3.txt

read_vcd  -static -vcd_module arch -module $DESIGN chaveamento_SBCU_array_BasketballDrive.vcd
report power -depth 2 > power_SBCU_array_BasketballDrive.txt

#file copy [get_attr stdout_log /] ${_LOG_PATH}/.

##quit


#SEMPRE LEMBRAR QUE DEVEMOS FAZER APENAS 1 SÍNTESE E ESTIMULAR A ARQUITETURA SINTETIZADA DE VÁRIAS MANEIRAS.
##COMANDO PARA GERAR OS VCDs. (Mudar nomes da arquitetura a ser testada, mudar nome do Testbench e mudar nome do arquivo do vcd (ele é gerado a partir do nome que está dentro do .tcl, portanto basta renomear o arquivo uma vez concluido))
#irun -64 -v93 -top worklib.sad_calculator_TB ../rtl/sad_calculator/*.vhd ../testbench/sad_calculator/sad_calculator_TB.vhd -input ../testbench/vcd.tcl -access +rw  > irun.log

#RODAR READ VCDs Durante síntese, gera números de power absurdos no primeiro report.
#COMANDO PARA LER OS VCDs. CONSIDERANDO UMA LEITURA APÓS O PROCESOS DE SÍNTESE.