class fifo_env extends uvm_env;
	rd_agent rd_agent_h;
	wr_agent wr_agent_h;
	fifo_mon mon;
	fifo_cov cov;
	fifo_sbd sbd;
	top_sqr top_sqr_i;
	`uvm_component_utils(fifo_env)
	`NEW_COMP
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		rd_agent_h = rd_agent::type_id::create("rd_agent_h",this);
		wr_agent_h = wr_agent::type_id::create("wr_agent_h",this);
		mon = fifo_mon::type_id::create("mon",this);
		cov = fifo_cov::type_id::create("cov",this);
		sbd = fifo_sbd::type_id::create("sbd",this);
		top_sqr_i = top_sqr::type_id::create("top_sqr_i",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		mon.wr_ap_port.connect(cov.wr_ap_export);
		mon.rd_ap_port.connect(cov.rd_ap_export);
		mon.wr_ap_port.connect(sbd.wr_ap_export);
		mon.rd_ap_port.connect(sbd.rd_ap_export);
		top_sqr_i.wr_sqr_i = wr_agent_h.wr_sqr_h;
		top_sqr_i.rd_sqr_i = rd_agent_h.rd_sqr_h;
	endfunction
endclass
