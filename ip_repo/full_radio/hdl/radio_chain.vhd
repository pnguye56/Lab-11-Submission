library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity radio_chain is
    port (
        clk125          : in  std_logic;
        rstn125         : in  std_logic;
        phase_inc_adc   : in  std_logic_vector(31 downto 0); -- 0x00
        phase_inc_tuner : in  std_logic_vector(31 downto 0); -- 0x04
        volume_word     : in  std_logic_vector(31 downto 0); -- 0x08
        m_axis_tdata    : out std_logic_vector(31 downto 0);
        m_axis_tvalid   : out std_logic;
        m_axis_tready   : in  std_logic;
        m_axis_tlast    : out std_logic
    );
end entity radio_chain;

architecture rtl of radio_chain is
    component dds_compiler_0
      port (
        aclk                : in  std_logic;
        aresetn             : in  std_logic;
        s_axis_phase_tvalid : in  std_logic;
        s_axis_phase_tdata  : in  std_logic_vector(31 downto 0);
        m_axis_data_tvalid  : out std_logic;
        m_axis_data_tdata   : out std_logic_vector(31 downto 0)
      );
    end component;

    component fir40_I
      port (
        aclk               : in  std_logic;
        aresetn            : in  std_logic;
        s_axis_data_tdata  : in  std_logic_vector(15 downto 0);
        s_axis_data_tvalid : in  std_logic;
        m_axis_data_tdata  : out std_logic_vector(15 downto 0);
        m_axis_data_tvalid : out std_logic
      );
    end component;

    component fir40_Q
      port (
        aclk               : in  std_logic;
        aresetn            : in  std_logic;
        s_axis_data_tdata  : in  std_logic_vector(15 downto 0);
        s_axis_data_tvalid : in  std_logic;
        m_axis_data_tdata  : out std_logic_vector(15 downto 0);
        m_axis_data_tvalid : out std_logic
      );
    end component;

    component fir64_I
      port (
        aclk               : in  std_logic;
        aresetn            : in  std_logic;
        s_axis_data_tdata  : in  std_logic_vector(15 downto 0);
        s_axis_data_tvalid : in  std_logic;
        m_axis_data_tdata  : out std_logic_vector(15 downto 0);
        m_axis_data_tvalid : out std_logic
      );
    end component;

    component fir64_Q
      port (
        aclk               : in  std_logic;
        aresetn            : in  std_logic;
        s_axis_data_tdata  : in  std_logic_vector(15 downto 0);
        s_axis_data_tvalid : in  std_logic;
        m_axis_data_tdata  : out std_logic_vector(15 downto 0);
        m_axis_data_tvalid : out std_logic
      );
    end component;

    signal adc_valid  : std_logic;
    signal adc_data   : std_logic_vector(31 downto 0);
    signal lo_valid   : std_logic;
    signal lo_data    : std_logic_vector(31 downto 0);
    signal adc_i      : signed(15 downto 0);
    signal adc_q      : signed(15 downto 0);
    signal lo_i       : signed(15 downto 0);
    signal lo_q       : signed(15 downto 0);
    signal mul_i_i    : signed(31 downto 0);
    signal mul_q_q    : signed(31 downto 0);
    signal mul_q_i    : signed(31 downto 0);
    signal mul_i_q    : signed(31 downto 0);
    signal mixed_i32  : signed(31 downto 0);
    signal mixed_q32  : signed(31 downto 0);
    signal baseband_i16 : signed(15 downto 0);
    signal baseband_q16 : signed(15 downto 0);
    signal i_after40     : std_logic_vector(15 downto 0);
    signal i_after40_val : std_logic;
    signal q_after40     : std_logic_vector(15 downto 0);
    signal q_after40_val : std_logic;
    signal i_after64     : std_logic_vector(15 downto 0);
    signal i_after64_val : std_logic;
    signal q_after64     : std_logic_vector(15 downto 0);
    signal q_after64_val : std_logic;
    signal vol_mag   : signed(15 downto 0);
    signal vol_i32   : signed(31 downto 0);
    signal vol_q32   : signed(31 downto 0);
    signal vol_i16   : signed(15 downto 0);
    signal vol_q16   : signed(15 downto 0);

begin
    -- Fake ADC tone DDS
    dds_adc : dds_compiler_0
      port map (
        aclk                => clk125,
        aresetn             => rstn125,
        s_axis_phase_tvalid => '1',
        s_axis_phase_tdata  => phase_inc_adc,
        m_axis_data_tvalid  => adc_valid,
        m_axis_data_tdata   => adc_data
      );

    -- Tuner DDS
    dds_lo : dds_compiler_0
      port map (
        aclk                => clk125,
        aresetn             => rstn125,
        s_axis_phase_tvalid => '1',
        s_axis_phase_tdata  => phase_inc_tuner,
        m_axis_data_tvalid  => lo_valid,
        m_axis_data_tdata   => lo_data
      );

    -- Unpack I/Q
    adc_i <= signed(adc_data(15 downto 0));
    adc_q <= signed(adc_data(31 downto 16));

    lo_i  <= signed(lo_data(15 downto 0));
    lo_q  <= signed(lo_data(31 downto 16));

    mul_i_i <= adc_i * lo_i;
    mul_q_q <= adc_q * lo_q;
    mul_q_i <= adc_q * lo_i;
    mul_i_q <= adc_i * lo_q;

    mixed_i32 <= mul_i_i + mul_q_q;
    mixed_q32 <= mul_q_i - mul_i_q;

    -- Truncate
    baseband_i16 <= mixed_i32(30 downto 15);
    baseband_q16 <= mixed_q32(30 downto 15);

    -- Stage 1 decimator
    u_fir40_I : fir40_I
      port map (
        aclk               => clk125,
        aresetn            => rstn125,
        s_axis_data_tdata  => std_logic_vector(baseband_i16),
        s_axis_data_tvalid => '1',
        m_axis_data_tdata  => i_after40,
        m_axis_data_tvalid => i_after40_val
      );

    u_fir40_Q : fir40_Q
      port map (
        aclk               => clk125,
        aresetn            => rstn125,
        s_axis_data_tdata  => std_logic_vector(baseband_q16),
        s_axis_data_tvalid => '1',
        m_axis_data_tdata  => q_after40,
        m_axis_data_tvalid => q_after40_val
      );

    -- Stage 2 decimator
    u_fir64_I : fir64_I
      port map (
        aclk               => clk125,
        aresetn            => rstn125,
        s_axis_data_tdata  => i_after40,
        s_axis_data_tvalid => i_after40_val,
        m_axis_data_tdata  => i_after64,
        m_axis_data_tvalid => i_after64_val
      );

    u_fir64_Q : fir64_Q
      port map (
        aclk               => clk125,
        aresetn            => rstn125,
        s_axis_data_tdata  => q_after40,
        s_axis_data_tvalid => q_after40_val,
        m_axis_data_tdata  => q_after64,
        m_axis_data_tvalid => q_after64_val
      );

    -- Volume at audio rate
    vol_mag <= signed(volume_word(15 downto 0));

    vol_i32 <= signed(i_after64) * vol_mag;
    vol_q32 <= signed(q_after64) * vol_mag;

    vol_i16 <= vol_i32(29 downto 14);
    vol_q16 <= vol_q32(29 downto 14);

    m_axis_tdata  <= std_logic_vector(vol_q16) & std_logic_vector(vol_i16);

    m_axis_tvalid <= i_after64_val and q_after64_val;

    m_axis_tlast  <= '0';

end architecture rtl;
