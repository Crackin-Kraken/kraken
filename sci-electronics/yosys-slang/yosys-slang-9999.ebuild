# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

inherit git-r3

DESCRIPTION="A Yosys plugin for evaluating SystemVerilog designs"
HOMEPAGE="https://github.com/povik/yosys-slang"
EGIT_REPO_URI="https://github.com/povik/yosys-slang.git"

LICENSE="ISC"
SLOT="0"
KEYWORDS="amd64"
IUSE=""
RDEPEND="sci-electronics/yosys"

DEPEND="${RDEPEND}"
BDEPEND=""


