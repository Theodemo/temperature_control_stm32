# Command-line build of the STM32CubeIDE project (same sources and flags).
#
#   make              firmware: build/IPS_Asserv.elf, .bin, .hex
#   make test         host test of control.c (thermistor, PI loop, safety)
#   make clean
#
# Needs the Arm GNU toolchain (arm-none-eabi-gcc) in the PATH, or GCC_PATH=<dir>.
# Flash: copy build/IPS_Asserv.bin onto the NOD_F411RE drive of the Nucleo.

TARGET   = IPS_Asserv
BUILD    = build

ifdef GCC_PATH
PREFIX = $(GCC_PATH)/arm-none-eabi-
else
PREFIX = arm-none-eabi-
endif
CC      = $(PREFIX)gcc
OBJCOPY = $(PREFIX)objcopy
SIZE    = $(PREFIX)size
HOST_CC ?= gcc

C_SOURCES = $(wildcard Core/Src/*.c) $(wildcard Drivers/STM32F4xx_HAL_Driver/Src/*.c)
ASM_SOURCES = Core/Startup/startup_stm32f411retx.s

MCU      = -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard
DEFS     = -DUSE_HAL_DRIVER -DSTM32F411xE
INCLUDES = -ICore/Inc -IDrivers/STM32F4xx_HAL_Driver/Inc -IDrivers/STM32F4xx_HAL_Driver/Inc/Legacy \
           -IDrivers/CMSIS/Device/ST/STM32F4xx/Include -IDrivers/CMSIS/Include
CFLAGS   = $(MCU) $(DEFS) $(INCLUDES) -std=gnu11 -Os -g3 -Wall -ffunction-sections -fdata-sections \
           -fstack-usage -MMD -MP
LDFLAGS  = $(MCU) -TSTM32F411RETX_FLASH.ld --specs=nano.specs --specs=nosys.specs \
           -Wl,--gc-sections -Wl,--no-warn-rwx-segments -Wl,-Map=$(BUILD)/$(TARGET).map -Wl,--print-memory-usage \
           -Wl,--start-group -lc -lm -Wl,--end-group

OBJECTS = $(addprefix $(BUILD)/,$(C_SOURCES:.c=.o)) $(addprefix $(BUILD)/,$(ASM_SOURCES:.s=.o))

all: $(BUILD)/$(TARGET).elf $(BUILD)/$(TARGET).bin $(BUILD)/$(TARGET).hex
	$(SIZE) $<

$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) -c $(CFLAGS) $< -o $@

$(BUILD)/%.o: %.s
	@mkdir -p $(dir $@)
	$(CC) -c $(MCU) -x assembler-with-cpp $< -o $@

$(BUILD)/$(TARGET).elf: $(OBJECTS)
	$(CC) $(OBJECTS) $(LDFLAGS) -o $@

$(BUILD)/%.bin: $(BUILD)/%.elf
	$(OBJCOPY) -O binary $< $@

$(BUILD)/%.hex: $(BUILD)/%.elf
	$(OBJCOPY) -O ihex $< $@

test: $(BUILD)/test_control
	$(BUILD)/test_control

$(BUILD)/test_control: test/test_control.c Core/Src/control.c Core/Inc/control.h
	@mkdir -p $(BUILD)
	$(HOST_CC) -std=c11 -O2 -Wall -Wextra -Werror -ICore/Inc test/test_control.c Core/Src/control.c -lm -o $@

clean:
	rm -rf $(BUILD)

.PHONY: all test clean
-include $(OBJECTS:.o=.d)
