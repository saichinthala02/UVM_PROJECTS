class mem_sbd extends uvm_subscriber #(mem_tx);
	uvm_analysis_port#(mem_tx) ap_port;
	`uvm_component_utils(mem_sbd)
	`NEW_COMP
	mem_tx tx;
	int asso[int];

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
//		ap_port = new("sbd_ap_port",this);
	endfunction

	virtual function void write(mem_tx t);
		tx = new t;
		if(tx.wr_rd==1) asso[tx.addr]=tx.wdata;
		else begin

			if(tx.rdata==asso[tx.addr]) mem_common::matching++;
			else mem_common::mismatching++;
		end
	endfunction

	function void report_phase(uvm_phase phase);
		if(mem_common::matching!=0 && mem_common::mismatching==0)begin
			$display("=====================================");
			$display("Test Passed ");
			$display("Matchings:- %0d",mem_common::matching);
			$display("Mis-Matchings:- %0d",mem_common::mismatching);
			$display("=====================================");
		end
		else begin
			$display("=====================================");
			$display("Test failed");
			$display("Matchings:- %0d",mem_common::matching);
			$display("Mis-Matchings:- %0d",mem_common::mismatching);
			$display("=====================================");
		end
	endfunction
endclass
