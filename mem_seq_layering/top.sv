module top;
	reg clk,rst;
	mem_intrf pif(clk,rst);

	memory dut(.clk(pif.clk),
			.rst   (pif.rst),
			.wr_rd (pif.wr_rd),
			.addr  (pif.addr),
			.wdata (pif.wdata),
			.rdata (pif.rdata),
			.valid (pif.valid),
			.ready (pif.ready));


	initial begin
		//run_test("mem_10_tx_test");
		//run_test("mem_1wr_1rd_test");
		run_test("mem_nwr_nrd_test");
	end

	initial begin
		uvm_config_db#(virtual mem_intrf)::set(uvm_root::get(),"*","memory_intrf",pif);
	end

	always #5 clk=~clk;
	initial begin
		clk=0;
		rst=1;
		repeat(2)@(posedge clk);
		rst=0;
	end
endmodule
