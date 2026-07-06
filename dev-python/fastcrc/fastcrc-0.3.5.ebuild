# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

CRATES="
	pyo3@0.26.0
	libc@0.2.132
	memoffset@0.9.0
	once_cell@1.21.3
	pyo3-ffi@0.26.0
	pyo3-macros@0.26.0
	indoc@2.0.5
	unindent@0.2.3
	pyo3-build-config@0.26.0
	portable-atomic@1.9.0
	autocfg@1.1.0
	proc-macro2@1.0.89
	pyo3-macros-backend@0.26.0
	quote@1.0.37
	syn@2.0.82
	target-lexicon@0.13.3
	unicode-ident@1.0.4
	heck@0.5.0

	crc@3.3.0
	crc-catalog@2.4.0
	paste@1.0.15"

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{7..14})

inherit cargo distutils-r1

DESCRIPTION="A hyper-fast Python module for computing CRC(8, 16, 32, 64) checksum"
HOMEPAGE="
	https://github.com/overcat/fastcrc/
	https://pypi.org/project/fastcrc/"
SRC_URI="https://github.com/overcat/fastcrc/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"

