class rd_agent extends uvm_agent;
	rd_sqr rd_sqr_h;
	rd_driver rd_driver_h;
	`uvm_component_utils(rd_agent)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		rd_sqr_h = rd_sqr::type_id::create("rd_sqr_h",this);
		rd_driver_h = rd_driver::type_id::create("rd_driver_h",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		rd_driver_h.seq_item_port.connect(rd_sqr_h.seq_item_export);
	endfunction
endclass
