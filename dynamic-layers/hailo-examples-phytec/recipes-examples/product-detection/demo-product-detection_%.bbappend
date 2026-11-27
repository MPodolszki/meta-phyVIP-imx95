# Product (module) detection on the phyVIP-i.MX95 with the Hailo-8 soldered in
# place of the Kinara Ara-2.
#
# The demo's code comes from its public repository, branch phyFLEX-i.MX95
# (github.com/MPodolszki/ModuleRecognition): there the cameras run through
# the i.MX95's Neo ISP via libcamera (isp_source() in camera.py) instead of
# the i.MX8MP's imx8-phycam-isp service, and the business card reader's det
# network runs on the Neutron NPU. The packaging glue the recipe installs
# (phytec-tool, defaults, tmpfiles, preset, README) stays in the layer.
#
# To be checked on the board: whether libcamera frames the same window as the
# i.MX8MP ISP's mode 1 the model was trained on, and the table calibration
# (phytec-calibrate --isp).
COMPATIBLE_MACHINE:imx95-phyflex-phyvip-1 = "imx95-phyflex-phyvip-1"

MODULE_RECOGNITION_BRANCH ?= "phyFLEX-i.MX95"
SRCREV_modrec = "fd000d0b92dfbb4b41d6afab7a6764075408a52b"

SRC_URI:remove:imx95-phyflex-phyvip-1 = " \
    file://phytec_detect \
    file://phytec-camera-retry.sh \
    file://phytec-detect.service \
    file://phytec-trial.service \
    file://phytec-mode.service \
    file://phytec-camera-retry.service \
    file://products.csv \
    file://szenen.csv \
"
SRC_URI:append:imx95-phyflex-phyvip-1 = " \
    git://github.com/MPodolszki/ModuleRecognition.git;protocol=https;branch=${MODULE_RECOGNITION_BRANCH};name=modrec;destsuffix=ModuleRecognition \
"

# Put the repository's files where the recipe's do_install expects the ones
# that used to be exported into the layer (tools/export_yocto.sh).
python do_unpack:append:imx95-phyflex-phyvip-1() {
    import os, shutil
    unpack = d.getVar("UNPACKDIR")
    repo = os.path.join(unpack, "ModuleRecognition")
    target = os.path.join(unpack, "phytec_detect")
    shutil.rmtree(target, ignore_errors=True)
    shutil.copytree(os.path.join(repo, "board", "phytec_detect"), target,
                    ignore=shutil.ignore_patterns("__pycache__", "*.pyc"))
    for unit in ("phytec-detect.service", "phytec-trial.service", "phytec-mode.service",
                 "phytec-camera-retry.service", "phytec-camera-retry.sh"):
        shutil.copy(os.path.join(repo, "board", "systemd", unit), unpack)
    for name in ("products.csv", "szenen.csv"):
        shutil.copy(os.path.join(repo, "dataset", "products", name), unpack)
}

# libcamera with its GStreamer element replaces the i.MX8MP ISP software.
RDEPENDS:${PN}:remove:imx95-phyflex-phyvip-1 = "isp-imx"
RDEPENDS:${PN}:append:imx95-phyflex-phyvip-1 = " phycam-setup libcamera libcamera-gst"
# The i.MX8MP NPU backend of the detector (-b npu); the i.MX95 has the Neutron
# NPU instead, which the card reader uses.
RRECOMMENDS:${PN}:remove:imx95-phyflex-phyvip-1 = "tensorflow-lite-vx-delegate"
# One delegate per TFLite runtime (tflite_runtime / ai_edge_litert), see ocr.py.
RRECOMMENDS:${PN}:append:imx95-phyflex-phyvip-1 = " tensorflow-lite-neutron-delegate litert-neutron-delegate"

do_install:append:imx95-phyflex-phyvip-1() {
    # Drop-in for imx8-phycam-isp.service, which does not exist here.
    rm -rf ${D}${systemd_system_unitdir}/imx8-phycam-isp.service.d
}

# Voice commands ("Phytec, wo ist der i.MX6?") with Whisper-tiny on the
# Hailo-8, sharing the device with the detector. --voice is on by default
# here; without a USB microphone the demo logs "voice: not available" and
# runs on.
RRECOMMENDS:${PN}:append:imx95-phyflex-phyvip-1 = " demo-whisper-benchmark python3-sounddevice"
do_install:append:imx95-phyflex-phyvip-1() {
    sed -i 's|^\(PHYTEC_DETECT_ARGS=.*\)$|\1 --voice|' ${D}${sysconfdir}/default/phytec-detect
    grep -q 'PHYTEC_DETECT_ARGS=.* --voice$' ${D}${sysconfdir}/default/phytec-detect || \
        bbfatal "--voice not added to /etc/default/phytec-detect"
}

# Business card reader: its models, det on the Neutron NPU.
RRECOMMENDS:${PN}:append:imx95-phyflex-phyvip-1 = " demo-product-detection-ocr-models"
