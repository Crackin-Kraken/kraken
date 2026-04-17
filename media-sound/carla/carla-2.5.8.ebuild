# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=7

DESCRIPTION="A fully-featured modular audio plugin host"
HOMEPAGE="https://kx.studio/carla"
SRC_URI="https://github.com/falkTX/Carla/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="amd64"
IUSE="-extra_samplers +vst3"
RDEPEND="vst3? ( media-libs/freetype x11-libs/libXcursor x11-libs/libXext )
	extra_samplers? ( media-sound/fluidsynth )
	media-libs/liblo"
DEPEND="${RDEPEND}"
BDEPEND="dev-build/make"

S="${WORKDIR}/Carla-${PV}"

src_compile() {
	emake
}

src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" LIBDIR="/usr/lib64" install
}
