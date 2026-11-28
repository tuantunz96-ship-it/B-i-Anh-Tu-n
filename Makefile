TARGET := iphone:clang:latest:14.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TuanModPopup
TuanModPopup_FILES = Tweak.m
TuanModPopup_FRAMEWORKS = UIKit QuartzCore

include $(THEOS)/makefiles/common.mk
