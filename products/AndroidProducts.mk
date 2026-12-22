#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# Product Makefiles
PRODUCT_MAKEFILES += \
    $(LOCAL_DIR)/audi/alai_audi.mk \
    $(LOCAL_DIR)/avalon/alai_avalon.mk

# Lunch targets
COMMON_LUNCH_CHOICES += \
    alai_audi-userdebug \
    alai_avalon-userdebug
