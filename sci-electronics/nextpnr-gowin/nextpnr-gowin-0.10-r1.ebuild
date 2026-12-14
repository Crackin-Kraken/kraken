# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

DESCRIPTION="A vendor neutral, timing driven, FOSS FPGA place and route tool"
HOMEPAGE="https://github.com/YosysHQ/nextpnr"
SRC_URI="https://github.com/YosysHQ/nextpnr/archive/refs/tags/nextpnr-${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/nextpnr-nextpnr-${PV}"

inherit cmake

LICENSE="ISC"
SLOT="0"
KEYWORDS="amd64"
IUSE=""
RDEPEND=">=dev-lang/python-3.9
	dev-libs/boost
	dev-cpp/eigen"

DEPEND="${RDEPEND}
		sci-electronics/apicula"
BDEPEND=""

src_configure() {
	local mycmakeargs=(
		-DARCH="himbaechel"
		-DHIMBAECHEL_UARCH="gowin"
	)
	cmake_src_configure
}


