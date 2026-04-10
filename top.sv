module top;
	reg wr_clk,rd_clk,rst;
	wr_intrf w_pif(wr_clk,rst);
	rd_intrf r_pif(rd_clk,rst);
	
	asynch_fifo dut(.wr_clk(w_pif.wr_clk),
					.rd_clk(r_pif.rd_clk),
					.rst(w_pif.rst),
					.wr_en(w_pif.wr_en),
					.rd_en(r_pif.rd_en),
					.wdata(w_pif.wdata),
					.rdata(r_pif.rdata),
					.full(w_pif.full),
					.empty(r_pif.empty),
					.overflow(w_pif.overflow),
					.underflow(r_pif.underflow));

	fifo_assert dd(.wr_clk(w_pif.wr_clk),
					.rd_clk(r_pif.rd_clk),
					.rst(w_pif.rst),
					.wr_en(w_pif.wr_en),
					.rd_en(r_pif.rd_en),
					.wdata(w_pif.wdata),
					.rdata(r_pif.rdata),
					.full(w_pif.full),
					.empty(r_pif.empty),
					.overflow(w_pif.overflow),
					.underflow(r_pif.underflow));				

	always #5 wr_clk = ~wr_clk;
	always #7 rd_clk = ~rd_clk;	
	
	initial begin
		wr_clk = 0;
		rd_clk = 0;
		rst = 1;
		repeat(2)@(posedge wr_clk);
		rst = 0;
	end

	initial begin
		uvm_config_db#(virtual wr_intrf)::set(null,"*","w_vif",w_pif);
		uvm_config_db#(virtual rd_intrf)::set(null,"*","r_vif",r_pif);
	end

	initial begin
		run_test("nwr_nrd_test");
	end
endmodule
