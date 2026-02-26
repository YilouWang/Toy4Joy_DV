# Toy4Joy_DV — test_thompson
# UVM testbench adapted from "Getting Started with UVM" by Michael Thompson / Verilab
# Requires: Verilator v5.x+ with UVM support

# Tool paths (default to submodules, override via environment)
REPO_ROOT      := $(shell cd ../../.. && pwd)
VERILATOR_ROOT ?= $(REPO_ROOT)/verilator
VERILATOR      := $(VERILATOR_ROOT)/bin/verilator
UVM_ROOT       ?= $(REPO_ROOT)/uvm-verilator

# Test selection (override: make simulate UVM_TEST=base_test)
UVM_TEST ?= many_random_test

# Paths
DUT_DIR := ../../dut
TB_DIR  := tb

# Source files
DUT_SRC := \
    $(DUT_DIR)/async_fifo.sv \
    $(DUT_DIR)/empty_checker.sv \
    $(DUT_DIR)/fifo_mem.sv \
    $(DUT_DIR)/full_checker.sv \
    $(DUT_DIR)/sync_2ff.sv

TB_SRC := \
    $(UVM_ROOT)/src/uvm.sv \
    $(TB_DIR)/fifo_pkg.sv \
    $(TB_DIR)/fifo_if.sv \
    $(TB_DIR)/top.sv

INCLUDE_DIRS := $(UVM_ROOT)/src $(DUT_DIR) $(TB_DIR)

# Compilation configuration
SIM_NAME ?= top
SIM_DIR  := sim/$(SIM_NAME)-build

COMPILE_ARGS += -DUVM_NO_DPI
COMPILE_ARGS += --prefix $(SIM_NAME) -o $(SIM_NAME)
COMPILE_ARGS += $(addprefix +incdir+, $(INCLUDE_DIRS))

EXTRA_ARGS += --timescale 1ns/1ps --error-limit 100 --timing --x-initial-edge

WARNING_ARGS += -Wno-lint -Wno-style -Wno-SYMRSVDWORD \
    -Wno-IGNOREDRETURN -Wno-CONSTRAINTIGN -Wno-ZERODLY -Wno-SIDEEFFECT

# Targets
.PHONY: all run verilate build simulate clean

all: run

run: verilate build simulate

verilate:
	@mkdir -p sim
	$(VERILATOR) --cc --exe --main --trace --trace-structs \
	    -Mdir $(SIM_DIR) \
	    $(COMPILE_ARGS) $(EXTRA_ARGS) \
	    $(TB_SRC) $(DUT_SRC) \
	    $(WARNING_ARGS)

build: verilate
	$(MAKE) -j$$(nproc) -C $(SIM_DIR) -f $(SIM_NAME).mk

simulate: build
	$(SIM_DIR)/$(SIM_NAME) +UVM_TESTNAME=$(UVM_TEST) +UVM_USE_OVM_RUN_SEMANTIC

clean:
	rm -rf sim/ *.vcd
