class wr_driver extends uvm_driver#(wr_tx);
	virtual wr_intrf w_vif;
	`uvm_component_utils(wr_driver)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual wr_intrf)::get(this,"","w_vif",w_vif)) begin
			`uvm_error(get_type_name(),"FAILED TO GET W_VIF IN WRITE_DRIVER")
		end
	endfunction

	task run_phase(uvm_phase phase);
		wait(w_vif.rst==0);
		forever begin
			seq_item_port.get_next_item(req);
			drive_tx(req);
			req.print();
			seq_item_port.item_done();
		end
	endtask

	task drive_tx(wr_tx tx);
		@(w_vif.wr_drv_cb);
		w_vif.wr_drv_cb.wr_en <= tx.wr_en;
		w_vif.wr_drv_cb.wdata <= tx.wdata;
		tx.full = w_vif.wr_drv_cb.full;
		tx.overflow = w_vif.wr_drv_cb.overflow;
		@(w_vif.wr_drv_cb);
		w_vif.wr_drv_cb.wr_en <= 0;
		w_vif.wr_drv_cb.wdata <= 0;

	endtask
endclass
