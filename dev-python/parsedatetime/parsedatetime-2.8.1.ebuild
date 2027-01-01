# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )
DISTUTILS_USE_PEP517="setuptools"
inherit distutils-r1

DESCRIPTION="Parse human-readable date/time text."
HOMEPAGE="https://github.com/bear/parsedatetime https://pypi.org/project/parsedatetime/"
SRC_URI="https://files.pythonhosted.org/packages/c0/9d/502e237e6c51c8d0cbeff91c901ef21734b1a04a9c62589776bc7a051268/parsedatetime-2.8.1.tar.gz -> parsedatetime-2.8.1.tar.gz"

DEPEND=""
IUSE=""
SLOT="0"
LICENSE="Apache-2.0"
KEYWORDS="*"
S="${WORKDIR}/parsedatetime-2.8.1"