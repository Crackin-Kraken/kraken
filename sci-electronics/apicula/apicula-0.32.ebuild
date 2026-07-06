# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{9..14})
PYPI_PN="apycula"

inherit distutils-r1 pypi

DESCRIPTION="Open Source tools for Gowin FPGAs"
HOMEPAGE="
	https://github.com/YosysHQ/apicula
	https://pypi.org/project/Apycula"
#SRC_URI="https://github.com/YosysHQ/apicula/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RDEPEND="${PYTHON_DEPS}
	dev-python/numpy
	dev-python/msgspec
	dev-python/fastcrc"
BDEPEND="${RDEPEND}"

python_prepare_all() {
	export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
	distutils-r1_python_prepare_all
}

