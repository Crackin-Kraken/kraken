# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=7

DESCRIPTION="A C library for reading and writing structured YAML documents"
HOMEPAGE="https://github.com/tlsa/libcyaml"
SRC_URI="https://github.com/tlsa/libcyaml/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="ISC"
SLOT="0"
KEYWORDS="amd64"
IUSE=""
RDEPEND="dev-libs/libyaml"
DEPEND="${RDEPEND}"
BDEPEND="dev-build/make"

src_compile() {
	emake VARIANT=release
}

src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" LIBDIR="lib64" install
	einstalldocs
}
