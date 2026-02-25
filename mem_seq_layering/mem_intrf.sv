interface mem_intrf(input reg clk,rst);
	bit [`ADDR_WIDTH-1:0]addr;
	bit wr_rd,valid,ready;
	bit [`WIDTH-1:0]wdata,rdata;

	clocking drv_cb@(posedge clk);
		default input#0 output#1;
		input rdata,ready;
		output wr_rd,addr,wdata,valid;
	endclocking

	clocking mon_cb@(posedge clk);
		default input#1;
		input wr_rd,addr,wdata,valid,rdata,ready;
		//input #0 rdata,ready;
	endclocking
	
endinterface
