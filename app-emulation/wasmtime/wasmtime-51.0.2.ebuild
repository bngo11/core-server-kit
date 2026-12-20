# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A lightweight WebAssembly runtime that is fast, secure, and standards-compliant"
HOMEPAGE="https://github.com/bytecodealliance/wasmtime https://docs.wasmtime.dev"
SRC_URI="https://github.com/bytecodealliance/wasmtime/releases/download/v51.0.2/wasmtime-v51.0.2-src.tar.gz -> wasmtime-v51.0.2-src.tar.gz
https://direct.funtoo.org/65/1e/50/651e5069b7e106f743d9dddd13606d7f88ef7f39b18ca1b084a2c127662acb5321fe0de8591f38eef61c138cdbf9c21e0cc629a2be443bcc49d9926994057a34 -> wasmtime-51.0.2-funtoo-crates-bundle-6e64eeb99886f2c9a132237c412b4723905bf0908475035161b9ab0f377a1bf193da6887b3f25ef288bb2b3012fb15613c519500f3d86752b7cd02b9e4ba263f.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DOCS=( ADOPTERS.md README.md RELEASES.md )

QA_FLAGS_IGNORED="/usr/bin/wasmtime"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/wasmtime-* ${S} || die
}

src_install() {
	cargo_src_install
	einstalldocs
}