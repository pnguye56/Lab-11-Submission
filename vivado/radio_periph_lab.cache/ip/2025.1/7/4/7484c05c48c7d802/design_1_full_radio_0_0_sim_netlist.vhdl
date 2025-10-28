-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Mon Oct 27 15:31:13 2025
-- Host        : DESKTOP-2G2NMFR running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_full_radio_0_0_sim_netlist.vhdl
-- Design      : design_1_full_radio_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0_S00_AXI is
  port (
    s00_axi_awready : out STD_LOGIC;
    clear : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    O : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[11]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[15]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[19]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[23]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg0_reg[25]_0\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    tone_i0 : out STD_LOGIC_VECTOR ( 14 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \tone_i_reg[4]\ : in STD_LOGIC;
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \tone_i_reg[8]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \tone_i_reg[12]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \tone_i_reg[15]\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \phase_acc_reg[3]\ : in STD_LOGIC;
    \phase_acc_reg[3]_0\ : in STD_LOGIC;
    \phase_acc_reg[3]_1\ : in STD_LOGIC;
    \phase_acc_reg[3]_2\ : in STD_LOGIC;
    \phase_acc_reg[7]\ : in STD_LOGIC;
    \phase_acc_reg[7]_0\ : in STD_LOGIC;
    \phase_acc_reg[7]_1\ : in STD_LOGIC;
    \phase_acc_reg[7]_2\ : in STD_LOGIC;
    \phase_acc_reg[11]\ : in STD_LOGIC;
    \phase_acc_reg[11]_0\ : in STD_LOGIC;
    \phase_acc_reg[11]_1\ : in STD_LOGIC;
    \phase_acc_reg[11]_2\ : in STD_LOGIC;
    \phase_acc_reg[15]\ : in STD_LOGIC;
    \phase_acc_reg[15]_0\ : in STD_LOGIC;
    \phase_acc_reg[15]_1\ : in STD_LOGIC;
    \phase_acc_reg[15]_2\ : in STD_LOGIC;
    \phase_acc_reg[19]\ : in STD_LOGIC;
    \phase_acc_reg[19]_0\ : in STD_LOGIC;
    \phase_acc_reg[19]_1\ : in STD_LOGIC;
    \phase_acc_reg[19]_2\ : in STD_LOGIC;
    \phase_acc_reg[23]\ : in STD_LOGIC;
    \phase_acc_reg[23]_0\ : in STD_LOGIC;
    \phase_acc_reg[23]_1\ : in STD_LOGIC;
    \phase_acc_reg[23]_2\ : in STD_LOGIC;
    \phase_acc_reg[26]\ : in STD_LOGIC;
    \phase_acc_reg[26]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    phase_acc_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0_S00_AXI;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0_S00_AXI is
  signal \^q\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal \^clear\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal \phase_acc[0]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[0]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[0]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[0]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc[12]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[12]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[12]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[12]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc[16]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[16]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[16]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[16]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc[20]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[20]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[20]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[20]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc[24]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[24]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[24]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[4]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[4]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[4]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[4]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc[8]_i_2_n_0\ : STD_LOGIC;
  signal \phase_acc[8]_i_3_n_0\ : STD_LOGIC;
  signal \phase_acc[8]_i_4_n_0\ : STD_LOGIC;
  signal \phase_acc[8]_i_5_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \phase_acc_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \phase_acc_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \phase_acc_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \phase_acc_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s00_axi_arready\ : STD_LOGIC;
  signal \^s00_axi_awready\ : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal \^s00_axi_wready\ : STD_LOGIC;
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg1[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg2 : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg3 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg3[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal \slv_reg_wren__2\ : STD_LOGIC;
  signal \tone_i_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \tone_i_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \tone_i_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \tone_i_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \tone_i_reg[15]_i_3_n_2\ : STD_LOGIC;
  signal \tone_i_reg[15]_i_3_n_3\ : STD_LOGIC;
  signal \tone_i_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \tone_i_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \tone_i_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \tone_i_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \tone_i_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \tone_i_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \tone_i_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \tone_i_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \NLW_phase_acc_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_phase_acc_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tone_i_reg[15]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_tone_i_reg[15]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of axi_awready_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \phase_acc_reg[0]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_acc_reg[8]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \tone_i_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \tone_i_reg[15]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \tone_i_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \tone_i_reg[8]_i_2\ : label is 35;
begin
  Q(15 downto 0) <= \^q\(15 downto 0);
  clear <= \^clear\;
  s00_axi_arready <= \^s00_axi_arready\;
  s00_axi_awready <= \^s00_axi_awready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
  s00_axi_wready <= \^s00_axi_wready\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFBF00BF00BF00"
    )
        port map (
      I0 => \^s00_axi_awready\,
      I1 => s00_axi_awvalid,
      I2 => s00_axi_wvalid,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => \^clear\
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_arready\,
      I3 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_arready\,
      I3 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      S => \^clear\
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      S => \^clear\
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s00_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s00_axi_arready\,
      R => \^clear\
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s00_axi_awready\,
      I5 => p_0_in(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s00_axi_awready\,
      I5 => p_0_in(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => \^clear\
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in(1),
      R => \^clear\
    );
axi_awready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => \^s00_axi_awready\,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s00_axi_awready\,
      R => \^clear\
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => \^s00_axi_awready\,
      I2 => \^s00_axi_wready\,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => \^clear\
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(0),
      I1 => slv_reg0(0),
      I2 => slv_reg3(0),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(0),
      O => reg_data_out(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(10),
      I1 => slv_reg0(10),
      I2 => slv_reg3(10),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(10),
      O => reg_data_out(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(11),
      I1 => slv_reg0(11),
      I2 => slv_reg3(11),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(11),
      O => reg_data_out(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(12),
      I1 => slv_reg0(12),
      I2 => slv_reg3(12),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(12),
      O => reg_data_out(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(13),
      I1 => slv_reg0(13),
      I2 => slv_reg3(13),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(13),
      O => reg_data_out(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(14),
      I1 => slv_reg0(14),
      I2 => slv_reg3(14),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(14),
      O => reg_data_out(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(15),
      I1 => slv_reg0(15),
      I2 => slv_reg3(15),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(15),
      O => reg_data_out(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(16),
      I1 => slv_reg0(16),
      I2 => slv_reg3(16),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(16),
      O => reg_data_out(16)
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(17),
      I1 => slv_reg0(17),
      I2 => slv_reg3(17),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(17),
      O => reg_data_out(17)
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(18),
      I1 => slv_reg0(18),
      I2 => slv_reg3(18),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(18),
      O => reg_data_out(18)
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(19),
      I1 => slv_reg0(19),
      I2 => slv_reg3(19),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(19),
      O => reg_data_out(19)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(1),
      I1 => slv_reg0(1),
      I2 => slv_reg3(1),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(1),
      O => reg_data_out(1)
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(20),
      I1 => slv_reg0(20),
      I2 => slv_reg3(20),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(20),
      O => reg_data_out(20)
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(21),
      I1 => slv_reg0(21),
      I2 => slv_reg3(21),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(21),
      O => reg_data_out(21)
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(22),
      I1 => slv_reg0(22),
      I2 => slv_reg3(22),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(22),
      O => reg_data_out(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(23),
      I1 => slv_reg0(23),
      I2 => slv_reg3(23),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(23),
      O => reg_data_out(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(24),
      I1 => slv_reg0(24),
      I2 => slv_reg3(24),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(24),
      O => reg_data_out(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(25),
      I1 => slv_reg0(25),
      I2 => slv_reg3(25),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(25),
      O => reg_data_out(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(26),
      I1 => slv_reg0(26),
      I2 => slv_reg3(26),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(26),
      O => reg_data_out(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(27),
      I1 => slv_reg0(27),
      I2 => slv_reg3(27),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(27),
      O => reg_data_out(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(28),
      I1 => slv_reg0(28),
      I2 => slv_reg3(28),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(28),
      O => reg_data_out(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(29),
      I1 => slv_reg0(29),
      I2 => slv_reg3(29),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(29),
      O => reg_data_out(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(2),
      I1 => slv_reg0(2),
      I2 => slv_reg3(2),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(2),
      O => reg_data_out(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(30),
      I1 => slv_reg0(30),
      I2 => slv_reg3(30),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(30),
      O => reg_data_out(30)
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^s00_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_rvalid\,
      O => slv_reg_rden
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(31),
      I1 => slv_reg0(31),
      I2 => slv_reg3(31),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => slv_reg2(31),
      O => reg_data_out(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(3),
      I1 => slv_reg0(3),
      I2 => slv_reg3(3),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(3),
      O => reg_data_out(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(4),
      I1 => slv_reg0(4),
      I2 => slv_reg3(4),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(4),
      O => reg_data_out(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(5),
      I1 => slv_reg0(5),
      I2 => slv_reg3(5),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(5),
      O => reg_data_out(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(6),
      I1 => slv_reg0(6),
      I2 => slv_reg3(6),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(6),
      O => reg_data_out(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(7),
      I1 => slv_reg0(7),
      I2 => slv_reg3(7),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(7),
      O => reg_data_out(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(8),
      I1 => slv_reg0(8),
      I2 => slv_reg3(8),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(8),
      O => reg_data_out(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => slv_reg1(9),
      I1 => slv_reg0(9),
      I2 => slv_reg3(9),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \^q\(9),
      O => reg_data_out(9)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => \^clear\
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => \^clear\
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => \^clear\
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => \^clear\
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => \^clear\
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => \^clear\
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => \^clear\
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => \^clear\
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => \^clear\
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => \^clear\
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => \^clear\
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => \^clear\
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => \^clear\
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => \^clear\
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => \^clear\
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => \^clear\
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => \^clear\
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => \^clear\
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => \^clear\
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => \^clear\
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => \^clear\
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => \^clear\
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => \^clear\
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => \^clear\
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => \^clear\
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => \^clear\
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => \^clear\
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => \^clear\
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => \^clear\
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => \^clear\
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => \^clear\
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => \^clear\
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s00_axi_arready\,
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => \^clear\
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => \^s00_axi_wready\,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s00_axi_wready\,
      R => \^clear\
    );
\phase_acc[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(3),
      I1 => \phase_acc_reg[3]_2\,
      O => \phase_acc[0]_i_2_n_0\
    );
\phase_acc[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(2),
      I1 => \phase_acc_reg[3]_1\,
      O => \phase_acc[0]_i_3_n_0\
    );
\phase_acc[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(1),
      I1 => \phase_acc_reg[3]_0\,
      O => \phase_acc[0]_i_4_n_0\
    );
\phase_acc[0]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(0),
      I1 => \phase_acc_reg[3]\,
      O => \phase_acc[0]_i_5_n_0\
    );
\phase_acc[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(15),
      I1 => \phase_acc_reg[15]_2\,
      O => \phase_acc[12]_i_2_n_0\
    );
\phase_acc[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(14),
      I1 => \phase_acc_reg[15]_1\,
      O => \phase_acc[12]_i_3_n_0\
    );
\phase_acc[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(13),
      I1 => \phase_acc_reg[15]_0\,
      O => \phase_acc[12]_i_4_n_0\
    );
\phase_acc[12]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(12),
      I1 => \phase_acc_reg[15]\,
      O => \phase_acc[12]_i_5_n_0\
    );
\phase_acc[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(19),
      I1 => \phase_acc_reg[19]_2\,
      O => \phase_acc[16]_i_2_n_0\
    );
\phase_acc[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(18),
      I1 => \phase_acc_reg[19]_1\,
      O => \phase_acc[16]_i_3_n_0\
    );
\phase_acc[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(17),
      I1 => \phase_acc_reg[19]_0\,
      O => \phase_acc[16]_i_4_n_0\
    );
\phase_acc[16]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(16),
      I1 => \phase_acc_reg[19]\,
      O => \phase_acc[16]_i_5_n_0\
    );
\phase_acc[20]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(23),
      I1 => \phase_acc_reg[23]_2\,
      O => \phase_acc[20]_i_2_n_0\
    );
\phase_acc[20]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(22),
      I1 => \phase_acc_reg[23]_1\,
      O => \phase_acc[20]_i_3_n_0\
    );
\phase_acc[20]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(21),
      I1 => \phase_acc_reg[23]_0\,
      O => \phase_acc[20]_i_4_n_0\
    );
\phase_acc[20]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(20),
      I1 => \phase_acc_reg[23]\,
      O => \phase_acc[20]_i_5_n_0\
    );
\phase_acc[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(26),
      I1 => phase_acc_reg(0),
      O => \phase_acc[24]_i_2_n_0\
    );
\phase_acc[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(25),
      I1 => \phase_acc_reg[26]_0\,
      O => \phase_acc[24]_i_3_n_0\
    );
\phase_acc[24]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(24),
      I1 => \phase_acc_reg[26]\,
      O => \phase_acc[24]_i_4_n_0\
    );
\phase_acc[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(7),
      I1 => \phase_acc_reg[7]_2\,
      O => \phase_acc[4]_i_2_n_0\
    );
\phase_acc[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(6),
      I1 => \phase_acc_reg[7]_1\,
      O => \phase_acc[4]_i_3_n_0\
    );
\phase_acc[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(5),
      I1 => \phase_acc_reg[7]_0\,
      O => \phase_acc[4]_i_4_n_0\
    );
\phase_acc[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(4),
      I1 => \phase_acc_reg[7]\,
      O => \phase_acc[4]_i_5_n_0\
    );
\phase_acc[8]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(11),
      I1 => \phase_acc_reg[11]_2\,
      O => \phase_acc[8]_i_2_n_0\
    );
\phase_acc[8]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(10),
      I1 => \phase_acc_reg[11]_1\,
      O => \phase_acc[8]_i_3_n_0\
    );
\phase_acc[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(9),
      I1 => \phase_acc_reg[11]_0\,
      O => \phase_acc[8]_i_4_n_0\
    );
\phase_acc[8]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => slv_reg0(8),
      I1 => \phase_acc_reg[11]\,
      O => \phase_acc[8]_i_5_n_0\
    );
\phase_acc_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \phase_acc_reg[0]_i_1_n_0\,
      CO(2) => \phase_acc_reg[0]_i_1_n_1\,
      CO(1) => \phase_acc_reg[0]_i_1_n_2\,
      CO(0) => \phase_acc_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(3 downto 0),
      O(3 downto 0) => O(3 downto 0),
      S(3) => \phase_acc[0]_i_2_n_0\,
      S(2) => \phase_acc[0]_i_3_n_0\,
      S(1) => \phase_acc[0]_i_4_n_0\,
      S(0) => \phase_acc[0]_i_5_n_0\
    );
\phase_acc_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[8]_i_1_n_0\,
      CO(3) => \phase_acc_reg[12]_i_1_n_0\,
      CO(2) => \phase_acc_reg[12]_i_1_n_1\,
      CO(1) => \phase_acc_reg[12]_i_1_n_2\,
      CO(0) => \phase_acc_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(15 downto 12),
      O(3 downto 0) => \slv_reg0_reg[15]_0\(3 downto 0),
      S(3) => \phase_acc[12]_i_2_n_0\,
      S(2) => \phase_acc[12]_i_3_n_0\,
      S(1) => \phase_acc[12]_i_4_n_0\,
      S(0) => \phase_acc[12]_i_5_n_0\
    );
\phase_acc_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[12]_i_1_n_0\,
      CO(3) => \phase_acc_reg[16]_i_1_n_0\,
      CO(2) => \phase_acc_reg[16]_i_1_n_1\,
      CO(1) => \phase_acc_reg[16]_i_1_n_2\,
      CO(0) => \phase_acc_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(19 downto 16),
      O(3 downto 0) => \slv_reg0_reg[19]_0\(3 downto 0),
      S(3) => \phase_acc[16]_i_2_n_0\,
      S(2) => \phase_acc[16]_i_3_n_0\,
      S(1) => \phase_acc[16]_i_4_n_0\,
      S(0) => \phase_acc[16]_i_5_n_0\
    );
\phase_acc_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[16]_i_1_n_0\,
      CO(3) => \phase_acc_reg[20]_i_1_n_0\,
      CO(2) => \phase_acc_reg[20]_i_1_n_1\,
      CO(1) => \phase_acc_reg[20]_i_1_n_2\,
      CO(0) => \phase_acc_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(23 downto 20),
      O(3 downto 0) => \slv_reg0_reg[23]_0\(3 downto 0),
      S(3) => \phase_acc[20]_i_2_n_0\,
      S(2) => \phase_acc[20]_i_3_n_0\,
      S(1) => \phase_acc[20]_i_4_n_0\,
      S(0) => \phase_acc[20]_i_5_n_0\
    );
\phase_acc_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[20]_i_1_n_0\,
      CO(3 downto 2) => \NLW_phase_acc_reg[24]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \phase_acc_reg[24]_i_1_n_2\,
      CO(0) => \phase_acc_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => slv_reg0(25 downto 24),
      O(3) => \NLW_phase_acc_reg[24]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => \slv_reg0_reg[25]_0\(2 downto 0),
      S(3) => '0',
      S(2) => \phase_acc[24]_i_2_n_0\,
      S(1) => \phase_acc[24]_i_3_n_0\,
      S(0) => \phase_acc[24]_i_4_n_0\
    );
\phase_acc_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[0]_i_1_n_0\,
      CO(3) => \phase_acc_reg[4]_i_1_n_0\,
      CO(2) => \phase_acc_reg[4]_i_1_n_1\,
      CO(1) => \phase_acc_reg[4]_i_1_n_2\,
      CO(0) => \phase_acc_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(7 downto 4),
      O(3 downto 0) => \slv_reg0_reg[7]_0\(3 downto 0),
      S(3) => \phase_acc[4]_i_2_n_0\,
      S(2) => \phase_acc[4]_i_3_n_0\,
      S(1) => \phase_acc[4]_i_4_n_0\,
      S(0) => \phase_acc[4]_i_5_n_0\
    );
\phase_acc_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_acc_reg[4]_i_1_n_0\,
      CO(3) => \phase_acc_reg[8]_i_1_n_0\,
      CO(2) => \phase_acc_reg[8]_i_1_n_1\,
      CO(1) => \phase_acc_reg[8]_i_1_n_2\,
      CO(0) => \phase_acc_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => slv_reg0(11 downto 8),
      O(3 downto 0) => \slv_reg0_reg[11]_0\(3 downto 0),
      S(3) => \phase_acc[8]_i_2_n_0\,
      S(2) => \phase_acc[8]_i_3_n_0\,
      S(1) => \phase_acc[8]_i_4_n_0\,
      S(0) => \phase_acc[8]_i_5_n_0\
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(1),
      O => p_1_in(15)
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(2),
      O => p_1_in(23)
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(3),
      O => p_1_in(31)
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(0),
      O => p_1_in(7)
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(0),
      Q => slv_reg0(0),
      R => \^clear\
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(10),
      Q => slv_reg0(10),
      R => \^clear\
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(11),
      Q => slv_reg0(11),
      R => \^clear\
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(12),
      Q => slv_reg0(12),
      R => \^clear\
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(13),
      Q => slv_reg0(13),
      R => \^clear\
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(14),
      Q => slv_reg0(14),
      R => \^clear\
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(15),
      Q => slv_reg0(15),
      R => \^clear\
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(16),
      Q => slv_reg0(16),
      R => \^clear\
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(17),
      Q => slv_reg0(17),
      R => \^clear\
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(18),
      Q => slv_reg0(18),
      R => \^clear\
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(19),
      Q => slv_reg0(19),
      R => \^clear\
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(1),
      Q => slv_reg0(1),
      R => \^clear\
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(20),
      Q => slv_reg0(20),
      R => \^clear\
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(21),
      Q => slv_reg0(21),
      R => \^clear\
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(22),
      Q => slv_reg0(22),
      R => \^clear\
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(23),
      Q => slv_reg0(23),
      R => \^clear\
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(24),
      Q => slv_reg0(24),
      R => \^clear\
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(25),
      Q => slv_reg0(25),
      R => \^clear\
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(26),
      Q => slv_reg0(26),
      R => \^clear\
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(27),
      Q => slv_reg0(27),
      R => \^clear\
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(28),
      Q => slv_reg0(28),
      R => \^clear\
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(29),
      Q => slv_reg0(29),
      R => \^clear\
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(2),
      Q => slv_reg0(2),
      R => \^clear\
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(30),
      Q => slv_reg0(30),
      R => \^clear\
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(31),
      Q => slv_reg0(31),
      R => \^clear\
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(3),
      Q => slv_reg0(3),
      R => \^clear\
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(4),
      Q => slv_reg0(4),
      R => \^clear\
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(5),
      Q => slv_reg0(5),
      R => \^clear\
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(6),
      Q => slv_reg0(6),
      R => \^clear\
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(7),
      Q => slv_reg0(7),
      R => \^clear\
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(8),
      Q => slv_reg0(8),
      R => \^clear\
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(9),
      Q => slv_reg0(9),
      R => \^clear\
    );
\slv_reg1[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(1),
      I3 => p_0_in(0),
      O => \slv_reg1[15]_i_1_n_0\
    );
\slv_reg1[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(2),
      I3 => p_0_in(0),
      O => \slv_reg1[23]_i_1_n_0\
    );
\slv_reg1[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(3),
      I3 => p_0_in(0),
      O => \slv_reg1[31]_i_1_n_0\
    );
\slv_reg1[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in(0),
      O => \slv_reg1[7]_i_1_n_0\
    );
\slv_reg1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg1(0),
      R => \^clear\
    );
\slv_reg1_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg1(10),
      R => \^clear\
    );
\slv_reg1_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg1(11),
      R => \^clear\
    );
\slv_reg1_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg1(12),
      R => \^clear\
    );
\slv_reg1_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg1(13),
      R => \^clear\
    );
\slv_reg1_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg1(14),
      R => \^clear\
    );
\slv_reg1_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg1(15),
      R => \^clear\
    );
\slv_reg1_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg1(16),
      R => \^clear\
    );
\slv_reg1_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg1(17),
      R => \^clear\
    );
\slv_reg1_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg1(18),
      R => \^clear\
    );
\slv_reg1_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg1(19),
      R => \^clear\
    );
\slv_reg1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg1(1),
      R => \^clear\
    );
\slv_reg1_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg1(20),
      R => \^clear\
    );
\slv_reg1_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg1(21),
      R => \^clear\
    );
\slv_reg1_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg1(22),
      R => \^clear\
    );
\slv_reg1_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg1(23),
      R => \^clear\
    );
\slv_reg1_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg1(24),
      R => \^clear\
    );
\slv_reg1_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg1(25),
      R => \^clear\
    );
\slv_reg1_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg1(26),
      R => \^clear\
    );
\slv_reg1_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg1(27),
      R => \^clear\
    );
\slv_reg1_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg1(28),
      R => \^clear\
    );
\slv_reg1_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg1(29),
      R => \^clear\
    );
\slv_reg1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg1(2),
      R => \^clear\
    );
\slv_reg1_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg1(30),
      R => \^clear\
    );
\slv_reg1_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg1(31),
      R => \^clear\
    );
\slv_reg1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg1(3),
      R => \^clear\
    );
\slv_reg1_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg1(4),
      R => \^clear\
    );
\slv_reg1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg1(5),
      R => \^clear\
    );
\slv_reg1_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg1(6),
      R => \^clear\
    );
\slv_reg1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg1(7),
      R => \^clear\
    );
\slv_reg1_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg1(8),
      R => \^clear\
    );
\slv_reg1_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg1(9),
      R => \^clear\
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(1),
      I3 => p_0_in(0),
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(2),
      I3 => p_0_in(0),
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(3),
      I3 => p_0_in(0),
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in(0),
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \^q\(0),
      R => \^clear\
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \^q\(10),
      R => \^clear\
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \^q\(11),
      R => \^clear\
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \^q\(12),
      R => \^clear\
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \^q\(13),
      R => \^clear\
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => \^q\(14),
      R => \^clear\
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => \^q\(15),
      R => \^clear\
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg2(16),
      R => \^clear\
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg2(17),
      R => \^clear\
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg2(18),
      R => \^clear\
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg2(19),
      R => \^clear\
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \^q\(1),
      R => \^clear\
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg2(20),
      R => \^clear\
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg2(21),
      R => \^clear\
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg2(22),
      R => \^clear\
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg2(23),
      R => \^clear\
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg2(24),
      R => \^clear\
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg2(25),
      R => \^clear\
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg2(26),
      R => \^clear\
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg2(27),
      R => \^clear\
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg2(28),
      R => \^clear\
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg2(29),
      R => \^clear\
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \^q\(2),
      R => \^clear\
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg2(30),
      R => \^clear\
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg2(31),
      R => \^clear\
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \^q\(3),
      R => \^clear\
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \^q\(4),
      R => \^clear\
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \^q\(5),
      R => \^clear\
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \^q\(6),
      R => \^clear\
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \^q\(7),
      R => \^clear\
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \^q\(8),
      R => \^clear\
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \^q\(9),
      R => \^clear\
    );
\slv_reg3[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => s00_axi_wstrb(1),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \slv_reg3[15]_i_1_n_0\
    );
\slv_reg3[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => s00_axi_wstrb(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \slv_reg3[23]_i_1_n_0\
    );
\slv_reg3[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => s00_axi_wstrb(3),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \slv_reg3[31]_i_1_n_0\
    );
\slv_reg3[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => \^s00_axi_awready\,
      I2 => \^s00_axi_wready\,
      I3 => s00_axi_wvalid,
      O => \slv_reg_wren__2\
    );
\slv_reg3[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \slv_reg3[7]_i_1_n_0\
    );
\slv_reg3_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg3(0),
      R => \^clear\
    );
\slv_reg3_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg3(10),
      R => \^clear\
    );
\slv_reg3_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg3(11),
      R => \^clear\
    );
\slv_reg3_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg3(12),
      R => \^clear\
    );
\slv_reg3_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg3(13),
      R => \^clear\
    );
\slv_reg3_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg3(14),
      R => \^clear\
    );
\slv_reg3_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg3(15),
      R => \^clear\
    );
\slv_reg3_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg3(16),
      R => \^clear\
    );
\slv_reg3_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg3(17),
      R => \^clear\
    );
\slv_reg3_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg3(18),
      R => \^clear\
    );
\slv_reg3_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg3(19),
      R => \^clear\
    );
\slv_reg3_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg3(1),
      R => \^clear\
    );
\slv_reg3_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg3(20),
      R => \^clear\
    );
\slv_reg3_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg3(21),
      R => \^clear\
    );
\slv_reg3_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg3(22),
      R => \^clear\
    );
\slv_reg3_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg3(23),
      R => \^clear\
    );
\slv_reg3_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg3(24),
      R => \^clear\
    );
\slv_reg3_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg3(25),
      R => \^clear\
    );
\slv_reg3_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg3(26),
      R => \^clear\
    );
\slv_reg3_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg3(27),
      R => \^clear\
    );
\slv_reg3_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg3(28),
      R => \^clear\
    );
\slv_reg3_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg3(29),
      R => \^clear\
    );
\slv_reg3_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg3(2),
      R => \^clear\
    );
\slv_reg3_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg3(30),
      R => \^clear\
    );
\slv_reg3_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg3(31),
      R => \^clear\
    );
\slv_reg3_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg3(3),
      R => \^clear\
    );
\slv_reg3_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg3(4),
      R => \^clear\
    );
\slv_reg3_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg3(5),
      R => \^clear\
    );
\slv_reg3_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg3(6),
      R => \^clear\
    );
\slv_reg3_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg3(7),
      R => \^clear\
    );
\slv_reg3_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg3(8),
      R => \^clear\
    );
\slv_reg3_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg3(9),
      R => \^clear\
    );
\tone_i[15]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^clear\
    );
\tone_i_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tone_i_reg[8]_i_2_n_0\,
      CO(3) => \tone_i_reg[12]_i_2_n_0\,
      CO(2) => \tone_i_reg[12]_i_2_n_1\,
      CO(1) => \tone_i_reg[12]_i_2_n_2\,
      CO(0) => \tone_i_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tone_i0(11 downto 8),
      S(3 downto 0) => \tone_i_reg[12]\(3 downto 0)
    );
\tone_i_reg[15]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \tone_i_reg[12]_i_2_n_0\,
      CO(3 downto 2) => \NLW_tone_i_reg[15]_i_3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \tone_i_reg[15]_i_3_n_2\,
      CO(0) => \tone_i_reg[15]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_tone_i_reg[15]_i_3_O_UNCONNECTED\(3),
      O(2 downto 0) => tone_i0(14 downto 12),
      S(3) => '0',
      S(2 downto 0) => \tone_i_reg[15]\(2 downto 0)
    );
\tone_i_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tone_i_reg[4]_i_2_n_0\,
      CO(2) => \tone_i_reg[4]_i_2_n_1\,
      CO(1) => \tone_i_reg[4]_i_2_n_2\,
      CO(0) => \tone_i_reg[4]_i_2_n_3\,
      CYINIT => \tone_i_reg[4]\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tone_i0(3 downto 0),
      S(3 downto 0) => S(3 downto 0)
    );
\tone_i_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tone_i_reg[4]_i_2_n_0\,
      CO(3) => \tone_i_reg[8]_i_2_n_0\,
      CO(2) => \tone_i_reg[8]_i_2_n_1\,
      CO(1) => \tone_i_reg[8]_i_2_n_2\,
      CO(0) => \tone_i_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tone_i0(7 downto 4),
      S(3 downto 0) => \tone_i_reg[8]\(3 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_radio_chain is
  port (
    \phase_acc_reg[0]_0\ : out STD_LOGIC;
    \phase_acc_reg[1]_0\ : out STD_LOGIC;
    \phase_acc_reg[2]_0\ : out STD_LOGIC;
    \phase_acc_reg[3]_0\ : out STD_LOGIC;
    \phase_acc_reg[4]_0\ : out STD_LOGIC;
    \phase_acc_reg[5]_0\ : out STD_LOGIC;
    \phase_acc_reg[6]_0\ : out STD_LOGIC;
    \phase_acc_reg[7]_0\ : out STD_LOGIC;
    \phase_acc_reg[8]_0\ : out STD_LOGIC;
    \phase_acc_reg[9]_0\ : out STD_LOGIC;
    \phase_acc_reg[10]_0\ : out STD_LOGIC;
    \phase_acc_reg[11]_0\ : out STD_LOGIC;
    \phase_acc_reg[12]_0\ : out STD_LOGIC;
    \phase_acc_reg[13]_0\ : out STD_LOGIC;
    \phase_acc_reg[14]_0\ : out STD_LOGIC;
    \phase_acc_reg[15]_0\ : out STD_LOGIC;
    \phase_acc_reg[16]_0\ : out STD_LOGIC;
    \phase_acc_reg[17]_0\ : out STD_LOGIC;
    \phase_acc_reg[18]_0\ : out STD_LOGIC;
    \phase_acc_reg[19]_0\ : out STD_LOGIC;
    \phase_acc_reg[20]_0\ : out STD_LOGIC;
    \phase_acc_reg[21]_0\ : out STD_LOGIC;
    \phase_acc_reg[22]_0\ : out STD_LOGIC;
    \phase_acc_reg[23]_0\ : out STD_LOGIC;
    \phase_acc_reg[24]_0\ : out STD_LOGIC;
    \phase_acc_reg[25]_0\ : out STD_LOGIC;
    phase_acc_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \slv_reg2_reg[0]\ : out STD_LOGIC;
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg2_reg[8]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg2_reg[12]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \slv_reg2_reg[15]\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    clear : in STD_LOGIC;
    O : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \phase_acc_reg[7]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \phase_acc_reg[11]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \phase_acc_reg[15]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \phase_acc_reg[19]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \phase_acc_reg[23]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \phase_acc_reg[26]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    tone_i0 : in STD_LOGIC_VECTOR ( 14 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_radio_chain;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_radio_chain is
  signal \^phase_acc_reg\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal tone_q : STD_LOGIC_VECTOR ( 15 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \tone_i[10]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tone_i[11]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tone_i[12]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tone_i[13]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tone_i[14]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tone_i[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tone_i[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tone_i[3]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tone_i[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tone_i[5]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tone_i[6]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tone_i[7]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tone_i[8]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tone_i[9]_i_1\ : label is "soft_lutpair6";
begin
  phase_acc_reg(0) <= \^phase_acc_reg\(0);
\phase_acc_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => O(0),
      Q => \phase_acc_reg[0]_0\,
      R => clear
    );
\phase_acc_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[11]_1\(2),
      Q => \phase_acc_reg[10]_0\,
      R => clear
    );
\phase_acc_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[11]_1\(3),
      Q => \phase_acc_reg[11]_0\,
      R => clear
    );
\phase_acc_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[15]_1\(0),
      Q => \phase_acc_reg[12]_0\,
      R => clear
    );
\phase_acc_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[15]_1\(1),
      Q => \phase_acc_reg[13]_0\,
      R => clear
    );
\phase_acc_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[15]_1\(2),
      Q => \phase_acc_reg[14]_0\,
      R => clear
    );
\phase_acc_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[15]_1\(3),
      Q => \phase_acc_reg[15]_0\,
      R => clear
    );
\phase_acc_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[19]_1\(0),
      Q => \phase_acc_reg[16]_0\,
      R => clear
    );
\phase_acc_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[19]_1\(1),
      Q => \phase_acc_reg[17]_0\,
      R => clear
    );
\phase_acc_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[19]_1\(2),
      Q => \phase_acc_reg[18]_0\,
      R => clear
    );
\phase_acc_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[19]_1\(3),
      Q => \phase_acc_reg[19]_0\,
      R => clear
    );
\phase_acc_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => O(1),
      Q => \phase_acc_reg[1]_0\,
      R => clear
    );
\phase_acc_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[23]_1\(0),
      Q => \phase_acc_reg[20]_0\,
      R => clear
    );
\phase_acc_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[23]_1\(1),
      Q => \phase_acc_reg[21]_0\,
      R => clear
    );
\phase_acc_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[23]_1\(2),
      Q => \phase_acc_reg[22]_0\,
      R => clear
    );
\phase_acc_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[23]_1\(3),
      Q => \phase_acc_reg[23]_0\,
      R => clear
    );
\phase_acc_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[26]_0\(0),
      Q => \phase_acc_reg[24]_0\,
      R => clear
    );
\phase_acc_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[26]_0\(1),
      Q => \phase_acc_reg[25]_0\,
      R => clear
    );
\phase_acc_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[26]_0\(2),
      Q => \^phase_acc_reg\(0),
      R => clear
    );
\phase_acc_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => O(2),
      Q => \phase_acc_reg[2]_0\,
      R => clear
    );
\phase_acc_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => O(3),
      Q => \phase_acc_reg[3]_0\,
      R => clear
    );
\phase_acc_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[7]_1\(0),
      Q => \phase_acc_reg[4]_0\,
      R => clear
    );
\phase_acc_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[7]_1\(1),
      Q => \phase_acc_reg[5]_0\,
      R => clear
    );
\phase_acc_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[7]_1\(2),
      Q => \phase_acc_reg[6]_0\,
      R => clear
    );
\phase_acc_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[7]_1\(3),
      Q => \phase_acc_reg[7]_0\,
      R => clear
    );
\phase_acc_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[11]_1\(0),
      Q => \phase_acc_reg[8]_0\,
      R => clear
    );
\phase_acc_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \phase_acc_reg[11]_1\(1),
      Q => \phase_acc_reg[9]_0\,
      R => clear
    );
\tone_i[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(10),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(9),
      O => tone_q(10)
    );
\tone_i[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(11),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(10),
      O => tone_q(11)
    );
\tone_i[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(12),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(11),
      O => tone_q(12)
    );
\tone_i[12]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(12),
      O => \slv_reg2_reg[12]\(3)
    );
\tone_i[12]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(11),
      O => \slv_reg2_reg[12]\(2)
    );
\tone_i[12]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(10),
      O => \slv_reg2_reg[12]\(1)
    );
\tone_i[12]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(9),
      O => \slv_reg2_reg[12]\(0)
    );
\tone_i[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(13),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(12),
      O => tone_q(13)
    );
\tone_i[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(14),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(13),
      O => tone_q(14)
    );
\tone_i[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(15),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(14),
      O => tone_q(15)
    );
\tone_i[15]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(15),
      O => \slv_reg2_reg[15]\(2)
    );
\tone_i[15]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(14),
      O => \slv_reg2_reg[15]\(1)
    );
\tone_i[15]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(13),
      O => \slv_reg2_reg[15]\(0)
    );
\tone_i[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(1),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(0),
      O => tone_q(1)
    );
\tone_i[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(2),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(1),
      O => tone_q(2)
    );
\tone_i[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(3),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(2),
      O => tone_q(3)
    );
\tone_i[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(4),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(3),
      O => tone_q(4)
    );
\tone_i[4]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(0),
      O => \slv_reg2_reg[0]\
    );
\tone_i[4]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(4),
      O => S(3)
    );
\tone_i[4]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(3),
      O => S(2)
    );
\tone_i[4]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(2),
      O => S(1)
    );
\tone_i[4]_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(1),
      O => S(0)
    );
\tone_i[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(5),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(4),
      O => tone_q(5)
    );
\tone_i[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(6),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(5),
      O => tone_q(6)
    );
\tone_i[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(7),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(6),
      O => tone_q(7)
    );
\tone_i[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(8),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(7),
      O => tone_q(8)
    );
\tone_i[8]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(8),
      O => \slv_reg2_reg[8]\(3)
    );
\tone_i[8]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(7),
      O => \slv_reg2_reg[8]\(2)
    );
\tone_i[8]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(6),
      O => \slv_reg2_reg[8]\(1)
    );
\tone_i[8]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(5),
      O => \slv_reg2_reg[8]\(0)
    );
\tone_i[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(9),
      I1 => \^phase_acc_reg\(0),
      I2 => tone_i0(8),
      O => tone_q(9)
    );
\tone_i_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => Q(0),
      Q => m_axis_tdata(0),
      R => clear
    );
\tone_i_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(10),
      Q => m_axis_tdata(10),
      R => clear
    );
\tone_i_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(11),
      Q => m_axis_tdata(11),
      R => clear
    );
\tone_i_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(12),
      Q => m_axis_tdata(12),
      R => clear
    );
\tone_i_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(13),
      Q => m_axis_tdata(13),
      R => clear
    );
\tone_i_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(14),
      Q => m_axis_tdata(14),
      R => clear
    );
\tone_i_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(15),
      Q => m_axis_tdata(15),
      R => clear
    );
\tone_i_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(1),
      Q => m_axis_tdata(1),
      R => clear
    );
\tone_i_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(2),
      Q => m_axis_tdata(2),
      R => clear
    );
\tone_i_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(3),
      Q => m_axis_tdata(3),
      R => clear
    );
\tone_i_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(4),
      Q => m_axis_tdata(4),
      R => clear
    );
\tone_i_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(5),
      Q => m_axis_tdata(5),
      R => clear
    );
\tone_i_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(6),
      Q => m_axis_tdata(6),
      R => clear
    );
\tone_i_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(7),
      Q => m_axis_tdata(7),
      R => clear
    );
\tone_i_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(8),
      Q => m_axis_tdata(8),
      R => clear
    );
\tone_i_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tone_q(9),
      Q => m_axis_tdata(9),
      R => clear
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0 is
  port (
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0 is
  signal clear : STD_LOGIC;
  signal phase_acc_reg : STD_LOGIC_VECTOR ( 26 to 26 );
  signal slv_reg2 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tone_i0 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal u_axi_regs_n_10 : STD_LOGIC;
  signal u_axi_regs_n_11 : STD_LOGIC;
  signal u_axi_regs_n_12 : STD_LOGIC;
  signal u_axi_regs_n_13 : STD_LOGIC;
  signal u_axi_regs_n_14 : STD_LOGIC;
  signal u_axi_regs_n_15 : STD_LOGIC;
  signal u_axi_regs_n_16 : STD_LOGIC;
  signal u_axi_regs_n_17 : STD_LOGIC;
  signal u_axi_regs_n_18 : STD_LOGIC;
  signal u_axi_regs_n_19 : STD_LOGIC;
  signal u_axi_regs_n_20 : STD_LOGIC;
  signal u_axi_regs_n_21 : STD_LOGIC;
  signal u_axi_regs_n_22 : STD_LOGIC;
  signal u_axi_regs_n_23 : STD_LOGIC;
  signal u_axi_regs_n_24 : STD_LOGIC;
  signal u_axi_regs_n_25 : STD_LOGIC;
  signal u_axi_regs_n_26 : STD_LOGIC;
  signal u_axi_regs_n_27 : STD_LOGIC;
  signal u_axi_regs_n_28 : STD_LOGIC;
  signal u_axi_regs_n_29 : STD_LOGIC;
  signal u_axi_regs_n_30 : STD_LOGIC;
  signal u_axi_regs_n_31 : STD_LOGIC;
  signal u_axi_regs_n_32 : STD_LOGIC;
  signal u_axi_regs_n_6 : STD_LOGIC;
  signal u_axi_regs_n_7 : STD_LOGIC;
  signal u_axi_regs_n_8 : STD_LOGIC;
  signal u_axi_regs_n_9 : STD_LOGIC;
  signal u_radio_chain_n_0 : STD_LOGIC;
  signal u_radio_chain_n_1 : STD_LOGIC;
  signal u_radio_chain_n_10 : STD_LOGIC;
  signal u_radio_chain_n_11 : STD_LOGIC;
  signal u_radio_chain_n_12 : STD_LOGIC;
  signal u_radio_chain_n_13 : STD_LOGIC;
  signal u_radio_chain_n_14 : STD_LOGIC;
  signal u_radio_chain_n_15 : STD_LOGIC;
  signal u_radio_chain_n_16 : STD_LOGIC;
  signal u_radio_chain_n_17 : STD_LOGIC;
  signal u_radio_chain_n_18 : STD_LOGIC;
  signal u_radio_chain_n_19 : STD_LOGIC;
  signal u_radio_chain_n_2 : STD_LOGIC;
  signal u_radio_chain_n_20 : STD_LOGIC;
  signal u_radio_chain_n_21 : STD_LOGIC;
  signal u_radio_chain_n_22 : STD_LOGIC;
  signal u_radio_chain_n_23 : STD_LOGIC;
  signal u_radio_chain_n_24 : STD_LOGIC;
  signal u_radio_chain_n_25 : STD_LOGIC;
  signal u_radio_chain_n_3 : STD_LOGIC;
  signal u_radio_chain_n_4 : STD_LOGIC;
  signal u_radio_chain_n_43 : STD_LOGIC;
  signal u_radio_chain_n_44 : STD_LOGIC;
  signal u_radio_chain_n_45 : STD_LOGIC;
  signal u_radio_chain_n_46 : STD_LOGIC;
  signal u_radio_chain_n_47 : STD_LOGIC;
  signal u_radio_chain_n_48 : STD_LOGIC;
  signal u_radio_chain_n_49 : STD_LOGIC;
  signal u_radio_chain_n_5 : STD_LOGIC;
  signal u_radio_chain_n_50 : STD_LOGIC;
  signal u_radio_chain_n_51 : STD_LOGIC;
  signal u_radio_chain_n_52 : STD_LOGIC;
  signal u_radio_chain_n_53 : STD_LOGIC;
  signal u_radio_chain_n_54 : STD_LOGIC;
  signal u_radio_chain_n_55 : STD_LOGIC;
  signal u_radio_chain_n_56 : STD_LOGIC;
  signal u_radio_chain_n_57 : STD_LOGIC;
  signal u_radio_chain_n_58 : STD_LOGIC;
  signal u_radio_chain_n_6 : STD_LOGIC;
  signal u_radio_chain_n_7 : STD_LOGIC;
  signal u_radio_chain_n_8 : STD_LOGIC;
  signal u_radio_chain_n_9 : STD_LOGIC;
begin
u_axi_regs: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0_S00_AXI
     port map (
      O(3) => u_axi_regs_n_6,
      O(2) => u_axi_regs_n_7,
      O(1) => u_axi_regs_n_8,
      O(0) => u_axi_regs_n_9,
      Q(15 downto 0) => slv_reg2(15 downto 0),
      S(3) => u_radio_chain_n_44,
      S(2) => u_radio_chain_n_45,
      S(1) => u_radio_chain_n_46,
      S(0) => u_radio_chain_n_47,
      clear => clear,
      phase_acc_reg(0) => phase_acc_reg(26),
      \phase_acc_reg[11]\ => u_radio_chain_n_8,
      \phase_acc_reg[11]_0\ => u_radio_chain_n_9,
      \phase_acc_reg[11]_1\ => u_radio_chain_n_10,
      \phase_acc_reg[11]_2\ => u_radio_chain_n_11,
      \phase_acc_reg[15]\ => u_radio_chain_n_12,
      \phase_acc_reg[15]_0\ => u_radio_chain_n_13,
      \phase_acc_reg[15]_1\ => u_radio_chain_n_14,
      \phase_acc_reg[15]_2\ => u_radio_chain_n_15,
      \phase_acc_reg[19]\ => u_radio_chain_n_16,
      \phase_acc_reg[19]_0\ => u_radio_chain_n_17,
      \phase_acc_reg[19]_1\ => u_radio_chain_n_18,
      \phase_acc_reg[19]_2\ => u_radio_chain_n_19,
      \phase_acc_reg[23]\ => u_radio_chain_n_20,
      \phase_acc_reg[23]_0\ => u_radio_chain_n_21,
      \phase_acc_reg[23]_1\ => u_radio_chain_n_22,
      \phase_acc_reg[23]_2\ => u_radio_chain_n_23,
      \phase_acc_reg[26]\ => u_radio_chain_n_24,
      \phase_acc_reg[26]_0\ => u_radio_chain_n_25,
      \phase_acc_reg[3]\ => u_radio_chain_n_0,
      \phase_acc_reg[3]_0\ => u_radio_chain_n_1,
      \phase_acc_reg[3]_1\ => u_radio_chain_n_2,
      \phase_acc_reg[3]_2\ => u_radio_chain_n_3,
      \phase_acc_reg[7]\ => u_radio_chain_n_4,
      \phase_acc_reg[7]_0\ => u_radio_chain_n_5,
      \phase_acc_reg[7]_1\ => u_radio_chain_n_6,
      \phase_acc_reg[7]_2\ => u_radio_chain_n_7,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(1 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(1 downto 0),
      s00_axi_awready => s00_axi_awready,
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      \slv_reg0_reg[11]_0\(3) => u_axi_regs_n_14,
      \slv_reg0_reg[11]_0\(2) => u_axi_regs_n_15,
      \slv_reg0_reg[11]_0\(1) => u_axi_regs_n_16,
      \slv_reg0_reg[11]_0\(0) => u_axi_regs_n_17,
      \slv_reg0_reg[15]_0\(3) => u_axi_regs_n_18,
      \slv_reg0_reg[15]_0\(2) => u_axi_regs_n_19,
      \slv_reg0_reg[15]_0\(1) => u_axi_regs_n_20,
      \slv_reg0_reg[15]_0\(0) => u_axi_regs_n_21,
      \slv_reg0_reg[19]_0\(3) => u_axi_regs_n_22,
      \slv_reg0_reg[19]_0\(2) => u_axi_regs_n_23,
      \slv_reg0_reg[19]_0\(1) => u_axi_regs_n_24,
      \slv_reg0_reg[19]_0\(0) => u_axi_regs_n_25,
      \slv_reg0_reg[23]_0\(3) => u_axi_regs_n_26,
      \slv_reg0_reg[23]_0\(2) => u_axi_regs_n_27,
      \slv_reg0_reg[23]_0\(1) => u_axi_regs_n_28,
      \slv_reg0_reg[23]_0\(0) => u_axi_regs_n_29,
      \slv_reg0_reg[25]_0\(2) => u_axi_regs_n_30,
      \slv_reg0_reg[25]_0\(1) => u_axi_regs_n_31,
      \slv_reg0_reg[25]_0\(0) => u_axi_regs_n_32,
      \slv_reg0_reg[7]_0\(3) => u_axi_regs_n_10,
      \slv_reg0_reg[7]_0\(2) => u_axi_regs_n_11,
      \slv_reg0_reg[7]_0\(1) => u_axi_regs_n_12,
      \slv_reg0_reg[7]_0\(0) => u_axi_regs_n_13,
      tone_i0(14 downto 0) => tone_i0(15 downto 1),
      \tone_i_reg[12]\(3) => u_radio_chain_n_52,
      \tone_i_reg[12]\(2) => u_radio_chain_n_53,
      \tone_i_reg[12]\(1) => u_radio_chain_n_54,
      \tone_i_reg[12]\(0) => u_radio_chain_n_55,
      \tone_i_reg[15]\(2) => u_radio_chain_n_56,
      \tone_i_reg[15]\(1) => u_radio_chain_n_57,
      \tone_i_reg[15]\(0) => u_radio_chain_n_58,
      \tone_i_reg[4]\ => u_radio_chain_n_43,
      \tone_i_reg[8]\(3) => u_radio_chain_n_48,
      \tone_i_reg[8]\(2) => u_radio_chain_n_49,
      \tone_i_reg[8]\(1) => u_radio_chain_n_50,
      \tone_i_reg[8]\(0) => u_radio_chain_n_51
    );
u_radio_chain: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_radio_chain
     port map (
      O(3) => u_axi_regs_n_6,
      O(2) => u_axi_regs_n_7,
      O(1) => u_axi_regs_n_8,
      O(0) => u_axi_regs_n_9,
      Q(15 downto 0) => slv_reg2(15 downto 0),
      S(3) => u_radio_chain_n_44,
      S(2) => u_radio_chain_n_45,
      S(1) => u_radio_chain_n_46,
      S(0) => u_radio_chain_n_47,
      clear => clear,
      m_axis_tdata(15 downto 0) => m_axis_tdata(15 downto 0),
      phase_acc_reg(0) => phase_acc_reg(26),
      \phase_acc_reg[0]_0\ => u_radio_chain_n_0,
      \phase_acc_reg[10]_0\ => u_radio_chain_n_10,
      \phase_acc_reg[11]_0\ => u_radio_chain_n_11,
      \phase_acc_reg[11]_1\(3) => u_axi_regs_n_14,
      \phase_acc_reg[11]_1\(2) => u_axi_regs_n_15,
      \phase_acc_reg[11]_1\(1) => u_axi_regs_n_16,
      \phase_acc_reg[11]_1\(0) => u_axi_regs_n_17,
      \phase_acc_reg[12]_0\ => u_radio_chain_n_12,
      \phase_acc_reg[13]_0\ => u_radio_chain_n_13,
      \phase_acc_reg[14]_0\ => u_radio_chain_n_14,
      \phase_acc_reg[15]_0\ => u_radio_chain_n_15,
      \phase_acc_reg[15]_1\(3) => u_axi_regs_n_18,
      \phase_acc_reg[15]_1\(2) => u_axi_regs_n_19,
      \phase_acc_reg[15]_1\(1) => u_axi_regs_n_20,
      \phase_acc_reg[15]_1\(0) => u_axi_regs_n_21,
      \phase_acc_reg[16]_0\ => u_radio_chain_n_16,
      \phase_acc_reg[17]_0\ => u_radio_chain_n_17,
      \phase_acc_reg[18]_0\ => u_radio_chain_n_18,
      \phase_acc_reg[19]_0\ => u_radio_chain_n_19,
      \phase_acc_reg[19]_1\(3) => u_axi_regs_n_22,
      \phase_acc_reg[19]_1\(2) => u_axi_regs_n_23,
      \phase_acc_reg[19]_1\(1) => u_axi_regs_n_24,
      \phase_acc_reg[19]_1\(0) => u_axi_regs_n_25,
      \phase_acc_reg[1]_0\ => u_radio_chain_n_1,
      \phase_acc_reg[20]_0\ => u_radio_chain_n_20,
      \phase_acc_reg[21]_0\ => u_radio_chain_n_21,
      \phase_acc_reg[22]_0\ => u_radio_chain_n_22,
      \phase_acc_reg[23]_0\ => u_radio_chain_n_23,
      \phase_acc_reg[23]_1\(3) => u_axi_regs_n_26,
      \phase_acc_reg[23]_1\(2) => u_axi_regs_n_27,
      \phase_acc_reg[23]_1\(1) => u_axi_regs_n_28,
      \phase_acc_reg[23]_1\(0) => u_axi_regs_n_29,
      \phase_acc_reg[24]_0\ => u_radio_chain_n_24,
      \phase_acc_reg[25]_0\ => u_radio_chain_n_25,
      \phase_acc_reg[26]_0\(2) => u_axi_regs_n_30,
      \phase_acc_reg[26]_0\(1) => u_axi_regs_n_31,
      \phase_acc_reg[26]_0\(0) => u_axi_regs_n_32,
      \phase_acc_reg[2]_0\ => u_radio_chain_n_2,
      \phase_acc_reg[3]_0\ => u_radio_chain_n_3,
      \phase_acc_reg[4]_0\ => u_radio_chain_n_4,
      \phase_acc_reg[5]_0\ => u_radio_chain_n_5,
      \phase_acc_reg[6]_0\ => u_radio_chain_n_6,
      \phase_acc_reg[7]_0\ => u_radio_chain_n_7,
      \phase_acc_reg[7]_1\(3) => u_axi_regs_n_10,
      \phase_acc_reg[7]_1\(2) => u_axi_regs_n_11,
      \phase_acc_reg[7]_1\(1) => u_axi_regs_n_12,
      \phase_acc_reg[7]_1\(0) => u_axi_regs_n_13,
      \phase_acc_reg[8]_0\ => u_radio_chain_n_8,
      \phase_acc_reg[9]_0\ => u_radio_chain_n_9,
      s00_axi_aclk => s00_axi_aclk,
      \slv_reg2_reg[0]\ => u_radio_chain_n_43,
      \slv_reg2_reg[12]\(3) => u_radio_chain_n_52,
      \slv_reg2_reg[12]\(2) => u_radio_chain_n_53,
      \slv_reg2_reg[12]\(1) => u_radio_chain_n_54,
      \slv_reg2_reg[12]\(0) => u_radio_chain_n_55,
      \slv_reg2_reg[15]\(2) => u_radio_chain_n_56,
      \slv_reg2_reg[15]\(1) => u_radio_chain_n_57,
      \slv_reg2_reg[15]\(0) => u_radio_chain_n_58,
      \slv_reg2_reg[8]\(3) => u_radio_chain_n_48,
      \slv_reg2_reg[8]\(2) => u_radio_chain_n_49,
      \slv_reg2_reg[8]\(1) => u_radio_chain_n_50,
      \slv_reg2_reg[8]\(0) => u_radio_chain_n_51,
      tone_i0(14 downto 0) => tone_i0(15 downto 1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_full_radio_0_0,full_radio_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "full_radio_v1_0,Vivado 2025.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute x_interface_mode : string;
  attribute x_interface_mode of m_axis_tvalid : signal is "master m_axis";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of m_axis_tvalid : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, PHASE 0.0, CLK_DOMAIN design_1_clk125, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s00_axi_aclk CLK";
  attribute x_interface_mode of s00_axi_aclk : signal is "slave s00_axi_aclk";
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME s00_axi_aclk, ASSOCIATED_BUSIF S00_AXI:m_axis, FREQ_TOLERANCE_HZ -1, PHASE 0.0, CLK_DOMAIN design_1_clk125, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute x_interface_mode of s00_axi_aresetn : signal is "slave S00_AXI_RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_mode of s00_axi_awaddr : signal is "slave S00_AXI";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk125, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  m_axis_tdata(31 downto 16) <= \^m_axis_tdata\(15 downto 0);
  m_axis_tdata(15 downto 0) <= \^m_axis_tdata\(15 downto 0);
  m_axis_tvalid <= \<const1>\;
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_full_radio_v1_0
     port map (
      m_axis_tdata(15 downto 0) => \^m_axis_tdata\(15 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(3 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(3 downto 2),
      s00_axi_awready => s00_axi_awready,
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
