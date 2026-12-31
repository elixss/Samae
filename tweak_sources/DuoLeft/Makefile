TARGET := iphone:clang:latest:15.0
ARCHS = arm64e
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = DuoLeft
DuoLeft_FILES = Tweak.x
DuoLeft_CFLAGS = -fobjc-arc
include $(THEOS_MAKE_PATH)/tweak.mk
