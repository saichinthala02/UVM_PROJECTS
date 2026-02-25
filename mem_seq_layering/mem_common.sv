`define NEW_COMP\
	function new(string name,uvm_component parent);\
		super.new(name,parent);\
	endfunction
`define NEW_OBJ\
	function new(string name="");\
		super.new(name);\
	endfunction

`define DEPTH 1024
`define WIDTH 08
`define ADDR_WIDTH $clog2(`DEPTH)
class mem_common;
	static int matching;
	static int mismatching;
endclass
