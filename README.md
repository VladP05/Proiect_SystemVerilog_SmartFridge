# SmartFridge — RTL Design & UVM Verification Environment

A synchronous digital controller for a Smart Fridge designed in **SystemVerilog** and verified using a complete **UVM** testbench in **AMD Vivado**.

---

## Key Features (DUT)

* **Operating Modes:** Supports four preset and configurable cooling profiles (`STANDARD` 4°C / -18°C, `FV` 2°C / -18°C, `VACATION` 12°C / -12°C, and `CUSTOM`), cycled via edge-detected button presses (`btn_mode_i`).
* **Custom Temperature Control:** Independent temperature adjustment (`btn_up_i` / `btn_down_i`) for the fridge (`2°C` to `16°C`) and freezer (`-22°C` to `-4°C`) compartments in `CUSTOM` mode, with built-in saturation limits.
* **Child Lock & Auto-Lock Safety:** Requires holding `btn_lock_i` for `HOLD_LIMIT` consecutive clock cycles (30 cycles) to lock or unlock the control panel. Automatically re-locks after `INACTIVITY_LIMIT` cycles (300 cycles) of user inactivity.
* **Water Dispenser Interlock:** Dispenses water (`water_o`) only when `btn_water_i` is active, the control panel is unlocked, and the fridge door is closed (`!open_fridge_i`).
* **Door Status Indicators:** Drives dedicated compartment LEDs (`fridge_led_o`, `freezer_led_o`) immediately upon door-open events (`open_fridge_i`, `open_freezer_i`).

---

## UVM Verification Architecture

The verification environment is built from scratch following standard UVM methodology:

* **`SmartFridge_testbench_top`:** Instantiates the DUT, virtual interface (`SmartFridge_interface`), clock/reset generation, and launches UVM tests via `run_test()`.
* **`SmartFridge_env` & `SmartFridge_agent`:** Encapsulates the active UVM agent (`sequencer`, `driver`, `monitor`), reference scoreboard, and functional coverage collector.
* **`SmartFridge_driver`:** Drives constrained-random sequence items (`SmartFridge_seq_item`) onto the DUT interface for parameterized `press_duration` cycles.
* **`SmartFridge_monitor`:** Samples interface inputs and DUT outputs on every active rising clock edge and broadcasts transactions via `uvm_analysis_port`.
* **`SmartFridge_scoreboard`:** Implements a cycle-accurate reference model using two-step state updates (`next_*` registers) to match RTL sequential timing (`Active` vs. `NBA` simulation regions) and flags mismatches across water dispensing, compartment temperatures, and door LEDs.
* **`SmartFridge_coverage_collector`:** Tracks functional coverage across operating modes, button interactions, lock transitions, and boundary conditions.

---

## Test Scenarios

| Test Name | Sequence | Description |
| :--- | :--- | :--- |
| `SmartFridge_water_test` | `SmartFridge_water_sequence` | Verifies water dispenser gating while locked, during the 30-cycle unlock hold sequence, after unlocking, and when the fridge door opens mid-dispense. |
| `SmartFridge_mode_test` | `SmartFridge_mode_sequence` | Verifies full cycle transitions (`STANDARD` $\rightarrow$ `FV` $\rightarrow$ `VACATION` $\rightarrow$ `CUSTOM` $\rightarrow$ `STANDARD`) and checks compartment temperature updates. |
| `SmartFridge_custom_temp_test` | `SmartFridge_custom_temp_sequence` | Verifies manual temperature increment/decrement and min/max clamping for both fridge and freezer in `CUSTOM` mode *(in progress)*. |
| `SmartFridge_inactivity_test` | `SmartFridge_inactivity_sequence` | Verifies automatic panel re-locking after `INACTIVITY_LIMIT` idle clock cycles *(in progress)*. |

---

## How to Run (AMD Vivado)

1. Open the project or add all `.sv` and `.svh` source files into a Vivado simulation fileset (`sim_1`), ensuring `SmartFridge_pkg.sv` is compiled before `SmartFridge_testbench_top.sv`.
2. Set `SmartFridge_testbench_top` as the simulation top module.
3. Select the desired test in `SmartFridge_testbench_top.sv` (`run_test("SmartFridge_water_test")` or `run_test("SmartFridge_mode_test")`) or pass `+UVM_TESTNAME=<test_name>` in simulation options.
4. Launch Behavioral Simulation and execute `run all` in the Tcl console to inspect the `--- UVM Report Summary ---`.