library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity radio_chain is
    port (
        -- 125 MHz radio / DAC domain
        clk125          : in  std_logic;
        rstn125         : in  std_logic;  -- active-low reset

        -- control words from AXI regs
        phase_inc_adc   : in  std_logic_vector(31 downto 0);
        phase_inc_tuner : in  std_logic_vector(31 downto 0);
        volume_word     : in  std_logic_vector(31 downto 0);

        -- stream out toward DAC
        m_axis_tdata    : out std_logic_vector(31 downto 0);
        m_axis_tvalid   : out std_logic;
        m_axis_tready   : in  std_logic;
        m_axis_tlast    : out std_logic
    );
end entity radio_chain;

architecture rtl of radio_chain is
    signal sample_i : std_logic_vector(15 downto 0) := (others => '0');
    signal sample_q : std_logic_vector(15 downto 0) := (others => '0');
begin

    process(clk125)
    begin
        if rising_edge(clk125) then
            if rstn125 = '0' then
                sample_i <= (others => '0');
                sample_q <= (others => '0');
            else
                -- placeholder / silence for now
                sample_i <= sample_i;
                sample_q <= sample_q;
            end if;
        end if;
    end process;

    -- pack Q(left), I(right)
    m_axis_tdata  <= sample_q & sample_i;
    m_axis_tvalid <= '1';
    m_axis_tlast  <= '0';

end architecture rtl;
