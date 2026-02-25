class mem_agent extends uvm_agent;
	mem_sqr mem_sqr_h;
	mem_drv mem_drv_h;
	mem_mon mem_mon_h;
	mem_cov mem_cov_h;
	`uvm_component_utils(mem_agent)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		mem_sqr_h = mem_sqr::type_id::create("mem_sqr_h",this);
		mem_drv_h = mem_drv::type_id::create("mem_drv_h",this);
		mem_mon_h = mem_mon::type_id::create("mem_mon_h",this);
		mem_cov_h = mem_cov::type_id::create("mem_cov_h",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		mem_drv_h.seq_item_port.connect(mem_sqr_h.seq_item_export);
		mem_mon_h.ap_port.connect(mem_cov_h.analysis_export);
	endfunction
endclass
