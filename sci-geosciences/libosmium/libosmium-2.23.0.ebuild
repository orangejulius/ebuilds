# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Fast and flexible C++ library for working with OpenStreetMap data"
HOMEPAGE="https://osmcode.org/libosmium"
SRC_URI="https://github.com/osmcode/libosmium/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSL-1.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gdal lz4"

DEPEND="
	dev-libs/boost:=
	dev-libs/expat
	dev-libs/protozero
	app-arch/bzip2
	sys-libs/zlib
	gdal? ( sci-libs/gdal:= )
	lz4? ( app-arch/lz4:= )
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DBUILD_EXAMPLES=OFF
		-DBUILD_TESTING=OFF
	)
	cmake_src_configure
}
