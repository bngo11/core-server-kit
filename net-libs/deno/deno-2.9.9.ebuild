# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A modern runtime for JavaScript and TypeScript."
HOMEPAGE="https://github.com/denoland/deno"
SRC_URI="https://github.com/denoland/deno/tarball/2dd4b99cebf52880ce1a8549fb4bdb2b5850335f -> deno-2.9.9-2dd4b99.tar.gz
https://direct.funtoo.org/bc/bf/67/bcbf673f80fabb388647ee822d7360f4384af3cb3ab7ba7e43f91b72c98c7aa186371f53502f6a624071901c2bfa1a2323469dda2dc9d70e2c6570825914f35d -> deno-2.9.9-funtoo-crates-bundle-20f7a3303d3b91cc76bf26df88263f62b90969ae6010ab55bc048e1d29dd1dc526ac411b46cdb31f08ec6c15f8a82d7e55c27aab6dc6762e7bc6944269bf8dce.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

BDEPEND="
	sys-devel/llvm:*
	sys-devel/clang:*
	sys-devel/lld:*
	dev-util/gn
	virtual/rust
"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/denoland-deno-* ${S} || die
}

src_compile() {
	# Don't try to fetch prebuilt V8, build it instead
	export V8_FROM_SOURCE=1

	# Resolves to /usr/lib64/llvm/<version>
	export CLANG_BASE_PATH="$(readlink -f -- "$(dirname -- $(clang --print-prog-name=clang))/..")"

	cargo_src_compile
}

src_install() {
	# Install the binary directly, cargo install doesn't work on workspaces
	dobin target/release/deno

	dodoc -r docs
}