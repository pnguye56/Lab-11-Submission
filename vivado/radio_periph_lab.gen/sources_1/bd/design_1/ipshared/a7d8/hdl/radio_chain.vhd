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
        aclk                  : in  std_logic;
        aresetn               : in  std_logic;
        s_axis_phase_tvalid   : in  std_logic;
        s_axis_phase_tdata    : in  std_logic_vector(31 downto 0);
        m_axis_data_tvalid    : out std_logic;
        m_axis_data_tdata     : out std_logic_vector(31 downto 0)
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
    signal vol_mag    : signed(15 downto 0);
    signal mult_i     : signed(31 downto 0);
    signal mult_q     : signed(31 downto 0);
    signal vol_i16    : signed(15 downto 0);
    signal vol_q16    : signed(15 downto 0);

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

    baseband_i16 <= mixed_i32(30 downto 15);
    baseband_q16 <= mixed_q32(30 downto 15);

    -- Volume scaling
    vol_mag <= signed(volume_word(15 downto 0));

    mult_i  <= baseband_i16 * vol_mag;
    mult_q  <= baseband_q16 * vol_mag;

    vol_i16 <= mult_i(30 downto 15);
    vol_q16 <= mult_q(30 downto 15);

    m_axis_tdata  <= std_logic_vector(vol_q16) & std_logic_vector(vol_i16);

    m_axis_tvalid <= adc_valid and lo_valid;

    m_axis_tlast  <= '0';

end architecture rtl;
