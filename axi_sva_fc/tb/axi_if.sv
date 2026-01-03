interface axi_if(input logic ACLK, input logic ARESETn);

  // Write address channel
  logic [31:0] AWADDR;
  logic [7:0]  AWLEN;
  logic [2:0]  AWSIZE;
  logic [1:0]  AWBURST;
  logic        AWVALID;
  logic        AWREADY;

  // Write data channel
  logic [31:0] WDATA;
  logic [3:0]  WSTRB;
  logic        WLAST;
  logic        WVALID;
  logic        WREADY;

  // Write response channel
  logic        BVALID;
  logic        BREADY;

  // Read address channel
  logic [31:0] ARADDR;
  logic [7:0]  ARLEN;
  logic [2:0]  ARSIZE;
  logic [1:0]  ARBURST;
  logic        ARVALID;
  logic        ARREADY;

  // Read data channel
  logic [31:0] RDATA;
  logic        RVALID;
  logic        RREADY;
  logic        RLAST;

endinterface
