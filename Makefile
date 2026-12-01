THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64
TARGET := iphone:clang:16.5:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CustomCallBG

CustomCallBG_FILES = Tweak.x
CustomCallBG_CFLAGS = -fobjc-arc
CustomCallBG_FRAMEWORKS = UIKit CallKit

SUBPROJECTS += Prefs

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/aggregate.mk
