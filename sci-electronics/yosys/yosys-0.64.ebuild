# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

DESCRIPTION="A framework for RTL synthesis tools"
HOMEPAGE="https://yosyshq.net/yosys/"
SRC_URI="https://github.com/YosysHQ/yosys/releases/download/v${PV}/yosys.tar.gz -> ${P}_1.tar.gz"

S=${WORKDIR}

LICENSE="ISC"
SLOT="0"
KEYWORDS="amd64"
IUSE="-graphviz clang"
RDEPEND="
	dev-lang/tcl
	dev-libs/libffi
	llvm-core/lld
	sys-libs/readline
	virtual/zlib

	graphviz? ( media-gfx/graphviz
		media-gfx/xdot )"

DEPEND="${RDEPEND}"
BDEPEND=">=dev-lang/python-3.11
	>=sys-devel/bison-3.8
	sys-devel/flex"

src_configure() {
	if use clang; then
		emake config-clang
	else
		emake config-gcc
	fi
}


