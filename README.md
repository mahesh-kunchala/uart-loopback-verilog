# UART Transceiver with Internal Loopback (Verilog)

Modular TX/RX UART RTL design with internal loopback (`tx_line` tied to `rx_in`), 2-FF RX synchronizer, and framing error detection.

- **Modules:** `baudrate.v`, `uart_tx.v`, `uart_top.v`, `rx_baudrate_generator.v`, `uart_rx.v`, `rx_top.v`, `top.v`
- **Features:** 4-state FSM (`IDLE`, `START`, `DATA`, `STOP`), 16x RX oversampling, `tx_busy`/`rx_busy` and `tx_done`/`rx_done` signals, `rx_framing_error` detection.
- **Next step:** Add a SystemVerilog class-based testbench.
