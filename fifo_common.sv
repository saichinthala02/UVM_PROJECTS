`define DEPTH  16
`define DATA_WIDTH  8
`define PTR_WIDTH  $clog2(`DEPTH)

`define NEW_COMP\
	function new(string name,uvm_component parent);\
		super.new(name,parent);\
	endfunction
`define NEW_OBJ\
	function new(string name="");\
		super.new(name);\
	endfunction	
	
class fifo_common;
	static int matchings,mismatchings;
endclass
