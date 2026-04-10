class wr_base_seq extends uvm_sequence#(wr_tx);
	`uvm_object_utils(wr_base_seq)
	`NEW_OBJ
endclass

class wr_seq extends wr_base_seq;
	`uvm_object_utils(wr_seq)
	`NEW_OBJ
	task body();
		`uvm_do(req)
	endtask
endclass

class nwr_seq extends wr_base_seq;
	wr_seq seq;
	rand int n;
	`uvm_object_utils(nwr_seq)
	`NEW_OBJ
	task body();
		repeat(n)begin
			`uvm_do(seq)
		end
	endtask
endclass
