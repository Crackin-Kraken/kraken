# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=7

inherit git-r3

DESCRIPTION="A library to be linked into a C/C++ program to produce symbolic backtraces"
HOMEPAGE="https://github.com/ianlancetaylor/libbacktrace"

EGIT_REPO_URI="https://github.com/ianlancetaylor/libbacktrace.git"

LICENSE="BSD"
SLOT="0"
IUSE="-static +shared -multilib"
KEYWORDS="~amd64"
RDEPEND=""
DEPEND="${RDEPEND}"
BDEPEND=""

src_configure() {
	econf \
		$(use_enable shared) \
		$(use_enable static) \
		$(use_emable multilib)
}

