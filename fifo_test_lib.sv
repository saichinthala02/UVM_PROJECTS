class base_test extends uvm_test;
	fifo_env env;
	`uvm_component_utils(base_test)
	`NEW_COMP
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		env = fifo_env::type_id::create("env",this);
	endfunction
	function void end_of_elaboration_phase(uvm_phase phase);
		uvm_top.print_topology();
	endfunction
endclass

class wr_test extends base_test;
	`uvm_component_utils(wr_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		wr_seq seq = wr_seq::type_id::create("seq");
		phase.raise_objection(this);
		seq.start(env.wr_agent_h.wr_sqr_h);
		phase.phase_done.set_drain_time(this,100);
		phase.drop_objection(this);
	endtask
endclass

class wr_rd_test extends base_test;
	`uvm_component_utils(wr_rd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		wr_seq w_seq = wr_seq::type_id::create("w_seq");
		rd_seq r_seq = rd_seq::type_id::create("r_seq");
		phase.raise_objection(this);
		w_seq.start(env.wr_agent_h.wr_sqr_h);
		r_seq.start(env.rd_agent_h.rd_sqr_h);
		phase.phase_done.set_drain_time(this,100);
		phase.drop_objection(this);
	endtask
endclass

class nwr_nrd_test extends base_test;
	`uvm_component_utils(nwr_nrd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		nwr_seq w_seq = nwr_seq::type_id::create("w_seq");
		nrd_seq r_seq = nrd_seq::type_id::create("r_seq");
		phase.raise_objection(this);
		w_seq.randomize() with {n==10;};
		r_seq.randomize() with {n==10;};
		w_seq.start(env.wr_agent_h.wr_sqr_h);
		r_seq.start(env.rd_agent_h.rd_sqr_h);
		phase.phase_done.set_drain_time(this,100);
		phase.drop_objection(this);
	endtask
endclass

class n_wr_rd_test extends base_test;
	`uvm_component_utils(n_wr_rd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		nwr_seq w_seq = nwr_seq::type_id::create("w_seq");
		nrd_seq r_seq = nrd_seq::type_id::create("r_seq");
		phase.raise_objection(this);
		w_seq.randomize() with {n==10;};
		r_seq.randomize() with {n==10;};
		fork
			w_seq.start(env.wr_agent_h.wr_sqr_h);
			r_seq.start(env.rd_agent_h.rd_sqr_h);
		join	
		phase.phase_done.set_drain_time(this,100);
		phase.drop_objection(this);
	endtask
endclass

class top_wr_rd_test extends base_test;
	`uvm_component_utils(top_wr_rd_test)
	`NEW_COMP
	task run_phase(uvm_phase phase);
		top_wr_rd_seq seq = top_wr_rd_seq::type_id::create("seq");
		phase.raise_objection(this);
		seq.start(env.top_sqr_i);
		phase.phase_done.set_drain_time(this,100);
		phase.drop_objection(this);
	endtask
endclass

