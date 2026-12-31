#---------------------------------------------------------------------------------
# gdriveDOC - Nintendo Switch homebrew
#---------------------------------------------------------------------------------

.SUFFIXES:

TARGET      := gdriveDOC
BUILD       := build
SOURCES     := source
DATA        :=
INCLUDES    := include

APP_TITLE   := gdriveDOC
APP_AUTHOR  := gdriveDOC Project
APP_VERSION := 0.1.0

ARCH        := -march=armv8-a+crc+crypto -mtune=cortex-a57 -mtp=soft -fPIE

CFLAGS      := -g -Wall -O2 -ffunction-sections \
               $(ARCH) $(DEFINES)

CXXFLAGS    := $(CFLAGS) -fno-rtti -fno-exceptions -std=gnu++17

ASFLAGS     := -g $(ARCH)
LDFLAGS     := -specs=$(DEVKITPRO)/libnx/switch.specs -g $(ARCH) -Wl,-Map,$(notdir $*.map)

LIBS        := -lnx

.PHONY: all
all: $(BUILD) $(TARGET).nro

$(BUILD):
	@mkdir -p $@

include $(DEVKITPRO)/libnx/switch_rules
