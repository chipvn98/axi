module axi_stimulus (axi_if axi);

  initial begin
    // Reset all signals
    axi.AWVALID = 0; axi.AWREADY = 0;
    axi.WVALID  = 0; axi.WREADY  = 0; axi.WLAST = 0;
    axi.BVALID  = 0; axi.BREADY  = 0;
    axi.ARVALID = 0; axi.ARREADY = 0;
    axi.RVALID  = 0; axi.RREADY = 0; axi.RLAST = 0;
    axi.WDATA   = 0; axi.RDATA = 0;
    axi.AWADDR  = 0; axi.ARADDR = 0;
  end

  initial begin
    wait (axi.ARESETn);

    // Transaction 1: Write
    axi.AWADDR  = 32'h100; axi.AWVALID = 1;
    wait (axi.AWREADY==1); #1; axi.AWVALID = 0;
    axi.WDATA = 32'hDEAD_BEEF; axi.WSTRB = 4'hF; axi.WLAST = 1; axi.WVALID = 1;
    wait (axi.WREADY==1); #1; axi.WVALID=0; axi.WLAST=0;
    axi.BVALID = 1; wait (axi.BREADY==1); #1; axi.BVALID=0;

    // Transaction 2: Read
    axi.ARADDR = 32'h200; axi.ARVALID = 1;
    wait (axi.ARREADY==1); #1; axi.ARVALID = 0;
    axi.RDATA = 32'hCAFE_BABE; axi.RVALID = 1; axi.RLAST = 1;
    wait (axi.RREADY==1); #1; axi.RVALID = 0; axi.RLAST = 0;

    // Transaction 3: Write
    axi.AWADDR  = 32'h300; axi.AWVALID = 1;
    wait (axi.AWREADY==1); #1; axi.AWVALID=0;
    axi.WDATA = 32'h12345678; axi.WSTRB = 4'hF; axi.WLAST=1; axi.WVALID=1;
    wait (axi.WREADY==1); #1; axi.WVALID=0; axi.WLAST=0;
    axi.BVALID = 1; wait (axi.BREADY==1); #1; axi.BVALID=0;

    // Transaction 4: Read
    axi.ARADDR = 32'h400; axi.ARVALID=1;
    wait (axi.ARREADY==1); #1; axi.ARVALID=0;
    axi.RDATA = 32'hFACE_C0DE; axi.RVALID=1; axi.RLAST=1;
    wait (axi.RREADY==1); #1; axi.RVALID=0; axi.RLAST=0;

    #50 $finish;
  end
endmodule
