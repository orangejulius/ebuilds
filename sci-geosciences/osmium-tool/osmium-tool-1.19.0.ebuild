# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Command line tool for working with OpenStreetMap data based on libosmium"
HOMEPAGE="https://osmcode.org/osmium-tool"
SRC_URI="https://github.com/osmcode/osmium-tool/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"
IUSE="doc lz4"

DEPEND="
	dev-cpp/nlohmann_json
	dev-libs/boost:=
	sci-geosciences/libosmium[lz4?]
	app-arch/bzip2
	sys-libs/zlib
	lz4? ( app-arch/lz4:= )
"
RDEPEND="${DEPEND}"
BDEPEND="doc? ( app-text/pandoc )"

src_configure() {
	local mycmakeargs=(
		-DBUILD_TESTING=OFF
	)
	cmake_src_configure
}
