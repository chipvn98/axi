module axi_coverage (axi_if axi);

  covergroup axi_cg @(posedge axi.ACLK);
    option.per_instance = 1;

    cp_aw : coverpoint (axi.AWVALID && axi.AWREADY);
    cp_w  : coverpoint (axi.WVALID  && axi.WREADY);
    cp_b  : coverpoint (axi.BVALID  && axi.BREADY);
    cp_ar : coverpoint (axi.ARVALID && axi.ARREADY);
    cp_r  : coverpoint (axi.RVALID  && axi.RREADY);
  endgroup

  axi_cg cg = new();

endmodule
