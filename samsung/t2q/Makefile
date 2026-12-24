# SPDX-License-Identifier: GPL-2.0

# Samsung t2q board files include the CLO lahaina base (lahaina.dtsi) and the
# display/camera/wlan-devicetree subtree headers from the sibling qcom/
# directory; keep those includes clean by adding qcom/ to the DTC search path.
DTC_INCLUDE += $(src)/../../qcom
# Audio binding headers live in the repository root bindings/ directory.
DTC_INCLUDE += $(src)/../..
# The CLO camera base pulled in via lahaina.dtsi needs <dt-bindings/msm-camera.h>
# from the camera-kernel techpack (sibling sm8350-modules repo). Each subdir is a
# separate kbuild invocation, so this must be repeated here, not only in qcom/.
DTC_INCLUDE += $(srctree)/../sm8350-modules/qcom/opensource/camera-kernel

T2Q_BOARDS += \
	t2q_chn_hkx_w00_r04.dtbo \
	t2q_chn_hkx_w00_r06.dtbo \
	t2q_chn_hkx_w00_r08.dtbo \
	t2q_chn_hkx_w00_r11.dtbo \
	t2q_chn_hkx_w00_r13.dtbo

lahaina-t2q-dtb-$(CONFIG_ARCH_LAHAINA) += lahaina-t2q.dtb
lahaina-t2q-overlays-dtb-$(CONFIG_ARCH_LAHAINA) += $(T2Q_BOARDS)

dtb-y += $(lahaina-t2q-dtb-y) $(lahaina-t2q-overlays-dtb-y)