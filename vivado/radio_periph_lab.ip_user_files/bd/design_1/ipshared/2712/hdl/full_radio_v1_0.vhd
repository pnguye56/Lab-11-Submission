library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity full_radio_v1_0 is
  generic (
    C_S00_AXI_DATA_WIDTH : integer := 32;
    C_S00_AXI_ADDR_WIDTH : integer := 5   -- expanded: 0x00..0x1C
  );
  port (
    -- AXIS out (to DAC/ILA)
    m_axis_aclk    : in  std_logic;
    m_axis_aresetn : in  std_logic;
    m_axis_tdata   : out std_logic_vector(31 downto 0);
    m_axis_tvalid  : out std_logic;
    m_axis_tready  : in  std_logic;
    m_axis_tlast   : out std_logic;

    -- AXI-Lite
    s00_axi_aclk    : in  std_logic;
    s00_axi_aresetn : in  std_logic;
    s00_axi_awaddr  : in  std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
    s00_axi_awprot  : in  std_logic_vector(2 downto 0);
    s00_axi_awvalid : in  std_logic;
    s00_axi_awready : out std_logic;
    s00_axi_wdata   : in  std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
    s00_axi_wstrb   : in  std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0);
    s00_axi_wvalid  : in  std_logic;
    s00_axi_wready  : out std_logic;
    s00_axi_bresp   : out std_logic_vector(1 downto 0);
    s00_axi_bvalid  : out std_logic;
    s00_axi_bready  : in  std_logic;
    s00_axi_araddr  : in  std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
    s00_axi_arprot  : in  std_logic_vector(2 downto 0);
    s00_axi_arvalid : in  std_logic;
    s00_axi_arready : out std_logic;
    s00_axi_rdata   : out std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
    s00_axi_rresp   : out std_logic_vector(1 downto 0);
    s00_axi_rvalid  : out std_logic;
    s00_axi_rready  : in  std_logic
  );
end entity full_radio_v1_0;

architecture arch_imp of full_radio_v1_0 is
  ---------------------------------------------------------------------------
  -- AXI register block
  ---------------------------------------------------------------------------
  component full_radio_v1_0_S00_AXI is
    generic (
      C_S_AXI_DATA_WIDTH : integer := 32;
      C_S_AXI_ADDR_WIDTH : integer := 5
    );
    port (
      -- original outputs
      slv_reg0_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
      slv_reg1_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
      slv_reg2_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
      slv_reg3_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);

      -- NEW: FIFO + control handshake
      fifo_count_in        : in  std_logic_vector(31 downto 0);
      fifo_data_in         : in  std_logic_vector(31 downto 0);
      fifo_pop_out         : out std_logic;  -- 1-cycle pulse on read of 0x10
      ctrl_stream_en_out   : out std_logic;

      -- AXI-Lite bus
      S_AXI_ACLK    : in  std_logic;
      S_AXI_ARESETN : in  std_logic;
      S_AXI_AWADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
      S_AXI_AWPROT  : in  std_logic_vector(2 downto 0);
      S_AXI_AWVALID : in  std_logic;
      S_AXI_AWREADY : out std_logic;
      S_AXI_WDATA   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
      S_AXI_WSTRB   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
      S_AXI_WVALID  : in  std_logic;
      S_AXI_WREADY  : out std_logic;
      S_AXI_BRESP   : out std_logic_vector(1 downto 0);
      S_AXI_BVALID  : out std_logic;
      S_AXI_BREADY  : in  std_logic;
      S_AXI_ARADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
      S_AXI_ARPROT  : in  std_logic_vector(2 downto 0);
      S_AXI_ARVALID : in  std_logic;
      S_AXI_ARREADY : out std_logic;
      S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
      S_AXI_RRESP   : out std_logic_vector(1 downto 0);
      S_AXI_RVALID  : out std_logic;
      S_AXI_RREADY  : in  std_logic
    );
  end component;

  ---------------------------------------------------------------------------
  -- Radio datapath (unchanged)
  ---------------------------------------------------------------------------
  component radio_chain is
    port (
      clk125          : in  std_logic;
      rstn125         : in  std_logic;
      phase_inc_adc   : in  std_logic_vector(31 downto 0);
      phase_inc_tuner : in  std_logic_vector(31 downto 0);
      volume_word     : in  std_logic_vector(31 downto 0);
      m_axis_tdata    : out std_logic_vector(31 downto 0);
      m_axis_tvalid   : out std_logic;
      m_axis_tready   : in  std_logic;
      m_axis_tlast    : out std_logic
    );
  end component;

  -- AXI reg wires
  signal reg0_s, reg1_s, reg2_s, reg3_s : std_logic_vector(31 downto 0);

  -- Internal stream from radio_chain
  signal rc_tdata  : std_logic_vector(31 downto 0);
  signal rc_tvalid : std_logic;
  signal rc_tlast  : std_logic;

  -- Control
  signal stream_en : std_logic;

  -- FIFO (single-clock, simple)
  constant DEPTH_LOG2 : integer := 12;  -- 4096 words
  type ram_t is array (0 to (2**DEPTH_LOG2)-1) of std_logic_vector(31 downto 0);
  signal ram        : ram_t;
  signal wr_ptr     : unsigned(DEPTH_LOG2-1 downto 0) := (others=>'0');
  signal rd_ptr     : unsigned(DEPTH_LOG2-1 downto 0) := (others=>'0');
  signal fifo_count : unsigned(31 downto 0)           := (others=>'0');
  signal fifo_head  : std_logic_vector(31 downto 0);
  signal fifo_pop_p : std_logic;

begin
  ---------------------------------------------------------------------------
  -- AXI register block
  ---------------------------------------------------------------------------
  u_axi_regs : full_radio_v1_0_S00_AXI
    generic map (
      C_S_AXI_DATA_WIDTH => C_S00_AXI_DATA_WIDTH,
      C_S_AXI_ADDR_WIDTH => C_S00_AXI_ADDR_WIDTH
    )
    port map (
      slv_reg0_out  => reg0_s,
      slv_reg1_out  => reg1_s,
      slv_reg2_out  => reg2_s,
      slv_reg3_out  => reg3_s,

      fifo_count_in        => std_logic_vector(fifo_count),
      fifo_data_in         => fifo_head,
      fifo_pop_out         => fifo_pop_p,
      ctrl_stream_en_out   => stream_en,

      S_AXI_ACLK    => s00_axi_aclk,
      S_AXI_ARESETN => s00_axi_aresetn,
      S_AXI_AWADDR  => s00_axi_awaddr,
      S_AXI_AWPROT  => s00_axi_awprot,
      S_AXI_AWVALID => s00_axi_awvalid,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WDATA   => s00_axi_wdata,
      S_AXI_WSTRB   => s00_axi_wstrb,
      S_AXI_WVALID  => s00_axi_wvalid,
      S_AXI_WREADY  => s00_axi_wready,
      S_AXI_BRESP   => s00_axi_bresp,
      S_AXI_BVALID  => s00_axi_bvalid,
      S_AXI_BREADY  => s00_axi_bready,
      S_AXI_ARADDR  => s00_axi_araddr,
      S_AXI_ARPROT  => s00_axi_arprot,
      S_AXI_ARVALID => s00_axi_arvalid,
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_RDATA   => s00_axi_rdata,
      S_AXI_RRESP   => s00_axi_rresp,
      S_AXI_RVALID  => s00_axi_rvalid,
      S_AXI_RREADY  => s00_axi_rready
    );

  ---------------------------------------------------------------------------
  -- Radio core (unchanged I/Q generation/decimation/volume)
  ---------------------------------------------------------------------------
  u_radio_chain : radio_chain
    port map (
      clk125          => s00_axi_aclk,
      rstn125         => s00_axi_aresetn,
      phase_inc_adc   => reg0_s,  -- 0x00
      phase_inc_tuner => reg1_s,  -- 0x04
      volume_word     => reg2_s,  -- 0x08
      m_axis_tdata    => rc_tdata,
      m_axis_tvalid   => rc_tvalid,
      m_axis_tready   => m_axis_tready,
      m_axis_tlast    => rc_tlast
    );

  -- Gate the exported valid with software enable (bit0 @ 0x18)
  m_axis_tdata  <= rc_tdata;
  m_axis_tvalid <= rc_tvalid and stream_en;
  m_axis_tlast  <= rc_tlast;  -- radio_chain drives '0'

  ---------------------------------------------------------------------------
  -- Simple internal FIFO (push from stream, pop on CPU read @ 0x10)
  ---------------------------------------------------------------------------
  fifo_head <= ram(to_integer(rd_ptr));

  process(s00_axi_aclk)
  begin
    if rising_edge(s00_axi_aclk) then
      if s00_axi_aresetn='0' then
        wr_ptr     <= (others=>'0');
        rd_ptr     <= (others=>'0');
        fifo_count <= (others=>'0');
      else
        -- PUSH: accept samples when enabled; drop if full (no backpressure)
        if (stream_en='1' and rc_tvalid='1' and
            fifo_count < to_unsigned(2**DEPTH_LOG2, 32)) then
          ram(to_integer(wr_ptr)) <= rc_tdata;
          wr_ptr     <= wr_ptr + 1;
          fifo_count <= fifo_count + 1;
        end if;

        -- POP: one word per CPU read of 0x10 if not empty
        if (fifo_pop_p='1' and fifo_count > 0) then
          rd_ptr     <= rd_ptr + 1;
          fifo_count <= fifo_count - 1;
        end if;
      end if;
    end if;
  end process;

end architecture arch_imp;