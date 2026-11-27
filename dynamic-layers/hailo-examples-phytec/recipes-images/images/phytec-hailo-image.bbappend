# Module detection on the phyVIP-i.MX95. phytec-hailo-detect-image cannot be
# used here: it builds on phytec-hailo-demo-image, whose demos (face match,
# Whisper, object detection, demo-loop, EdgeFirst agent) are all limited to
# the i.MX8MP. So only the detection demo goes on top of the Hailo stack.
IMAGE_INSTALL:append:imx95-phyflex-phyvip-1 = " demo-product-detection"
