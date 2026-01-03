module axi_assertions (axi_if axi);

  default disable iff (!axi.ARESETn);

  // 1. VALID hold until READY
  assert property (@(posedge axi.ACLK)
    (axi.AWVALID && !axi.AWREADY) |=> axi.AWVALID
  );
  cover property (@(posedge axi.ACLK)
    (axi.AWVALID && !axi.AWREADY) ##1 axi.AWREADY
  );

  // 2. READY only when VALID
  assert property (@(posedge axi.ACLK)
    axi.AWREADY |-> axi.AWVALID
  );
  cover property (@(posedge axi.ACLK)
    axi.AWREADY && axi.AWVALID
  );

  // 3. Handshake occurs when VALID & READY
  assert property (@(posedge axi.ACLK)
    (axi.AWVALID && axi.AWREADY) |-> $stable(axi.AWVALID)
  );
  cover property (@(posedge axi.ACLK)
    axi.AWVALID && axi.AWREADY
  );

  // 4. AWADDR stable until READY
  assert property (@(posedge axi.ACLK)
    (axi.AWVALID && !axi.AWREADY)
      |-> $stable({axi.AWADDR, axi.AWLEN, axi.AWSIZE, axi.AWBURST})
  );
  cover property (@(posedge axi.ACLK)
    (axi.AWVALID && !axi.AWREADY) ##1 axi.AWREADY
  );

  // 5. WDATA stable until WREADY
  assert property (@(posedge axi.ACLK)
    (axi.WVALID && !axi.WREADY)
      |-> $stable({axi.WDATA, axi.WSTRB, axi.WLAST})
  );
  cover property (@(posedge axi.ACLK)
    axi.WVALID && axi.WREADY
  );

  // 6. WLAST only with WVALID
  assert property (@(posedge axi.ACLK)
    axi.WLAST |-> axi.WVALID
  );
  cover property (@(posedge axi.ACLK)
    axi.WVALID && axi.WLAST
  );

  // 7. BVALID hold until BREADY
  assert property (@(posedge axi.ACLK)
    (axi.BVALID && !axi.BREADY) |=> axi.BVALID
  );
  cover property (@(posedge axi.ACLK)
    axi.BVALID && axi.BREADY
  );

  // 8. ARADDR stable until ARREADY
  assert property (@(posedge axi.ACLK)
    (axi.ARVALID && !axi.ARREADY)
      |-> $stable({axi.ARADDR, axi.ARLEN, axi.ARSIZE, axi.ARBURST})
  );
  cover property (@(posedge axi.ACLK)
    (axi.ARVALID && !axi.ARREADY) ##1 axi.ARREADY
  );

  // 9. RVALID hold until RREADY
  assert property (@(posedge axi.ACLK)
    (axi.RVALID && !axi.RREADY) |=> axi.RVALID
  );
  cover property (@(posedge axi.ACLK)
    axi.RVALID && axi.RREADY
  );

  // 10. RLAST only on last beat
  assert property (@(posedge axi.ACLK)
    axi.RLAST |-> axi.RVALID
  );
  cover property (@(posedge axi.ACLK)
    axi.RVALID && axi.RLAST
  );

endmodule
