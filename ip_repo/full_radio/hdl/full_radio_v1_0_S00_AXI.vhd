library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity full_radio_v1_0_S00_AXI is
  generic (
    C_S_AXI_DATA_WIDTH : integer := 32;
    C_S_AXI_ADDR_WIDTH : integer := 5
  );
  port (
    -- existing register outputs
    slv_reg0_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    slv_reg1_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    slv_reg2_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    slv_reg3_out  : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);

    -- NEW: FIFO + control handshake with the top
    fifo_count_in        : in  std_logic_vector(31 downto 0);  -- 0x14
    fifo_data_in         : in  std_logic_vector(31 downto 0);  -- 0x10
    fifo_pop_out         : out std_logic;                      -- pulse on read 0x10
    ctrl_stream_en_out   : out std_logic;                      -- 0x18 bit0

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
end entity full_radio_v1_0_S00_AXI;

architecture arch_imp of full_radio_v1_0_S00_AXI is
  -- AXI bookkeeping
  signal axi_awaddr   : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
  signal axi_awready  : std_logic;
  signal axi_wready   : std_logic;
  signal axi_bresp    : std_logic_vector(1 downto 0);
  signal axi_bvalid   : std_logic;
  signal axi_araddr   : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
  signal axi_arready  : std_logic;
  signal axi_rdata    : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
  signal axi_rresp    : std_logic_vector(1 downto 0);
  signal axi_rvalid   : std_logic;

  -- address decode
  constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH/32) + 1; -- =2 for 32-bit
  constant OPT_MEM_ADDR_BITS : integer := 2;  -- 3-bit word index: 0..7

  -- user regs
  signal slv_reg0       : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
  signal slv_reg1       : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
  signal slv_reg2       : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
  signal counter32      : unsigned(31 downto 0) := (others => '0');
  signal ctrl_stream_en : std_logic := '0';

  -- helpers
  signal slv_reg_rden : std_logic;
  signal slv_reg_wren : std_logic;
  signal reg_data_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
  signal aw_en        : std_logic;

begin
  -- AXI outputs
  S_AXI_AWREADY <= axi_awready;
  S_AXI_WREADY  <= axi_wready;
  S_AXI_BRESP   <= axi_bresp;
  S_AXI_BVALID  <= axi_bvalid;
  S_AXI_ARREADY <= axi_arready;
  S_AXI_RDATA   <= axi_rdata;
  S_AXI_RRESP   <= axi_rresp;
  S_AXI_RVALID  <= axi_rvalid;

  -- user outputs
  slv_reg0_out       <= slv_reg0;
  slv_reg1_out       <= slv_reg1;
  slv_reg2_out       <= slv_reg2;
  slv_reg3_out       <= std_logic_vector(counter32);
  ctrl_stream_en_out <= ctrl_stream_en;

  -- free-running counter (0x0C)
  process(S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        counter32 <= (others=>'0');
      else
        counter32 <= counter32 + 1;
      end if;
    end if;
  end process;

  -- AWREADY
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_awready <= '0';
        aw_en       <= '1';
      else
        if (axi_awready='0' and S_AXI_AWVALID='1' and S_AXI_WVALID='1' and aw_en='1') then
          axi_awready <= '1';
          aw_en       <= '0';
        elsif (S_AXI_BREADY='1' and axi_bvalid='1') then
          aw_en       <= '1';
          axi_awready <= '0';
        else
          axi_awready <= '0';
        end if;
      end if;
    end if;
  end process;

  -- AWADDR latch
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_awaddr <= (others=>'0');
      else
        if (axi_awready='0' and S_AXI_AWVALID='1' and S_AXI_WVALID='1' and aw_en='1') then
          axi_awaddr <= S_AXI_AWADDR;
        end if;
      end if;
    end if;
  end process;

  -- WREADY
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_wready <= '0';
      else
        if (axi_wready='0' and S_AXI_WVALID='1' and S_AXI_AWVALID='1' and aw_en='1') then
          axi_wready <= '1';
        else
          axi_wready <= '0';
        end if;
      end if;
    end if;
  end process;

  slv_reg_wren <= axi_wready and S_AXI_WVALID and axi_awready and S_AXI_AWVALID;

  -- WRITE decode: 0x00, 0x04, 0x08, 0x18 (control)
  process (S_AXI_ACLK)
    variable loc_addr   : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    variable byte_index : integer;
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        slv_reg0       <= (others=>'0');
        slv_reg1       <= (others=>'0');
        slv_reg2       <= (others=>'0');
        ctrl_stream_en <= '0';
      else
        loc_addr := axi_awaddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
        if (slv_reg_wren='1') then
          case loc_addr is
            when b"000" =>       -- 0x00 phase_inc_adc
              for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                if (S_AXI_WSTRB(byte_index)='1') then
                  slv_reg0(byte_index*8+7 downto byte_index*8) <=
                    S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                end if;
              end loop;

            when b"001" =>       -- 0x04 phase_inc_tuner
              for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                if (S_AXI_WSTRB(byte_index)='1') then
                  slv_reg1(byte_index*8+7 downto byte_index*8) <=
                    S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                end if;
              end loop;

            when b"010" =>       -- 0x08 volume_word
              for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                if (S_AXI_WSTRB(byte_index)='1') then
                  slv_reg2(byte_index*8+7 downto byte_index*8) <=
                    S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                end if;
              end loop;

            when b"110" =>       -- 0x18 CONTROL (bit0 = stream enable)
              if (S_AXI_WSTRB(0)='1') then
                ctrl_stream_en <= S_AXI_WDATA(0);
              end if;

            when others => null; -- 0x0C counter is RO; 0x10/0x14 are RO
          end case;
        end if;
      end if;
    end if;
  end process;

  -- B channel
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_bvalid <= '0';
        axi_bresp  <= "00";
      else
        if (axi_awready='1' and S_AXI_AWVALID='1' and axi_wready='1' and S_AXI_WVALID='1' and axi_bvalid='0') then
          axi_bvalid <= '1'; axi_bresp <= "00";
        elsif (S_AXI_BREADY='1' and axi_bvalid='1') then
          axi_bvalid <= '0';
        end if;
      end if;
    end if;
  end process;

  -- AR channel
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_arready <= '0';
        axi_araddr  <= (others => '1');
      else
        if (axi_arready='0' and S_AXI_ARVALID='1') then
          axi_arready <= '1';
          axi_araddr  <= S_AXI_ARADDR;
        else
          axi_arready <= '0';
        end if;
      end if;
    end if;
  end process;

  -- R channel valid
  process (S_AXI_ACLK)
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_rvalid <= '0';
        axi_rresp  <= "00";
      else
        if (axi_arready='1' and S_AXI_ARVALID='1' and axi_rvalid='0') then
          axi_rvalid <= '1';
          axi_rresp  <= "00"; -- OKAY
        elsif (axi_rvalid='1' and S_AXI_RREADY='1') then
          axi_rvalid <= '0';
        end if;
      end if;
    end if;
  end process;

  slv_reg_rden <= axi_arready and S_AXI_ARVALID and (not axi_rvalid);

  -- READ mux
  -- 0x00: slv_reg0 | 0x04: slv_reg1 | 0x08: slv_reg2 | 0x0C: counter32
  -- 0x10: FIFO_DATA (pop) | 0x14: FIFO_COUNT | 0x18: CONTROL (bit0)
  process (slv_reg0, slv_reg1, slv_reg2, counter32, fifo_data_in, fifo_count_in, axi_araddr, ctrl_stream_en)
    variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
  begin
    loc_addr := axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
    case loc_addr is
      when b"000" => reg_data_out <= slv_reg0;                        -- 0x00
      when b"001" => reg_data_out <= slv_reg1;                        -- 0x04
      when b"010" => reg_data_out <= slv_reg2;                        -- 0x08
      when b"011" => reg_data_out <= std_logic_vector(counter32);     -- 0x0C
      when b"100" => reg_data_out <= fifo_data_in;                    -- 0x10 (pop)
      when b"101" => reg_data_out <= fifo_count_in;                   -- 0x14
      when b"110" => reg_data_out <= (31 downto 1 => '0') & ctrl_stream_en; -- 0x18
      when others => reg_data_out <= (others=>'0');
    end case;
  end process;

  -- drive RDATA and emit POP pulse when reading 0x10
  process (S_AXI_ACLK)
    variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
  begin
    if rising_edge(S_AXI_ACLK) then
      if S_AXI_ARESETN='0' then
        axi_rdata    <= (others=>'0');
        fifo_pop_out <= '0';
      else
        fifo_pop_out <= '0';
        if (slv_reg_rden='1') then
          axi_rdata <= reg_data_out;
          loc_addr  := axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
          if (loc_addr = b"100") then    -- read of 0x10
            fifo_pop_out <= '1';
          end if;
        end if;
      end if;
    end if;
  end process;

end architecture arch_imp;