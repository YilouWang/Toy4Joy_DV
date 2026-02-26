# Toy4Joy_DV — Educational verification example
# Source: Core-V-Verif TB architecture (adapted for async FIFO)
# Author: Yilou Wang
# License: MIT

SIMULATOR ?= $(DV_SIMULATOR)
# SIM_RESULTS ?=
TEST_CVV_ROOT := $(shell cd $(dir $(lastword $(MAKEFILE_LIST)))/.. && pwd)
DUT_PATH      := $(shell cd $(TEST_CVV_ROOT)/../../dut && pwd)

# UVM Environment
export DV_UVMT_PATH = $(TEST_CVV_ROOT)/uvmt
export DV_UVME_PATH = $(TEST_CVV_ROOT)/uvme
export DV_UVMA_PATH = $(TEST_CVV_ROOT)/uvma

export DV_UVMA_WR_RD_PATH = $(DV_UVMA_PATH)/uvma_wr_rd

export DV_DUT_PATH = $(DUT_PATH)

UVM_TESTNAME ?= uvmt_fifo_test_case1_c

RTLSRC_VLOG_TB_TOP := $(DV_DUT_PATH)/simple_demo_tb.sv


ifeq ($(SIMULATOR), verilator)
include $(RTL_PATH)/$(TEST_PATH)/sim/verilator.mk
else
endif
