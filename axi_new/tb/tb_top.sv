module tb_top;

  logic ACLK;
  logic ARESETn;

  // Clock
  initial begin
    ACLK = 0;
    forever #5 ACLK = ~ACLK;
  end

  // Reset
  initial begin
    ARESETn = 0;
    #20 ARESETn = 1;
  end

  // Interface
  axi_if axi_inst (ACLK, ARESETn);

  // Modules
  axi_assertions u_assert (axi_inst);
  axi_coverage   u_cov    (axi_inst);
  axi_stimulus   u_stim   (axi_inst);

  initial $display("=== Simulation started at %0t ===", $time);
  final $display("=== Simulation ended at %0t ===", $time);

endmodule
