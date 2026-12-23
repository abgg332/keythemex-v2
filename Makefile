ARCHS = arm64 arm64e
TARGET = iphone:clang:16.5:14.0
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

# ============================================================================
# Tweak: KeyThemeX.dylib
# ============================================================================
TWEAK_NAME = KeyThemeX

KeyThemeX_FILES = Tweak.xm \
                  KTMSurfacePayload.m \
                  KTMSpeechBridgeView.m \
                  KTMStickerOverlayView.m \
                  KTMLiquidGlassView.m

KeyThemeX_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unused-variable -Wno-error
KeyThemeX_LDFLAGS = -F$(THEOS_VENDOR_LIBRARY_PATH) -framework CydiaSubstrate
KeyThemeX_FRAMEWORKS = UIKit CoreGraphics QuartzCore Foundation CoreText
ifeq ($(THEOS_PACKAGE_SCHEME),roothide)
KeyThemeX_CFLAGS += -DTHEOS_PACKAGE_SCHEME_ROOTHIDE=1
KeyThemeX_LIBRARIES += roothide
endif

# ============================================================================
# Preference Bundle: KeyThemeXPrefs.bundle
# ============================================================================
BUNDLE_NAME = KeyThemeXPrefs

KeyThemeXPrefs_FILES = KTMHomeController.m KTMRootListController.m KTMLiquidGlassController.m
KeyThemeXPrefs_INSTALL_PATH = /Library/PreferenceBundles
KeyThemeXPrefs_FRAMEWORKS = UIKit Foundation
KeyThemeXPrefs_PRIVATE_FRAMEWORKS = Preferences
KeyThemeXPrefs_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-error
KeyThemeXPrefs_BUNDLE_RESOURCES = Info.plist

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk

after-install::
	install.exec "killall -9 SpringBoard"
