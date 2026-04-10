vlog ../list.svh \
+incdir+C:/Users/saich/OneDrive/Desktop/VLSI/UVM/uvm-1.2/src
vsim -novopt -suppress 12110 top \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
+UVM_TESTNAME=n_wr_rd_test -assertdebug
#add wave -position insertpoint sim:/top/w_pif/*
#add wave -position insertpoint sim:/top/r_pif/*
do wave.do
run -all
