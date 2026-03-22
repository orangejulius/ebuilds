# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Build vector tilesets from large collections of GeoJSON features"
HOMEPAGE="https://github.com/felt/tippecanoe"
SRC_URI="https://github.com/felt/tippecanoe/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

RDEPEND="
	dev-db/sqlite:3
	sys-libs/zlib
"
DEPEND="${RDEPEND}"

src_install() {
	emake PREFIX="${ED}/usr" install
}
