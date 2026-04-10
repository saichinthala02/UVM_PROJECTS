`uvm_analysis_imp_decl(_a)
`uvm_analysis_imp_decl(_b)
class fifo_cov extends uvm_component;
	`uvm_component_utils(fifo_cov)
	
	uvm_analysis_imp_a#(wr_tx,fifo_cov) wr_ap_export; 
	uvm_analysis_imp_b#(rd_tx,fifo_cov) rd_ap_export; 
	wr_tx w_t;
	rd_tx r_t;
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		wr_ap_export = new("wr_ap_export",this);
		rd_ap_export = new("rd_ap_export",this);
	endfunction

	covergroup cg1;
		coverpoint w_t.wr_en{
			bins WRITES = {1'b1};
		}
	endgroup
	covergroup cg2;
		coverpoint r_t.rd_en{
			bins READS = {1'b1};
		}
	endgroup
	function new(string name="",uvm_component parent);
		super.new(name,parent);
		cg1=new();
		cg2=new();
	endfunction

	virtual function void write_a(wr_tx t);
		$cast(w_t,t);
		cg1.sample();
	endfunction

	virtual function void write_b(rd_tx t);
		$cast(r_t,t);
		cg2.sample();
	endfunction
endclass
