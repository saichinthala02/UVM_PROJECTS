class wr_agent extends uvm_agent;
	wr_sqr wr_sqr_h;
	wr_driver wr_driver_h;
	`uvm_component_utils(wr_agent)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		wr_sqr_h = wr_sqr::type_id::create("wr_sqr_h",this);
		wr_driver_h = wr_driver::type_id::create("wr_driver_h",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		wr_driver_h.seq_item_port.connect(wr_sqr_h.seq_item_export);
	endfunction
endclass
