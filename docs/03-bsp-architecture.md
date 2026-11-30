# BSP Software Architecture

The Board Support Package (BSP) is the layer that isolates the rest of the
software from the specifics of the MCU and the board it runs on.

## Block diagram

The figure below is a plain PNG image, exported once from a diagramming
tool and committed to the repository alongside the text — a common
alternative to diagram-as-code when the source diagram isn't maintained as
text (e.g. a vendor-supplied block diagram, a photo of a whiteboard sketch,
or an export from a CAD/EDA tool).

![BSP hardware block diagram](images/bsp-block-diagram.png)

## Driver inventory

| Driver   | Peripheral        | Used by                          |
|----------|-------------------|-----------------------------------|
| GPIO     | Digital I/O        | Sensor Service, Fault Manager     |
| UART     | Serial transceiver | Communication Service             |
| SPI      | External flash     | Data Logger                       |
| I2C      | Sensor bus         | Sensor Service                    |
| Timer/PWM| Timers, PWM outputs| RTOS tick, Sensor Service         |
| Watchdog | System watchdog    | Fault Manager                     |

## Porting notes

When moving to a new board revision or MCU, only the BSP layer above should
need to change.
