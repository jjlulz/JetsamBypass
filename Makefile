TARGET := iphone:clang:12.4:12.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MagicBrawlJetsam
MagicBrawlJetsam_FILES = Tweak.x
MagicBrawlJetsam_CFLAGS = -fobjc-arc -Wno-deprecated-module-dot-map

TOOL_NAME = mbjetsam
mbjetsam_FILES = mbjetsam.c
mbjetsam_INSTALL_PATH = /usr/local/bin
mbjetsam_CFLAGS = -Wno-deprecated-module-dot-map

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/tool.mk

after-stage::
	chmod 4755 $(THEOS_STAGING_DIR)/usr/local/bin/mbjetsam

