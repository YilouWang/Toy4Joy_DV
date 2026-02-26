# Toy4Joy_DV — Educational verification example
# Source: PyUVM + cocotb testbench for async FIFO
# Author: Yilou Wang
# License: MIT

CWD     := $(shell pwd)
DUT_DIR := $(CWD)/../dut
TB_DIR  := $(CWD)/tb

export COCOTB_REDUCED_LOG_FMT = 1
SIM := verilator

TOPLEVEL_LANG ?= verilog

VERILOG_SOURCES = \
	$(TB_DIR)/simple_demo_tb_4_pyuvm.sv \
	$(DUT_DIR)/async_fifo.sv \
	$(DUT_DIR)/fifo_mem.sv \
	$(DUT_DIR)/full_checker.sv \
	$(DUT_DIR)/sync_2ff.sv \
	$(DUT_DIR)/empty_checker.sv

EXTRA_ARGS += --trace --trace-structs -Wno-LATCH

ifeq ($(SIM), verilator)
    # Enable processing of #delay statements
    COMPILE_ARGS += --timing
endif

MODULE   := testbench
TOPLEVEL  = simple_demo_tb_4_pyuvm

GHDL_ARGS := --ieee=synopsys
COCOTB_HDL_TIMEUNIT      = 1us
COCOTB_HDL_TIMEPRECISION = 1us

# Tell cocotb/Python where the testbench modules live
export PYTHONPATH := $(TB_DIR):$(PYTHONPATH)

include $(shell cocotb-config --makefiles)/Makefile.sim

# ---------- clean targets (incorporated from cleanall.mk) ----------
cleanall: clean
	@rm -rf __pycache__
	@rm -rf results.xml
	@rm -rf combined_results.xml
	@rm -rf log.txt
	@rm -rf sim_build
	@rm -rf dump.vcd
	@rm -rf modelsim.ini
	@rm -rf transcript
