# Application Software Architecture

The application layer contains the business logic of the embedded system: it
decides *what* the device does, while the layers below it (OS abstraction,
RTOS, and BSP/HAL) decide *how* that is carried out on the actual hardware.

## Responsibilities

- **Application Manager** — top-level state machine; owns the system's
  operating modes (init, run, low-power, fault).
- **Sensor Service** — schedules and collects sensor readings, applies
  filtering, and forwards samples to the logger.
- **Communication Service** — handles uplink/downlink framing and protocol
  logic (e.g. BLE/UART), independent of the physical transport.
- **Data Logger** — buffers and persists telemetry and events.
- **Fault Manager** — centralizes fault detection and recovery actions.

None of these modules talk to hardware registers directly — they go through
the OS Abstraction Layer, which in turn relies on the RTOS and the BSP/HAL.
This keeps the application portable across different MCUs and board
revisions.

## Diagram

The diagram below is generated from a PlantUML source file
(`docs/diagrams/application-architecture.puml`), not drawn by hand. Editing
the architecture means editing text, re-running the build, and getting an
up-to-date diagram — no diagram editor required.

![Application layer component diagram](images/application-architecture.png)

As shown above, every application module is decoupled from the hardware
through the OS Abstraction Layer. The BSP block at the bottom is expanded in
the next chapter.

\newpage
