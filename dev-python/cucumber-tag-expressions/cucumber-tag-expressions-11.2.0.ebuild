# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit distutils-r1

DESCRIPTION="Provides a tag-expression parser and evaluation logic for cucumber/behave"
HOMEPAGE="https://github.com/cucumber/tag-expressions https://pypi.org/project/cucumber-tag-expressions/"
SRC_URI="https://files.pythonhosted.org/packages/64/2b/2d1a802925ab61e7397eb6cc782e3347719fff4a6d02dac9a52ab4da0e0e/cucumber_tag_expressions-11.2.0.tar.gz -> cucumber_tag_expressions-11.2.0.tar.gz"

DEPEND=""
IUSE=""
SLOT="0"
LICENSE="MIT"
KEYWORDS="*"
S="${WORKDIR}/cucumber_tag_expressions-11.2.0"