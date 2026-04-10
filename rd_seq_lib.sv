class rd_base_seq extends uvm_sequence#(rd_tx);
	`uvm_object_utils(rd_base_seq)
	`NEW_OBJ
	
endclass

class rd_seq extends rd_base_seq;
	`uvm_object_utils(rd_seq)
	`NEW_OBJ
	task body();
		`uvm_do(req)
	endtask
endclass

class nrd_seq extends rd_base_seq;
	rd_seq seq;
	rand int n;
	`uvm_object_utils(nrd_seq)
	`NEW_OBJ
	task body();
		repeat(n)begin
			`uvm_do(seq)
		end
	endtask
endclass
