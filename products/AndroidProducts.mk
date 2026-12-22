#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# Product Makefiles
PRODUCT_MAKEFILES += \
    $(LOCAL_DIR)/audi/lunaris_audi.mk \
    $(LOCAL_DIR)/avalon/lunaris_avalon.mk

# Lunch targets
COMMON_LUNCH_CHOICES += \
    lunaris_audi-userdebug \
    lunaris_avalon-userdebug
