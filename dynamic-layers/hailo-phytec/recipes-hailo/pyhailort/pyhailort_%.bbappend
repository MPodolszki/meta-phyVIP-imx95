# Hailo-8 is soldered in place of the Kinara Ara-2 on this phyVIP (pcie0).
# pyhailort_4.23.0.bb limits itself to mx8mp-nxp-bsp only because that is the
# board it was brought up on; nothing in it is SoC-specific -- it builds the
# Python binding against libhailort and the target Python.
COMPATIBLE_MACHINE:imx95-phyflex-phyvip-1 = "imx95-phyflex-phyvip-1"
