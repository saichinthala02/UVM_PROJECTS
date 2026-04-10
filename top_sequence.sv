class top_base_seq extends uvm_sequence;
	`uvm_object_utils(top_base_seq)
	`NEW_OBJ
endclass

class top_wr_rd_seq extends top_base_seq;
	wr_seq wr_seq_i;
	rd_seq rd_seq_i;
	`uvm_object_utils(top_wr_rd_seq)
	`NEW_OBJ
	`uvm_declare_p_sequencer(top_sqr)
	task body();
		`uvm_do_on(rd_seq_i,p_sequencer.rd_sqr_i)
		`uvm_do_on(wr_seq_i,p_sequencer.wr_sqr_i)
		`uvm_do_on(rd_seq_i,p_sequencer.rd_sqr_i)
	endtask
endclass
