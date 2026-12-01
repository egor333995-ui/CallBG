THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64
TARGET := iphone:clang:16.5:15.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = CustomCallBGPrefs

CustomCallBGPrefs_FILES = CCBGRootListController.m
CustomCallBGPrefs_FRAMEWORKS = UIKit Contacts ContactsUI
CustomCallBGPrefs_PRIVATE_FRAMEWORKS = Preferences
CustomCallBGPrefs_INSTALL_PATH = /Library/PreferenceBundles
CustomCallBGPrefs_CFLAGS = -fobjc-arc

internal-stage::
	$(ECHO_NOTHING)mkdir -p $(THEOS_STAGING_DIR)/var/jb/Library/PreferenceLoader/Preferences$(ECHO_END)
	$(ECHO_NOTHING)cp entry.plist $(THEOS_STAGING_DIR)/var/jb/Library/PreferenceLoader/Preferences/CustomCallBG.plist$(ECHO_END)

include $(THEOS_MAKE_PATH)/bundle.mk
