# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A lightweight WebAssembly runtime that is fast, secure, and standards-compliant"
HOMEPAGE="https://github.com/bytecodealliance/wasmtime https://docs.wasmtime.dev"
SRC_URI="https://github.com/bytecodealliance/wasmtime/releases/download/v51.0.1/wasmtime-v51.0.1-src.tar.gz -> wasmtime-v51.0.1-src.tar.gz
https://direct.funtoo.org/c7/40/25/c740250f7ced71723bae8da35d23ef58dfc36f29a331c70342096267d53ef289185ed3c9f876003d983825af0cb4dd9346c80e4cd4b0526129f897abfd210702 -> wasmtime-51.0.1-funtoo-crates-bundle-27740561241886a9455b4c29222b170313800fbaa3298d1ed7412bcc590b22931cff4d27974247c10b876fed4d23bf7ed99e839a0fb924e4da4f166691468c81.tar.gz"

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