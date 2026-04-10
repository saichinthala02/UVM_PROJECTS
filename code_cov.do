# Compile once
vlog -sv -cover bcestf ../list.svh \
+incdir+C:/Users/saich/OneDrive/Desktop/VLSI/UVM/uvm-1.2/src

vopt top +cover=bcestf -o optimized_top

# List of tests
set tests {wr_test wr_rd_test nwr_nrd_test n_wr_rd_test top_wr_rd_test}

foreach test $tests {

    puts "Running test: $test"

    vsim -coverage optimized_top \
    -sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
    +UVM_TESTNAME=$test -c

    run -all

    coverage save ${test}.ucdb
}


