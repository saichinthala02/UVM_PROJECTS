class mem_base_test extends uvm_test;
	mem_env mem_env_h;
	`uvm_component_utils(mem_base_test)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		mem_env_h = mem_env::type_id::create("mem_env_h",this);
	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		uvm_top.print_topology();
	endfunction
endclass


class mem_1wr_test extends mem_base_test;
	`uvm_component_utils(mem_1wr_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		mem_wr_seq seq;
		seq = mem_wr_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		seq.randomize() with {seq.addr_t==10;};
		seq.start(mem_env_h.mem_agent_h.mem_sqr_h);
		phase.drop_objection(this);
	endtask
endclass

class mem_1wr_1rd_test extends mem_base_test;
	`uvm_component_utils(mem_1wr_1rd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		mem_wr_rd_seq seq;
		seq = mem_wr_rd_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		seq.randomize() with {seq.addr==10;};
		seq.start(mem_env_h.mem_agent_h.mem_sqr_h);
		phase.drop_objection(this);
	endtask
endclass

class mem_nwr_test extends mem_base_test;
	`uvm_component_utils(mem_nwr_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		mem_n_wr_seq seq;
		seq = mem_n_wr_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		seq.randomize() with {seq.addr==10;seq.count==5;};
		seq.start(mem_env_h.mem_agent_h.mem_sqr_h);
		phase.drop_objection(this);
	endtask
endclass

class mem_n_wr_rd_test extends mem_base_test;
	`uvm_component_utils(mem_n_wr_rd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		mem_n_wr_rd_seq seq;
		seq = mem_n_wr_rd_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		seq.randomize() with {seq.addr_t==2;seq.count_t==10;};
		seq.start(mem_env_h.mem_agent_h.mem_sqr_h);
		phase.drop_objection(this);
	endtask
endclass

class mem_nwr_nrd_test extends mem_base_test;
	`uvm_component_utils(mem_nwr_nrd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		mem_nwr_nrd_seq seq;
		seq = mem_nwr_nrd_seq::type_id::create("seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		seq.randomize() with {seq.addr_t==0;seq.count_t==1024;};
		seq.start(mem_env_h.mem_agent_h.mem_sqr_h);
		phase.drop_objection(this);
	endtask
endclass
