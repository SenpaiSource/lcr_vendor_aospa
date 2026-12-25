#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

#
# Handle various build version information.
#
# Guarantees that the following are defined:
#     AOSPA_MAJOR_VERSION
#     AOSPA_MINOR_VERSION
#     AOSPA_BUILD_VARIANT
#

# This is the global AOSPA version flavor that determines the focal point
# behind our releases. This is bundled alongside $(AOSPA_MINOR_VERSION)
# and only changes per major Android releases.
AOSPA_MAJOR_VERSION := capella

# The version code is the upgradable portion during the cycle of
# every major Android release. Each version code upgrade indicates
# our own major release during each lifecycle.
# It is based in three parts
# X for SPL changes, Y for week, and Z for hotfix.
ifdef AOSPA_BUILDVERSION
    AOSPA_MINOR_VERSION := $(AOSPA_BUILDVERSION)
endif

# Build Variants
#
# Alpha: Development / Test releases
# Beta: Public releases with CI
# Stable: Final Product | No Tagging
ifdef AOSPA_BUILDTYPE
  ifeq ($(AOSPA_BUILDTYPE), ALPHA)
      AOSPA_BUILD_VARIANT := alpha
  else ifeq ($(AOSPA_BUILDTYPE), BETA)
      AOSPA_BUILD_VARIANT := beta
  else ifeq ($(AOSPA_BUILDTYPE), STABLE)
      AOSPA_BUILD_VARIANT := stable
  endif
else
  AOSPA_BUILD_VARIANT := unofficial
endif

# Build Date (UTC with hour)
BUILD_DATE := $(shell date -u +%Y%m%d%H)

# Default to Vanilla unless WITH_GMS is explicitly set to true
WITH_GMS ?= false
ifeq ($(WITH_GMS),true)
LUNARIS_BUILD_VARIANT := GMS
else
LUNARIS_BUILD_VARIANT := VANILLA
endif

# Ensure device codename is populated for zip naming and device props
ifeq ($(AOSPA_BUILD),)
    AOSPA_BUILD := $(subst lunaris_,,$(subst aospa_,,$(TARGET_PRODUCT)))
endif

# Lunaris CLO Version
AOSPA_VERSION := Lunaris-CLO-$(AOSPA_MAJOR_VERSION)-
AOSPA_DISPLAY_VERSION := $(shell V1=$(AOSPA_MAJOR_VERSION); echo -n $${V1^})

ifeq ($(filter stable,$(AOSPA_BUILD_VARIANT)),)
    AOSPA_VERSION += $(AOSPA_BUILD_VARIANT)-
    AOSPA_DISPLAY_VERSION += $(shell V1=$(AOSPA_BUILD_VARIANT); echo -n $${V1^})
else
    AOSPA_VERSION += $(AOSPA_MINOR_VERSION)-
    AOSPA_DISPLAY_VERSION += $(AOSPA_MINOR_VERSION)
endif

# Add device, variant, and BUILD_DATE for zip naming
AOSPA_VERSION += $(AOSPA_BUILD)-$(LUNARIS_BUILD_VARIANT)-$(BUILD_DATE)

# Remove unwanted characters for zip naming
AOSPA_VERSION := $(shell echo -n $(AOSPA_VERSION) | tr -d '[:space:]')

# Lunaris Version
LUNARIS_VERSION := 1.1
LUNARIS_BUILD_TYPE ?= Community

LUNARIS_DISPLAY_VERSION := Lunaris-CLO-$(AOSPA_MAJOR_VERSION)-v$(LUNARIS_VERSION)-$(LUNARIS_BUILD_VARIANT)-$(BUILD_DATE)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.lunaris.build.version=$(LUNARIS_VERSION) \
    ro.lunaris.display.version=$(LUNARIS_DISPLAY_VERSION) \
    ro.lunaris.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.lunaris.package.type=$(LUNARIS_BUILD_VARIANT)-$(LUNARIS_BUILD_TYPE) \
    ro.lineage.device=$(AOSPA_BUILD)

ifneq ($(LUNARIS_CLO_MAINTAINER),)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lunaris.maintainer=$(LUNARIS_CLO_MAINTAINER)
endif
