pkgname="zmx-bin"
gives="zmx"
pkgver="1.0.3.mod.1.2"
pkgdesc="Session persistence for terminal processes (fork with --min-window and session info)"
url="https://github.com/lutianyu2001/zmx"
arch=('amd64' 'arm64')
maintainer=("q0wkp <q0wkp@users.noreply.github.com>")
source_amd64=("${url}/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-linux-x86_64.tar.gz")
source_arm64=("${url}/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-linux-aarch64.tar.gz")
sha256sums_amd64=("9a8c6824b6de1534606d967166c4f913c1ec8eef2efa3d5dc50a2a591122e886")
sha256sums_arm64=("93ccc70fe826964275139dfbeeab9f38ab2802082d89375abf9a76ebcf93e19f")

package() {
  install -Dm755 "${srcdir}/zmx" -t "${pkgdir}/usr/bin"
  # The license texts the archive carries: the project's, and those of what is built into it.
  local f
  for f in "${srcdir}"/LICENSE* "${srcdir}"/COPYING* "${srcdir}"/NOTICE*; do
    if [ -f "$f" ]; then install -Dm644 "$f" -t "${pkgdir}/usr/share/doc/${pkgname}"; fi
  done
  if [ -d "${srcdir}/third-party" ]; then
    install -dm755 "${pkgdir}/usr/share/doc/${pkgname}"
    cp -r --no-preserve=ownership "${srcdir}/third-party" "${pkgdir}/usr/share/doc/${pkgname}/"
  fi
}
