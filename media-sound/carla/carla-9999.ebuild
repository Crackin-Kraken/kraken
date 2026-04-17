# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=7

inherit git-r3

DESCRIPTION="A fully-featured modular audio plugin host"
HOMEPAGE="https://kx.studio/carla"

EGIT_REPO_URI="https://github.com/falkTX/Carla.git"

LICENSE="GPL-2+"
SLOT="0"
IUSE="-extra_samplers +vst3"
KEYWORDS="~amd64"
RDEPEND="vst3? ( media-libs/freetype x11-libs/libXcursor x11-libs/libXext )
	extra_samplers? ( media-sound/fluidsynth )
	media-libs/liblo"
DEPEND="${RDEPEND}"
BDEPEND="dev-build/make"


src_compile() {
	emake
}

src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" LIBDIR="/usr/lib64" install
}
