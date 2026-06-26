FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Only patches specific to the 2.72 series live here. Shared patches
# (relax_read_error_handling, force_tls1_2, XRE-14265) are in
# glib-networking_2.7%.bbappend which also matches 2.72.x.
SRC_URI += "\
    file://0001-Add-support-for-PKCS-12-encrypted-files.patch \
    file://handle_ZERO_RETURN_as_closed_connection.patch \
"

PROVIDES += "glib-openssl"
RPROVIDES:${PN} += "glib-openssl"
