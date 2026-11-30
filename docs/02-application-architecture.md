# Application Software Architecture

The application layer is responsible for:

- **Application Manager** — top-level state machine and operating modes (init, run, low-power, fault).
- **Sensor Service** — collects sensor readings, applies
  filtering, and forwards samples to the logger.
- **Communication Service** — handles uplink/downlink framing and protocol
  logic (e.g. BLE/UART), independent of the physical transport.
- **Data Logger** — buffers and persists telemetry and events.
- **Fault Manager** — centralizes fault detection and recovery actions.

None of these modules talk to hardware registers directly — they go through
the OS Abstraction Layer, which in turn relies on the RTOS and the BSP/HAL.

## Diagram

The diagram below is generated from a PlantUML source file
(`docs/diagrams/application-architecture.puml`).

![Application layer component diagram](images/application-architecture.png)

\newpage
