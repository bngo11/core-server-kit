# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A lightweight WebAssembly runtime that is fast, secure, and standards-compliant"
HOMEPAGE="https://github.com/bytecodealliance/wasmtime https://docs.wasmtime.dev"
SRC_URI="https://github.com/bytecodealliance/wasmtime/releases/download/v52.0.1/wasmtime-v52.0.1-src.tar.gz -> wasmtime-v52.0.1-src.tar.gz
https://direct.funtoo.org/34/d0/94/34d094922134eb78d16086166c50168a06336eaae14486546ae2418a64944e07a4d9226c528d5c645e91acd57b426c5343ac7140c4c76c12f62687f90c5d2e02 -> wasmtime-52.0.1-funtoo-crates-bundle-3d0c5b3dcf379f17abb20dda463387ef51535e9cc467e85644923ebf13bb55d3609851a12525973c04aaecc75aaaf4d6745e373c8f16a7aa9ebd41b66d2826cd.tar.gz"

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