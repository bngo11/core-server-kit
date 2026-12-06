# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit distutils-r1

DESCRIPTION="Python bindings for the AWS Common Runtime"
HOMEPAGE="https://github.com/awslabs/aws-crt-python"
SRC_URI="
	https://github.com/awslabs/aws-crt-python/tarball/0dc522e95c8a2e916581324415be9f2a3b5ee2d4 -> aws-crt-python-0.38.2-0dc522e.tar.gz
	https://github.com/awslabs/aws-c-auth/tarball/cf69fb7edf7c973524348bbcecda1b1684de4d5e -> aws-c-auth-1.1.0-cf69fb7.tar.gz
	https://github.com/awslabs/aws-c-cal/tarball/2441187f3bdbe0f0fe7fa5dd1736be98227ad556 -> aws-c-cal-1.0.0-2441187.tar.gz
	https://github.com/awslabs/aws-c-common/tarball/cbff09898fe5b41c976e76498b8bc8626e16f562 -> aws-c-common-1.0.7-cbff098.tar.gz
	https://github.com/awslabs/aws-c-compression/tarball/891312c058e69a4d55f569f79dde1ee221982532 -> aws-c-compression-1.0.0-891312c.tar.gz
	https://github.com/awslabs/aws-c-event-stream/tarball/d32600bfecc6616cab0c478f96ea5a779f03e05e -> aws-c-event-stream-1.0.0-d32600b.tar.gz
	https://github.com/awslabs/aws-c-http/tarball/677d827be6017221fe8afc736ce8d0fbf7442129 -> aws-c-http-1.3.1-677d827.tar.gz
	https://github.com/awslabs/aws-c-io/tarball/250131216fd52930cee06f15d52463ca96d017cd -> aws-c-io-1.1.4-2501312.tar.gz
	https://github.com/awslabs/aws-c-mqtt/tarball/0b1f41859071c8908bae18dd1090066f4bc10e5f -> aws-c-mqtt-1.1.5-0b1f418.tar.gz
	https://github.com/awslabs/aws-c-s3/tarball/801646a5ee4a7c10bf521180b8a3d588685b7cbe -> aws-c-s3-1.5.3-801646a.tar.gz
	https://github.com/awslabs/aws-c-sdkutils/tarball/66a79c011dbe057fcc6e9620f93a52c2c29843e8 -> aws-c-sdkutils-1.0.1-66a79c0.tar.gz
	https://github.com/awslabs/aws-checksums/tarball/12cd22e81543b8547132762023076ab6afa25559 -> aws-checksums-1.0.1-12cd22e.tar.gz
	https://github.com/awslabs/aws-lc/tarball/4378134b6206a0a0fa62f31367d0729ca0780e4c -> aws-lc-5.15.0-4378134.tar.gz
	https://github.com/aws/s2n-tls/tarball/814e7df1ecdbeb5b0e392747c68936c801447641 -> s2n-tls-1.7.15-814e7df.tar.gz
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="*"
IUSE=""

DEPEND="dev-util/cmake"
RDEPEND=""
BDEPEND=""

AWS_C_MODULES=( 
	aws-c-auth
	aws-c-cal
	aws-c-common
	aws-c-compression
	aws-c-event-stream
	aws-c-http
	aws-c-io
	aws-c-mqtt
	aws-c-s3
	aws-c-sdkutils
	aws-checksums
	aws-lc
	s2n
)


post_src_unpack() {
	if [ ! -d "${S}" ] ; then
		mv "${WORKDIR}"/awslabs-aws-crt-python-* "${S}" || die
	fi

	for module in "${AWS_C_MODULES[@]}"; do
		rmdir ${S}/crt/${module} || die
		einfo "Moving ${module} into source tree"
		mv ${WORKDIR}/*${module}* ${S}/crt/${module} || die
	done
}