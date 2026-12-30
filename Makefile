export TARGET = appletv:clang:latest:17.0
export ARCHS = arm64

THEOS ?= $(HOME)/theos

TWEAK_NAME = LyricaTV
LyricaTV_FILES = tweak/PlayerBridge.x lyrics/LTVLRCParser.m
LyricaTV_CFLAGS = -fobjc-arc -Wall -Wextra
LyricaTV_FRAMEWORKS = Foundation
LyricaTV_LDFLAGS = -Wl,-undefined,dynamic_lookup
LOGOS_DEFAULT_GENERATOR = MobileSubstrate

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tweak.mk
