#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

#
# Handle various build version information.
#
# Guarantees that the following are defined:
#     ALAI_MAJOR_VERSION
#     AOSPA_MINOR_VERSION
#     AOSPA_BUILD_VARIANT
#

# This is the global AOSPA version flavor that determines the focal point
# behind our releases. This is bundled alongside $(AOSPA_MINOR_VERSION)
# and only changes per major Android releases.
ALAI_MAJOR_VERSION := 1.1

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
ALAI_BUILD_VARIANT := GMS
else
ALAI_BUILD_VARIANT := VANILLA
endif

# Ensure device codename is populated for zip naming and device props
ifeq ($(AOSPA_BUILD),)
    AOSPA_BUILD := $(subst alai_,,$(subst lunaris_,,$(subst aospa_,,$(TARGET_PRODUCT))))
endif

# Alai CLO Version
ALAI_VERSION := Alai-CLO-$(ALAI_MAJOR_VERSION)-
ALAI_DISPLAY_VERSION := $(shell V1=$(ALAI_MAJOR_VERSION); echo -n $${V1^})

ifeq ($(filter stable,$(AOSPA_BUILD_VARIANT)),)
    ALAI_VERSION += $(AOSPA_BUILD_VARIANT)-
    ALAI_DISPLAY_VERSION += $(shell V1=$(AOSPA_BUILD_VARIANT); echo -n $${V1^})
else
    ALAI_VERSION += $(AOSPA_MINOR_VERSION)-
    ALAI_DISPLAY_VERSION += $(AOSPA_MINOR_VERSION)
endif

# Add device, variant, and BUILD_DATE for zip naming
ALAI_VERSION += $(AOSPA_BUILD)-$(ALAI_BUILD_VARIANT)-$(BUILD_DATE)

# Remove unwanted characters for zip naming
ALAI_VERSION := $(shell echo -n $(ALAI_VERSION) | tr -d '[:space:]')

# Alai Version
ALAI_RELEASE_VERSION := 1.1
ALAI_BUILD_TYPE ?= Community

ALAI_DISPLAY_FULL_VERSION := Alai-CLO-v$(ALAI_RELEASE_VERSION)-$(ALAI_BUILD_VARIANT)-$(BUILD_DATE)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.alai.build.version=$(ALAI_RELEASE_VERSION) \
    ro.alai.display.version=$(ALAI_DISPLAY_FULL_VERSION) \
    ro.alai.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.alai.package.type=$(ALAI_BUILD_VARIANT)-$(ALAI_BUILD_TYPE) \
    ro.lineage.device=$(AOSPA_BUILD)

ifneq ($(LUNARIS_CLO_MAINTAINER),)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.alai.maintainer=$(LUNARIS_CLO_MAINTAINER)
endif
