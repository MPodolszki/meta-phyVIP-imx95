# phytec-hailo-image requires phytec-vision-image.bb, so this layer's
# phytec-vision-image.bbappend does not apply to it: pull the phyVIP board
# packages (CC33xx WLAN/Bluetooth) in here too.
require recipes-images/images/phyvip-board-packages.inc
