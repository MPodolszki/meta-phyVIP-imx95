IMAGE_INSTALL:append = " \
    packagegroup-imx-ml \
    neutron \
    tensorflow-lite \
    litert \
    tensorflow-lite-neutron-delegate \
    litert-neutron-delegate \
    python3 \
    python3-pip \
    python3-venv \
    python3-numpy \
    python3-pandas \
    python3-opencv \
    python3-pycocotools \
    python3-netifaces \
    onnxruntime \
    onnxruntime-tests \
    git \
"

# The accelerator on this phyVIP is a Hailo-8 soldered in place of the Kinara
# Ara-2. Its stack (hailo8-firmware, hailo8-pci, libhailort, hailortcli,
# libgsthailo, pyhailort) comes with phytec-hailo-image from meta-hailo-phytec
# (HAILO_CHIP = "hailo8"), which builds on this image -- it is not added here.

# Board packages (CC33xx WLAN/Bluetooth). Shared with phytec-hailo-image,
# which requires phytec-vision-image.bb but does not see this bbappend.
require recipes-images/images/phyvip-board-packages.inc
