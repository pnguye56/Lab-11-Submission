transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/xbip_utils_v3_0_14
vlib activehdl/axi_utils_v2_0_10
vlib activehdl/mult_gen_v12_0_23
vlib activehdl/xbip_dsp48_wrapper_v3_0_7
vlib activehdl/xbip_pipe_v3_0_10
vlib activehdl/floating_point_v7_1_20
vlib activehdl/dds_compiler_v6_0_27
vlib activehdl/xil_defaultlib
vlib activehdl/fir_compiler_v7_2_24
vlib activehdl/axi_infrastructure_v1_1_0
vlib activehdl/axi_vip_v1_1_21
vlib activehdl/processing_system7_vip_v1_0_23
vlib activehdl/proc_sys_reset_v5_0_17
vlib activehdl/gigantic_mux
vlib activehdl/xlconcat_v2_1_7
vlib activehdl/xpm_cdc_gen_v1_0_5
vlib activehdl/xlconstant_v1_1_10
vlib activehdl/fifo_generator_v13_2_13
vlib activehdl/axi_clock_converter_v2_1_34
vlib activehdl/generic_baseblocks_v2_1_2
vlib activehdl/axi_data_fifo_v2_1_35
vlib activehdl/axi_register_slice_v2_1_35
vlib activehdl/axi_protocol_converter_v2_1_36

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap xbip_utils_v3_0_14 activehdl/xbip_utils_v3_0_14
vmap axi_utils_v2_0_10 activehdl/axi_utils_v2_0_10
vmap mult_gen_v12_0_23 activehdl/mult_gen_v12_0_23
vmap xbip_dsp48_wrapper_v3_0_7 activehdl/xbip_dsp48_wrapper_v3_0_7
vmap xbip_pipe_v3_0_10 activehdl/xbip_pipe_v3_0_10
vmap floating_point_v7_1_20 activehdl/floating_point_v7_1_20
vmap dds_compiler_v6_0_27 activehdl/dds_compiler_v6_0_27
vmap xil_defaultlib activehdl/xil_defaultlib
vmap fir_compiler_v7_2_24 activehdl/fir_compiler_v7_2_24
vmap axi_infrastructure_v1_1_0 activehdl/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_21 activehdl/axi_vip_v1_1_21
vmap processing_system7_vip_v1_0_23 activehdl/processing_system7_vip_v1_0_23
vmap proc_sys_reset_v5_0_17 activehdl/proc_sys_reset_v5_0_17
vmap gigantic_mux activehdl/gigantic_mux
vmap xlconcat_v2_1_7 activehdl/xlconcat_v2_1_7
vmap xpm_cdc_gen_v1_0_5 activehdl/xpm_cdc_gen_v1_0_5
vmap xlconstant_v1_1_10 activehdl/xlconstant_v1_1_10
vmap fifo_generator_v13_2_13 activehdl/fifo_generator_v13_2_13
vmap axi_clock_converter_v2_1_34 activehdl/axi_clock_converter_v2_1_34
vmap generic_baseblocks_v2_1_2 activehdl/generic_baseblocks_v2_1_2
vmap axi_data_fifo_v2_1_35 activehdl/axi_data_fifo_v2_1_35
vmap axi_register_slice_v2_1_35 activehdl/axi_register_slice_v2_1_35
vmap axi_protocol_converter_v2_1_36 activehdl/axi_protocol_converter_v2_1_36

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xbip_utils_v3_0_14 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work axi_utils_v2_0_10 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/axi_utils_v2_0_vh_rfs.vhd" \

vcom -work mult_gen_v12_0_23 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/mult_gen_v12_0_vh_rfs.vhd" \

vcom -work xbip_dsp48_wrapper_v3_0_7 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/xbip_dsp48_wrapper_v3_0_vh_rfs.vhd" \

vcom -work xbip_pipe_v3_0_10 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/xbip_pipe_v3_0_vh_rfs.vhd" \

vcom -work floating_point_v7_1_20 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/floating_point_v7_1_vh_rfs.vhd" \

vcom -work dds_compiler_v6_0_27 -2008  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/float_pkg.vhd" \

vcom -work dds_compiler_v6_0_27 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_viv_comp.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_comp.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/pkg_dds_compiler_v6_0.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/pkg_beta.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/pkg_alpha.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_hdl_comps.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dither_wrap.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/pipe_add.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/lut_ram.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/lut5_ram.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/flt_ufma_consts.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/flt_ufma.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/sin_cos.vhd" \

vcom -work dds_compiler_v6_0_27 -2008  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/sin_cos_fp.vhd" \

vcom -work dds_compiler_v6_0_27 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/sin_cos_fp_reconstruct.vhd" \

vcom -work dds_compiler_v6_0_27 -2008  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/sin_cos_fp_partition.vhd" \

vcom -work dds_compiler_v6_0_27 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/sin_cos_quad_rast.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dsp48_wrap.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/accum.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/raster_accum.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/multadd.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_eff_lut.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_eff.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_rdy.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_core.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0_viv.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/hdl/dds_compiler_v6_0.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_full_radio_0_0/src/dds_compiler_0/sim/dds_compiler_0.vhd" \

vcom -work fir_compiler_v7_2_24 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ip/design_1_full_radio_0_0/23b9/hdl/fir_compiler_v7_2_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_full_radio_0_0/23b9/sim/fir64_Q.vhd" \
"../../../bd/design_1/ip/design_1_full_radio_0_0/29b9/sim/fir64_I.vhd" \
"../../../bd/design_1/ip/design_1_full_radio_0_0/5af9/sim/fir40_Q.vhd" \
"../../../bd/design_1/ip/design_1_full_radio_0_0/50f9/sim/fir40_I.vhd" \
"../../../bd/design_1/ipshared/2712/hdl/full_radio_v1_0_S00_AXI.vhd" \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/2712/hdl/radio_chain.vhd" \
"../../../bd/design_1/ipshared/2712/hdl/full_radio_v1_0.vhd" \
"../../../bd/design_1/ip/design_1_full_radio_0_0/sim/design_1_full_radio_0_0.vhd" \
"../../../bd/design_1/ipshared/e8d1/src/clkdivider.vhd" \
"../../../bd/design_1/ipshared/e8d1/src/low_level_dac_if.vhd" \
"../../../bd/design_1/ip/design_1_lowlevel_dac_intfc_0_0/sim/design_1_lowlevel_dac_intfc_0_0.vhd" \

vlog -work axi_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_21  -sv2k12 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/f16f/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_23  -sv2k12 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.v" \

vcom -work proc_sys_reset_v5_0_17 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_rst_ps7_0_125M_0/sim/design_1_rst_ps7_0_125M_0.vhd" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/sim/bd_f60c_ila_lib_0.vhd" \

vlog -work gigantic_mux  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/b2b0/hdl/gigantic_mux_v1_0_cntr.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/bd_f60c_g_inst_0_gigantic_mux.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/sim/bd_f60c_g_inst_0.v" \

vlog -work xlconcat_v2_1_7  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/9c1a/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_2/sim/bd_f60c_slot_1_aw_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_3/sim/bd_f60c_slot_1_w_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_4/sim/bd_f60c_slot_1_b_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_5/sim/bd_f60c_slot_1_ar_0.v" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_6/sim/bd_f60c_slot_1_r_0.v" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_system_ila_0_0/bd_0/sim/bd_f60c.vhd" \
"../../../bd/design_1/ip/design_1_system_ila_0_0/sim/design_1_system_ila_0_0.vhd" \

vlog -work xpm_cdc_gen_v1_0_5  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5f71/hdl/xpm_cdc_gen_v1_0_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_xpm_cdc_gen_0_0/sim/design_1_xpm_cdc_gen_0_0.v" \

vlog -work xlconstant_v1_1_10  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/a165/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0.v" \

vlog -work fifo_generator_v13_2_13  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/dc46/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_13 -93  \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/dc46/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_13  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/dc46/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_clock_converter_v2_1_34  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/9a28/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_ps7_0_axi_periph_imp_auto_cc_0/sim/design_1_ps7_0_axi_periph_imp_auto_cc_0.v" \

vlog -work generic_baseblocks_v2_1_2  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/0c28/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_data_fifo_v2_1_35  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4846/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_35  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/c5b7/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work axi_protocol_converter_v2_1_36  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/6cfa/hdl" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/5431/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/4e08/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/537f/hdl/verilog" "+incdir+../../../../radio_periph_lab.gen/sources_1/bd/design_1/ipshared/d41f/hdl/verilog" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l mult_gen_v12_0_23 -l xbip_dsp48_wrapper_v3_0_7 -l xbip_pipe_v3_0_10 -l floating_point_v7_1_20 -l dds_compiler_v6_0_27 -l xil_defaultlib -l fir_compiler_v7_2_24 -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_21 -l processing_system7_vip_v1_0_23 -l proc_sys_reset_v5_0_17 -l gigantic_mux -l xlconcat_v2_1_7 -l xpm_cdc_gen_v1_0_5 -l xlconstant_v1_1_10 -l fifo_generator_v13_2_13 -l axi_clock_converter_v2_1_34 -l generic_baseblocks_v2_1_2 -l axi_data_fifo_v2_1_35 -l axi_register_slice_v2_1_35 -l axi_protocol_converter_v2_1_36 \
"../../../bd/design_1/ip/design_1_ps7_0_axi_periph_imp_auto_pc_0/sim/design_1_ps7_0_axi_periph_imp_auto_pc_0.v" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/sim/design_1.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

