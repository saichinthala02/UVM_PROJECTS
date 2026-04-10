class rd_driver extends uvm_driver#(rd_tx);
	virtual rd_intrf r_vif;
	`uvm_component_utils(rd_driver)
	`NEW_COMP
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual rd_intrf)::get(this,"","r_vif",r_vif)) begin
			`uvm_error(get_type_name(),"FAILED TO GET r_vif IN READ_DRIVER")
		end
	endfunction

	task run_phase(uvm_phase phase);
		wait(r_vif.rst==0);
		forever begin
			seq_item_port.get_next_item(req);
			drive_tx(req);
			req.print();
			seq_item_port.item_done();
		end
	endtask

	task drive_tx(rd_tx tx);
		@(r_vif.rd_drv_cb);
		r_vif.rd_drv_cb.rd_en  <= tx.rd_en;
		wait(r_vif.rd_drv_cb.rdata!=0);
		tx.rdata     = r_vif.rd_drv_cb.rdata;
		tx.empty     = r_vif.rd_drv_cb.empty;
		tx.underflow = r_vif.rd_drv_cb.underflow;
		@(r_vif.rd_drv_cb);
		r_vif.rd_drv_cb.rd_en <= 0;
	endtask
endclass
