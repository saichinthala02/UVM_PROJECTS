class mem_mon extends uvm_monitor;
	mem_tx tx;
	uvm_analysis_port#(mem_tx) ap_port;
	virtual mem_intrf vif;
	`uvm_component_utils(mem_mon)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		ap_port = new("ap_port",this);
		vif = top.pif;
	endfunction

	task run_phase(uvm_phase phase);
		forever begin
			@(vif.mon_cb);
			if(vif.mon_cb.valid == 1 && vif.mon_cb.ready==1)begin
				tx = mem_tx::type_id::create("tx");
				tx.wr_rd = vif.mon_cb.wr_rd;
				tx.addr = vif.mon_cb.addr;
				if(vif.mon_cb.wr_rd==1) tx.wdata = vif.mon_cb.wdata;
				else tx.wdata = 0;

				if(vif.mon_cb.wr_rd ==0 )begin
					@(vif.mon_cb);
					tx.rdata = vif.mon_cb.rdata;
				end
				else tx.rdata = 0;
				tx.print();
				ap_port.write(tx);
			end
		end
	endtask
endclass
