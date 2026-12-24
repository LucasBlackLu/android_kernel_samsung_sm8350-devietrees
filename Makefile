# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif

ifneq "$(wildcard $(vendor)/samsung)" ""
	subdir-y += samsung
endif
