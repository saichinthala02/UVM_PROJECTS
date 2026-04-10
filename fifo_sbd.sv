`uvm_analysis_imp_decl(_c)
`uvm_analysis_imp_decl(_d)
class fifo_sbd extends uvm_scoreboard;
	uvm_analysis_imp_c#(wr_tx,fifo_sbd) wr_ap_export; 
	uvm_analysis_imp_d#(rd_tx,fifo_sbd) rd_ap_export; 
	wr_tx w_t;
	rd_tx r_t;
	int que[$];
	int value;
	`uvm_component_utils(fifo_sbd)
	`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		wr_ap_export = new("wr_ap_export",this);
		rd_ap_export = new("rd_ap_export",this);
	endfunction

	virtual function void write_c(wr_tx t);
		$cast(w_t,t);
		que.push_back(w_t.wdata);
	endfunction

	virtual function void write_d(rd_tx t);
		$cast(r_t,t);
		if(que.size()!=0)begin
			value = que.pop_front();
			if(r_t.rdata == value) fifo_common::matchings++;
			else fifo_common::mismatchings++;
		end	
	endfunction

	function void report_phase(uvm_phase phase);
		if(fifo_common::matchings!=0 && fifo_common::mismatchings==0)begin
			`uvm_info("FIFO_SBD",$sformatf("----- TEST-PASSED -----"),UVM_NONE);
			`uvm_info("FIFO_SBD",$sformatf("     Matchings=%0d",fifo_common::matchings),UVM_NONE);
			`uvm_info("FIFO_SBD",$sformatf("   Mis-Matchings=%0d",fifo_common::mismatchings),UVM_NONE);
		end
		else begin
			`uvm_info("FIFO_SBD",$sformatf("----- TEST-FAILED -----"),UVM_NONE);
			`uvm_info("FIFO_SBD",$sformatf("     Matchings=%0d",fifo_common::matchings),UVM_NONE);
			`uvm_info("FIFO_SBD",$sformatf("   Mis-Matchings=%0d",fifo_common::mismatchings),UVM_NONE);
		end
	endfunction
	
endclass
