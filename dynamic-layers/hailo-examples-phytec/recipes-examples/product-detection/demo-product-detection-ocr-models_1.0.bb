SUMMARY = "Business card reader models of the module detection, i.MX95"
DESCRIPTION = "PaddleOCR PP-OCRv5 mobile via RapidOCR: det finds the text \
               lines, rec reads them. On the i.MX95 det runs on the Neutron \
               NPU (det_neutron.tflite, det_int8.tflite converted with \
               neutron-converter 3.1.1, ModuleRecognition export/ocr/to_neutron.sh), \
               rec as FP32 ONNX on the CPU. det_int8.tflite stays as CPU \
               fallback. The demo starts the card reader when this directory \
               exists (live_cli --ocr-models)."
HOMEPAGE = "https://github.com/MPodolszki/ModuleRecognition"
# PP-OCRv5 / RapidOCR models are Apache-2.0.
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"

SRC_URI = " \
    file://det_neutron.tflite \
    file://det_int8.tflite \
    file://rec.onnx \
    file://rec_chars.txt \
    file://README.txt \
"

S = "${UNPACKDIR}"

inherit allarch

do_configure[noexec] = "1"
do_compile[noexec] = "1"

OCR_DIR = "/opt/phytec-detect/models/ocr"

do_install() {
    install -d ${D}${OCR_DIR}
    for f in det_neutron.tflite det_int8.tflite rec.onnx rec_chars.txt README.txt; do
        install -m 0644 ${UNPACKDIR}/$f ${D}${OCR_DIR}/
    done
}

FILES:${PN} = "${OCR_DIR}"

# Model blobs, not something to run through the usual checks.
INSANE_SKIP:${PN} += "arch"
INHIBIT_DEFAULT_DEPS = "1"

# The Neutron delegates (one per TFLite runtime) and onnxruntime for rec.
RRECOMMENDS:${PN} += "tensorflow-lite-neutron-delegate litert-neutron-delegate onnxruntime"

COMPATIBLE_MACHINE = "imx95-phyflex-phyvip-1"
