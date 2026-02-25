class mem_env extends uvm_env;
	mem_agent mem_agent_h;
	mem_sbd mem_sbd_h;
	`uvm_component_utils(mem_env)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		mem_agent_h = mem_agent::type_id::create("mem_agent_h",this);
		mem_sbd_h = mem_sbd::type_id::create("mem_sbd_h",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		mem_agent_h.mem_mon_h.ap_port.connect(mem_sbd_h.analysis_export);
	endfunction

endclass
