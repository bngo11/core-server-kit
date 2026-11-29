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
	https://github.com/awslabs/aws-c-common/tarball/5021f97493220a9bfb0a2535f8fdae4c24aa1196 -> aws-c-common-1.0.6-5021f97.tar.gz
	https://github.com/awslabs/aws-c-compression/tarball/891312c058e69a4d55f569f79dde1ee221982532 -> aws-c-compression-1.0.0-891312c.tar.gz
	https://github.com/awslabs/aws-c-event-stream/tarball/d32600bfecc6616cab0c478f96ea5a779f03e05e -> aws-c-event-stream-1.0.0-d32600b.tar.gz
	https://github.com/awslabs/aws-c-http/tarball/677d827be6017221fe8afc736ce8d0fbf7442129 -> aws-c-http-1.3.1-677d827.tar.gz
	https://github.com/awslabs/aws-c-io/tarball/eac372568ea06c999cb26c4db996633c84b4e86d -> aws-c-io-1.1.2-eac3725.tar.gz
	https://github.com/awslabs/aws-c-mqtt/tarball/583838b578d75ee8cb20d6f3a2fbbfbb1bca5a16 -> aws-c-mqtt-1.1.4-583838b.tar.gz
	https://github.com/awslabs/aws-c-s3/tarball/bc923d67e7aa85fa715c46bd95c0c5711148873c -> aws-c-s3-1.5.2-bc923d6.tar.gz
	https://github.com/awslabs/aws-c-sdkutils/tarball/66a79c011dbe057fcc6e9620f93a52c2c29843e8 -> aws-c-sdkutils-1.0.1-66a79c0.tar.gz
	https://github.com/awslabs/aws-checksums/tarball/12cd22e81543b8547132762023076ab6afa25559 -> aws-checksums-1.0.1-12cd22e.tar.gz
	https://github.com/awslabs/aws-lc/tarball/4378134b6206a0a0fa62f31367d0729ca0780e4c -> aws-lc-5.15.0-4378134.tar.gz
	https://github.com/aws/s2n-tls/tarball/036986196aeb7b9921943f71efccebe4219640af -> s2n-tls-1.7.14-0369861.tar.gz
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