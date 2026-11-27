# phyVIP-i.MX95 board packages, for every image built for this machine:
# required from phytec-vision-image.bbappend and, because a bbappend does not
# reach the images that require phytec-vision-image.bb, from the
# phytec-hailo-image.bbappend in dynamic-layers/hailo-phytec as well.

# TI CC33xx (BDE-BW3351UP1) firmware. Blobs and recipe taken from PHYTEC's
# meta-phyverso-evcs so phyVIP and the AM62 phyVERSO EVCS stay on one revision.
# Machine-guarded: no other machine using this image has the module.
IMAGE_INSTALL:append:imx95-phyflex-phyvip-1 = " ti-cc33xx-firmware"

# WLAN client auto-connect. Only pulled in when credentials are actually
# configured, so a build without them stays clean instead of shipping an empty
# wpa_supplicant.conf. Set in build/conf/local.conf, which is not part of any
# layer repository:
#
#   PHYVIP_WLAN_SSID = "MeinAP"
#   PHYVIP_WLAN_PSK  = "geheim"
IMAGE_INSTALL:append:imx95-phyflex-phyvip-1 = "${@' phyvip-wlan-config' if d.getVar('PHYVIP_WLAN_SSID') else ''}"

# Bluetooth on the CC33xx needs the BLE core switched on after btti_uart is
# listening (see recipes-connectivity/phyvip-bluetooth). Not tied to the WLAN
# credentials above: Bluetooth works without a configured network.
IMAGE_INSTALL:append:imx95-phyflex-phyvip-1 = " phyvip-bluetooth"
