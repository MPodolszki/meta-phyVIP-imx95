# meta-ampliphy adds linux-firmware-cc33xx to packagegroup-base-wifi for
# every phyflex-phyvip machine (packagegroup-base.bbappend, written for the
# i.MX8MP phyVIP). This machine carries phyflex-phyvip in MACHINEOVERRIDES as
# well, but its CC33xx runs the TI SDK 1.0.2 driver forward-ported in
# recipes-kernel/linux, with the firmware that belongs to it
# (ti-cc33xx-firmware, cc3xxx 1.7.0.323) -- verified on the board. Both
# packages ship the same three files, so only one of them can be installed.
RDEPENDS:packagegroup-base-wifi:remove:imx95-phyflex-phyvip-1 = "linux-firmware-cc33xx"
