# Whisper-tiny on the Hailo-8 for the module detection's voice commands
# (phytec_detect.whisper_voice imports whisper_bench and its Hailo HEFs).
#
# On the phyVIP-i.MX95 the Hailo-8 sits where it does on the i.MX8MP phyVIP;
# nothing in whisper_bench is i.MX8MP-specific. Whisper deliberately does not
# go to the i.MX95's Neutron NPU: it is a CNN accelerator without MatMul,
# Softmax or LayerNorm, so a Whisper encoder converts only ~4 % of its
# operators to it, and int8 PTQ broke the transcripts (measured 2026-10-25).
COMPATIBLE_MACHINE:imx95-phyflex-phyvip-1 = "imx95-phyflex-phyvip-1"

# Only the Hailo HEFs and the shared assets: the ~150 MB float32 TFLite graph
# of the CPU reference is not needed for voice commands.
RDEPENDS:${PN}:remove:imx95-phyflex-phyvip-1 = "demo-whisper-benchmark-data"
RDEPENDS:${PN}:append:imx95-phyflex-phyvip-1 = " demo-whisper-benchmark-data-hailo"
