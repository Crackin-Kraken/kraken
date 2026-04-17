# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

inherit cmake git-r3

DESCRIPTION="Graphical bar spectrum audio visualiser"
HOMEPAGE="https://github.com/nikp123/xava"

EGIT_REPO_URI="https://github.com/nikp123/xava.git"

LICENSE="MIT"
SLOT="0"
IUSE=""
KEYWORDS="amd64"
RDEPEND=""
DEPEND="${RDEPEND}"
BDEPEND="dev-build/cmake
	dev-build/ninja"

PATCHES=(
	"${FILESDIR}"/xava-shared.patch
	"${FILESDIR}"/kiss-mpris.patch
)

pkg_preinst() {
	chmod 744 ${D}/usr/share/xava/cairo/module/bars/module.so
	chmod 744 ${D}/usr/share/xava/cairo/module/kinetic/module.so
	chmod 744 ${D}/usr/share/xava/cairo/module/media_info/module.so
	chmod 744 ${D}/usr/share/xava/cairo/module/oscilloscope/module.so
	chmod 744 ${D}/usr/share/xava/cairo/module/stars/module.so
	chmod 744 ${D}/usr/share/xava/gl/module/bars_circle/module.so
	chmod 744 ${D}/usr/share/xava/gl/module/bars/module.so
	chmod 744 ${D}/usr/share/xava/gl/module/stars/module.so
}

