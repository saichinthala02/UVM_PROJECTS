class mem_base_seq extends uvm_sequence #(mem_tx);
	`uvm_object_utils(mem_base_seq)
	`NEW_OBJ
	task pre_body();
		`uvm_info(get_full_name(),"mem_seq pre_body is happened",UVM_LOW);
	endtask

	task post_body();
		`uvm_info(get_full_name(),"mem_seq post_body is happened",UVM_LOW);
	endtask
endclass

class mem_wr_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr_t;
	`uvm_object_utils(mem_wr_seq)
	`NEW_OBJ
	task body();
		`uvm_do_with(req,{req.wr_rd==1;req.addr==addr_t;})
	endtask
endclass

class mem_rd_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr_t;
	`uvm_object_utils(mem_rd_seq)
	`NEW_OBJ
	task body();
		`uvm_do_with(req,{req.wr_rd==0;req.addr==addr_t;})
	endtask
endclass

class mem_wr_rd_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr;
	mem_wr_seq wr_seq;
	mem_rd_seq rd_seq;
	`uvm_object_utils(mem_wr_rd_seq)
	`NEW_OBJ
	task body();
		`uvm_do_with(wr_seq,{wr_seq.addr_t==addr;})
		`uvm_do_with(rd_seq,{rd_seq.addr_t==addr;})
	endtask
endclass

class mem_n_wr_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr;
	mem_wr_seq wr_seq;
	rand int count;
	`uvm_object_utils(mem_n_wr_seq)
	`NEW_OBJ
	task body();
		for(int i=0;i<count;i++)begin
			`uvm_do_with(wr_seq,{wr_seq.addr_t==addr;})
			addr=addr+1'd1;
		end	
	endtask
endclass

class mem_n_rd_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr;
	mem_rd_seq rd_seq;
	rand int count;
	`uvm_object_utils(mem_n_rd_seq)
	`NEW_OBJ
	task body();
		for(int i=0;i<count;i++)begin
			`uvm_do_with(rd_seq,{rd_seq.addr_t==addr;})
			addr=addr+1'd1;
		end
	endtask
endclass

class mem_n_wr_rd_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr_t;
	mem_wr_rd_seq wr_rd_seq;
	rand int count_t; 
	`uvm_object_utils(mem_n_wr_rd_seq)
	`NEW_OBJ
	task body();
		for(int i=0;i<count_t;i++)begin
			`uvm_do_with(wr_rd_seq,{wr_rd_seq.addr == addr_t;})
			addr_t=addr_t+1'd1;
		end
	endtask
endclass

class mem_nwr_nrd_seq extends mem_base_seq;
	rand bit[`ADDR_WIDTH-1:0]addr_t;
	mem_n_wr_seq n_wr;
	mem_n_rd_seq n_rd;
	rand int count_t;
	`uvm_object_utils(mem_nwr_nrd_seq)
	`NEW_OBJ
	task body();
		`uvm_do_with(n_wr,{n_wr.addr == addr_t;n_wr.count==count_t;})
		`uvm_do_with(n_rd,{n_rd.addr == addr_t;n_rd.count==count_t;})
	endtask
endclass

