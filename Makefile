include $(THEOS)/makefiles/common.mk

TARGET := iphone:clang:latest:14.0
ARCHS = arm64

TWEAK_NAME = TuanModPopup
TuanModPopup_FILES = Tweak.m
TuanModPopup_FRAMEWORKS = UIKit QuartzCore CoreGraphics
TuanModPopup_CFLAGS = -fobjc-arc -fno-modules
TuanModPopup_LDFLAGS = -fuse-ld=lld -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk
