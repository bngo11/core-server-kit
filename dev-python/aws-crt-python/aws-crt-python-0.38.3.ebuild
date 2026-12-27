# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit distutils-r1

DESCRIPTION="Python bindings for the AWS Common Runtime"
HOMEPAGE="https://github.com/awslabs/aws-crt-python"
SRC_URI="
	https://github.com/awslabs/aws-crt-python/tarball/d6581270943532a21dcf55fef288325739c801c8 -> aws-crt-python-0.38.3-d658127.tar.gz
	https://github.com/awslabs/aws-c-auth/tarball/24bae874ee6964b56f1ccc9aac6cae220f699907 -> aws-c-auth-1.2.1-24bae87.tar.gz
	https://github.com/awslabs/aws-c-cal/tarball/2441187f3bdbe0f0fe7fa5dd1736be98227ad556 -> aws-c-cal-1.0.0-2441187.tar.gz
	https://github.com/awslabs/aws-c-common/tarball/0bd1085c424a3040bb7061f34a9f66f0d8f0ab8c -> aws-c-common-1.0.8-0bd1085.tar.gz
	https://github.com/awslabs/aws-c-compression/tarball/891312c058e69a4d55f569f79dde1ee221982532 -> aws-c-compression-1.0.0-891312c.tar.gz
	https://github.com/awslabs/aws-c-event-stream/tarball/d32600bfecc6616cab0c478f96ea5a779f03e05e -> aws-c-event-stream-1.0.0-d32600b.tar.gz
	https://github.com/awslabs/aws-c-http/tarball/8aa5c68b2c662d694de322d5440a35b45cfe5172 -> aws-c-http-1.3.3-8aa5c68.tar.gz
	https://github.com/awslabs/aws-c-io/tarball/a7f60214f6ab6201f882569ece32fbe02446b22f -> aws-c-io-1.1.5-a7f6021.tar.gz
	https://github.com/awslabs/aws-c-mqtt/tarball/0b1f41859071c8908bae18dd1090066f4bc10e5f -> aws-c-mqtt-1.1.5-0b1f418.tar.gz
	https://github.com/awslabs/aws-c-s3/tarball/801646a5ee4a7c10bf521180b8a3d588685b7cbe -> aws-c-s3-1.5.3-801646a.tar.gz
	https://github.com/awslabs/aws-c-sdkutils/tarball/66a79c011dbe057fcc6e9620f93a52c2c29843e8 -> aws-c-sdkutils-1.0.1-66a79c0.tar.gz
	https://github.com/awslabs/aws-checksums/tarball/12cd22e81543b8547132762023076ab6afa25559 -> aws-checksums-1.0.1-12cd22e.tar.gz
	https://github.com/awslabs/aws-lc/tarball/99ba05918ab9a80159d7404f8aefc2c21fb668ed -> aws-lc-5.19.0-99ba059.tar.gz
	https://github.com/aws/s2n-tls/tarball/64cc836e9ad9c5178582c964e35b608c478e0501 -> s2n-tls-1.7.17-64cc836.tar.gz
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