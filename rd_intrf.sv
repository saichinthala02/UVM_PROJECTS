interface rd_intrf(input reg rd_clk,rst);
	bit rd_en;
	bit[`DATA_WIDTH-1:0]rdata;
	bit empty,underflow;

	clocking rd_drv_cb @(posedge rd_clk);
		default input#0 output #1;
		output rd_en;
		input rdata,empty;
		input#1 underflow;
	endclocking

	clocking rd_mon_cb @(posedge rd_clk);
		default input#1;
		input rd_en,rdata,empty;
		input#0 underflow;
	endclocking

endinterface
