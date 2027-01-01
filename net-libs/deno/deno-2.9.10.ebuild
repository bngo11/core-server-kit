# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A modern runtime for JavaScript and TypeScript."
HOMEPAGE="https://github.com/denoland/deno"
SRC_URI="https://github.com/denoland/deno/tarball/1765cc7e12d0fc7a8a6c4f13196ac36cacf86d9c -> deno-2.9.10-1765cc7.tar.gz
https://direct.funtoo.org/c4/76/91/c47691d58cacd73af17ec4bd815fd5ba2e968f63ad9673bdfe22fb08b11105085c3210bae4b2c9081068fe9ad62c01f6613e2f8db2fcd602092951fb89c907fc -> deno-2.9.10-funtoo-crates-bundle-0c1579914b186966e84071cd63ccb15166ea635c91d45823dceba6c1971baa4e1edd126b04fbecc7de0eda581f563d8abf4aa0dfbb91da8de7f96f0108124f13.tar.gz"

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