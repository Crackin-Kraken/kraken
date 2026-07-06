# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

inherit cmake

DESCRIPTION="Universal utility for programming FPGAs"
HOMEPAGE="https://trabucayre.github.io/openFPGALoader/"
SRC_URI="https://github.com/trabucayre/openFPGALoader/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="amd64"
IUSE="+cmsis-dap -plugdev -static +udev"
RDEPEND="dev-embedded/libftdi
	dev-libs/hidapi
	virtual/libusb
	virtual/zlib

	plugdev? ( acct-group/plugdev )
	udev? ( virtual/libudev )"

DEPEND="${RDEPEND}"
BDEPEND="dev-build/cmake"

src_configure() {
	local mycmakeargs=(
		-DENABLE_UDEV=$(if use udev; then echo ON; else echo OFF; fi)
		-DENABLE_CMSISDAP=$(if use cmsis-dap; then echo ON; else echo OFF; fi)
		-DBUILD_STATIC=$(if use static; then echo ON; else echo OFF; fi)
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	insinto /etc/udev/rules.d/
	if use plugdev; then
		doins ${WORKDIR}/${P}/99-openfpgaloader.rules
	else
		doins ${WORKDIR}/${P}/70-openfpgaloader.rules
	fi
}

pkg_postinst() {
	ewarn "For updated udev rules to take effect you must either reboot"
	ewarn "or run 'udevadm control --reload-rules && udevadm trigger'"
}


