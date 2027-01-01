# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )
DISTUTILS_USE_PEP517="setuptools"
inherit distutils-r1

DESCRIPTION="Parse human-readable date/time text."
HOMEPAGE="https://github.com/bear/parsedatetime https://pypi.org/project/parsedatetime/"
SRC_URI="https://files.pythonhosted.org/packages/19/65/b3100a0651a45667664f225ef49354b54901c2c5bead2e857542c799f375/parsedatetime-2.8.tar.gz -> parsedatetime-2.8.tar.gz"

DEPEND=""
IUSE=""
SLOT="0"
LICENSE="Apache-2.0"
KEYWORDS="*"
S="${WORKDIR}/parsedatetime-2.8"