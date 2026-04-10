interface wr_intrf(input reg wr_clk,rst);
	bit wr_en;
	bit[`DATA_WIDTH-1:0]wdata;
	bit full,overflow;

	clocking wr_drv_cb @(posedge wr_clk);
		default input#0 output #1;
		output wr_en,wdata;
		input#1 overflow;
		input full;
	endclocking

	clocking wr_mon_cb @(posedge wr_clk);
		default input#1;
		input wr_en,wdata,full;
		input#0 overflow; 
	endclocking
endinterface
