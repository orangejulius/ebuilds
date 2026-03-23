# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake cuda

MY_PV="b${PV}"

DESCRIPTION="LLM inference in C/C++"
HOMEPAGE="https://github.com/ggml-org/llama.cpp"
SRC_URI="https://github.com/ggml-org/llama.cpp/archive/refs/tags/${MY_PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="blas cuda curl hip openssl server tools vulkan"

RDEPEND="
	blas? ( sci-libs/openblas:= )
	cuda? ( dev-util/nvidia-cuda-toolkit:= )
	curl? ( net-misc/curl:= )
	hip? ( dev-libs/rocm-opencl-runtime )
	openssl? ( dev-libs/openssl:0= )
	vulkan? (
		media-libs/vulkan-loader
	)
"
DEPEND="${RDEPEND}
	vulkan? (
		dev-util/vulkan-headers
		media-libs/shaderc
	)
"

S="${WORKDIR}/llama.cpp-${MY_PV}"

src_prepare() {
	use cuda && cuda_src_prepare
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DLLAMA_BUILD_TESTS=OFF
		-DLLAMA_BUILD_EXAMPLES=$(usex tools ON OFF)
		-DLLAMA_BUILD_SERVER=$(usex server ON OFF)
		-DGGML_NATIVE=OFF
		-DGGML_BLAS=$(usex blas ON OFF)
		-DGGML_CUDA=$(usex cuda ON OFF)
		-DGGML_HIP=$(usex hip ON OFF)
		-DGGML_VULKAN=$(usex vulkan ON OFF)
		-DLLAMA_CURL=$(usex curl ON OFF)
		-DLLAMA_OPENSSL=$(usex openssl ON OFF)
	)
	if use blas; then
		mycmakeargs+=(
			-DGGML_BLAS_VENDOR=OpenBLAS
			-DGENTOO_REMOVE_CMAKE_BLAS_HACK=ON
		)
	fi
	if use cuda; then
		# cuda eclass provides cuda_gccdir for a supported host compiler version
		local -x CUDAHOSTCXX="$(cuda_gccdir)"
		cuda_add_sandbox
		addpredict "/dev/char/"
	fi
	cmake_src_configure
}
