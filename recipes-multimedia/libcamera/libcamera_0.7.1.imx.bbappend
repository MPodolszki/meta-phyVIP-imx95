# NEO ISP sharpening for the AR0521 phyCAMs: own IPA algorithm "Sharpen"
# (edge enhancement, noise filters) and the AR0521 black level; applies on
# top of the phyCAM patches of meta-ampliphy (0003 adds ar0521.yaml).
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:mx95-generic-bsp = " \
    file://0009-ipa-nxp-neo-Add-Sharpen-algorithm-sharpen-the-AR0521.patch \
"
