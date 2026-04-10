class fifo_mon extends uvm_monitor;
	virtual wr_intrf w_vif;
	virtual rd_intrf r_vif;
	uvm_analysis_port#(wr_tx) wr_ap_port;
	uvm_analysis_port#(rd_tx) rd_ap_port;
	wr_tx w_t;
	rd_tx r_t;
	`uvm_component_utils(fifo_mon)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual wr_intrf)::get(this,"","w_vif",w_vif)) begin
			`uvm_error(get_type_name(),"FAILED TO GET W_VIF IN MONITOR")
		end

		if(!uvm_config_db#(virtual rd_intrf)::get(this,"","r_vif",r_vif)) begin
			`uvm_error(get_type_name(),"FAILED TO GET r_vif IN MONITOR")
		end
		wr_ap_port = new("wr_ap_port",this);
		rd_ap_port = new("rd_ap_port",this);
	endfunction

	task run_phase(uvm_phase phase);
		fork
			begin
				forever begin
					@(w_vif.wr_mon_cb);
					if(w_vif.wr_mon_cb.wr_en == 1) begin
						w_t = wr_tx::type_id::create("w_t");
						w_t.wr_en = w_vif.wr_mon_cb.wr_en;
						w_t.wdata = w_vif.wr_mon_cb.wdata;
						w_t.full  = w_vif.wr_mon_cb.full;
						w_t.overflow = w_vif.wr_mon_cb.overflow;
						wr_ap_port.write(w_t);
						w_t.print();
					end
				end
			end

			begin
				forever begin
					@(r_vif.rd_mon_cb);
					if(r_vif.rd_mon_cb.rd_en == 1) begin
						r_t = rd_tx::type_id::create("r_t");
						r_t.rd_en = r_vif.rd_mon_cb.rd_en;
						wait(r_vif.rd_mon_cb.rdata!=0);
						r_t.rdata = r_vif.rd_mon_cb.rdata;
						r_t.empty  = r_vif.rd_mon_cb.empty;
						r_t.underflow = r_vif.rd_mon_cb.underflow;
						rd_ap_port.write(r_t);
						r_t.print();
					end
				end
			end
		join
	endtask
endclass
